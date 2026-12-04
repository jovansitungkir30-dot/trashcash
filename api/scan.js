// Vercel serverless function: POST /api/scan  { image: "<base64>" }
// Mengirim foto ke Google Gemini (AI Studio) dan mengembalikan hasil analisis sampah.
// API key ada di environment variable GEMINI_API_KEY (JANGAN ditaruh di kode).

const MODELS = (process.env.GEMINI_MODEL ? [process.env.GEMINI_MODEL] : [])
  .concat(['gemini-flash-lite-latest', 'gemini-3-flash-preview', 'gemini-flash-latest']);
const MAX_BASE64_LEN = 4_000_000; // ~3 MB gambar; batas body Vercel 4.5 MB

const PROMPT = `You are the assistant of "TrashCash", a waste-bank app in Indonesia.
Analyze this photo of waste and answer ONLY with valid JSON (no other text, no markdown) in this shape:
{
  "type": "waste type in English, e.g. Plastic Bottles, Cardboard, Aluminum Cans, Used Paper",
  "weight": estimated weight as a number,
  "unit": exactly one of "kg", "gram", "sacks", "pcs" (use gram for under 1 kg, kg for normal weights, sacks for bulk sacks, pcs when counting individual items),
  "price": "fair estimated resale price in Indonesian Rupiah, e.g. Rp 15,000",
  "ideas": [
    { "title": "short upcycling craft idea in English", "estimatedPrice": "Rp 25,000" }
  ]
}
Give 4 realistic upcycling ideas for that type of waste. If the photo is not waste or is unclear, set "type" to "Not detected" and "ideas" to an empty array.`;

function detectMime(buf) {
  if (buf[0] === 0xff && buf[1] === 0xd8) return 'image/jpeg';
  if (buf[0] === 0x89 && buf[1] === 0x50) return 'image/png';
  if (buf.slice(0, 4).toString() === 'RIFF' && buf.slice(8, 12).toString() === 'WEBP') return 'image/webp';
  if (buf.slice(0, 3).toString() === 'GIF') return 'image/gif';
  return null;
}

function normalizeUnit(u) {
  const x = String(u || '').toLowerCase().trim();
  if (['kg', 'kgs', 'kilo', 'kilos', 'kilogram', 'kilograms'].includes(x)) return 'kg';
  if (['g', 'gr', 'gram', 'grams', 'gm'].includes(x)) return 'gram';
  if (['sack', 'sacks', 'karung', 'bag', 'bags'].includes(x)) return 'sacks';
  if (['pcs', 'pc', 'piece', 'pieces', 'item', 'items', 'unit', 'units', 'buah'].includes(x)) return 'pcs';
  return 'kg';
}

function extractJson(text) {
  const start = text.indexOf('{');
  const end = text.lastIndexOf('}');
  if (start === -1 || end === -1) throw new Error('no json');
  return JSON.parse(text.slice(start, end + 1));
}

module.exports = async function handler(req, res) {
  if (req.method !== 'POST') {
    return res.status(405).json({ error: 'Use the POST method.' });
  }
  if (!process.env.GEMINI_API_KEY) {
    return res.status(500).json({ error: 'Server is not configured (GEMINI_API_KEY).' });
  }

  const image = req.body && req.body.image;
  if (typeof image !== 'string' || image.length === 0) {
    return res.status(400).json({ error: 'Photo not found.' });
  }
  if (image.length > MAX_BASE64_LEN) {
    return res.status(413).json({ error: 'Photo is too large.' });
  }

  const mime = detectMime(Buffer.from(image.slice(0, 64), 'base64'));
  if (!mime) {
    return res.status(400).json({ error: 'Unsupported photo format (JPG, PNG, WEBP).' });
  }

  try {
    const payload = JSON.stringify({
      contents: [
        {
          parts: [
            { inline_data: { mime_type: mime, data: image } },
            { text: PROMPT },
          ],
        },
      ],
      generationConfig: {
        responseMimeType: 'application/json',
        temperature: 0.3,
        maxOutputTokens: 1024,
      },
    });

    // Coba beberapa model berurutan; lanjut ke model berikutnya bila 404/429/5xx.
    let r = null;
    for (const model of MODELS) {
      r = await fetch(
        `https://generativelanguage.googleapis.com/v1beta/models/${model}:generateContent`,
        {
          method: 'POST',
          headers: {
            'content-type': 'application/json',
            'x-goog-api-key': process.env.GEMINI_API_KEY,
          },
          body: payload,
        }
      );
      if (r.ok) break;
      console.error('Gemini error', model, r.status, await r.text());
      if (![404, 429, 500, 502, 503, 504].includes(r.status)) break;
    }

    if (!r || !r.ok) {
      return res.status(502).json({ error: 'The AI service is having problems. Please try again.' });
    }

    const data = await r.json();
    const parts = (data.candidates && data.candidates[0] && data.candidates[0].content && data.candidates[0].content.parts) || [];
    const text = parts.map((p) => p.text || '').join('');
    const result = extractJson(text);

    return res.status(200).json({
      type: String(result.type || 'Not detected'),
      weight: Number(result.weight) || 0,
      unit: normalizeUnit(result.unit),
      price: String(result.price || ''),
      ideas: Array.isArray(result.ideas)
        ? result.ideas.slice(0, 4).map((i) => ({
            title: String(i.title || ''),
            estimatedPrice: String(i.estimatedPrice || ''),
          }))
        : [],
    });
  } catch (e) {
    console.error(e);
    return res.status(500).json({ error: 'Failed to analyze the photo.' });
  }
};
