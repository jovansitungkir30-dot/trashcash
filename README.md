# Trashcash ♻️

![Flutter](https://img.shields.io/badge/Flutter-3.10%2B-blue?logo=flutter)
![License](https://img.shields.io/badge/license-MIT-green)
![Dart](https://img.shields.io/badge/Dart-3.0%2B-blue?logo=dart)

**An AI-powered app that turns waste into economic and environmental opportunity**

Earlier mobile build: https://drive.google.com/drive/folders/1eXuLyyBEyU91HjP0GMMFgx2ljsyDYUBf?usp=drive_link

---

## 📋 Table of Contents
- [About the Project](#-about-the-project)
- [Key Features](#-key-features)
- [Demo](#-demo)
- [Tech Stack](#-tech-stack)
- [Getting Started](#-getting-started)
- [Deploying to Vercel](#-deploying-to-vercel)
- [Usage](#-usage)
- [API Documentation](#-api-documentation)
- [Roadmap](#-roadmap)
- [Contributors](#-contributors)
- [License](#-license)
- [Contact](#-contact)

---

## 🌳 About the Project
Behind every discarded bottle there is a scavenger working to earn a living today. Without fair information, they are often underpaid or unaware of the value of what they collect. This problem touches two critical points: unequal economic access in the informal sector and wasted environmental potential.

**Trashcash** turns a photo of waste into money. AI identifies the material, estimates its weight and price, and suggests upcycling ideas. The app is built to empower scavengers and everyday people to take part in a sustainable circular economy.

The app is **web-first**: it has a desktop layout with a sidebar and falls back to a mobile layout with a bottom navigation bar on small screens.

---

## ✨ Key Features

### 🤖 **Instant AI Waste Identification**
- Take a photo (webcam on desktop, camera or gallery on mobile) and get the waste type, estimated weight with unit (kg, gram, sacks, pcs) and estimated price
- Powered by the Google Gemini vision API through a small serverless endpoint
- Results are editable before saving

### 💰 **Economic Value Estimates**
- Estimated market price per scan
- Upcycling ideas with estimated resale value

### 🛒 **Waste Marketplace**
- Browse sorted waste and recycled goods with category filters and search
- Working shopping cart with checkout (sample data for now)

### 🌱 **Community & Upcycling**
- Creative ideas for turning waste into valuable items
- Posts, comments and discussion (sample data for now)

### 🗺️ **Nearby Collection Points**
- Interactive map built on OpenStreetMap (no API key required)

### 📊 **Personal Impact**
- Profile, transaction history and recycling stats

---

## 📱 Demo

> **Demo video:** link to be added

| Scan Waste | Analysis Result | Community |
|------------|-----------------|-----------|
| ![Scan](assets/scan.gif) | ![Analysis](assets/hasil_analisis.gif) | ![Community](assets/komunitas.gif) |

---

## 🛠️ Tech Stack

### **Frontend**
- **Flutter** (web first, mobile compatible): UI framework
- **Dart**: application logic
- **flutter_map + OpenStreetMap**: maps
- **camera / image_picker**: live webcam and photo capture
- **Lottie**: animations

### 🌐 **Backend**
- **Vercel Serverless Function** (`api/scan.js`): the only backend; keeps the AI key off the client
- No database for now; data is sample data or stored locally on the device

### 🤖 **AI**
- **Google Gemini API** (Google AI Studio key): image analysis for waste type, weight, unit and price

### 🧰 **Development Tools**
- Visual Studio Code, Android Studio, GitHub, Figma

---

## 🚀 Getting Started

### Prerequisites
- **Git**
- **Flutter SDK** (v3.10.0+)
- **Node.js** (to run the local server)
- A **Gemini API key** from [Google AI Studio](https://aistudio.google.com/apikey)

### 1. Clone the repository
```bash
git clone https://github.com/jovansitungkir30-dot/trashcash.git
cd trashcash
```

### 2. Install dependencies and build the web app
```bash
flutter pub get
flutter build web
```

### 3. Run locally with the AI endpoint
The local server serves `build/web` and forwards `/api/scan` to `api/scan.js`.

```bash
# macOS / Linux
GEMINI_API_KEY="your_gemini_key_here" node dev-server.js

# Windows PowerShell
$env:GEMINI_API_KEY="your_gemini_key_here"; node dev-server.js
```

Open http://localhost:8080.

> The live webcam needs HTTPS or `localhost`. Never commit your API key.

Optional: set `GEMINI_MODEL` to force a specific Gemini model. By default the endpoint tries several models and falls back automatically.

---

## ☁️ Deploying to Vercel

1. Build the web app: `flutter build web`
2. Install and log in: `npm i -g vercel` then `vercel login`
3. Add the key: `vercel env add GEMINI_API_KEY`
4. Deploy: `vercel --prod`

`vercel.json` serves `build/web` as static files and `api/scan.js` as the serverless function.

---

## 📖 Usage

### 1. **Scan Waste** 📸
Press the camera button, then take or choose a photo of your waste.

### 2. **Review the Result** 💡
Get the waste type, estimated weight, price and upcycling ideas within seconds. Edit any value before saving.

### 3. **Marketplace** 🛒
Browse items, add them to your cart and check out.

### 4. **Community** 🌱
Share experiences, DIY tutorials and upcycling inspiration.

---

## 🔌 API Documentation

### Base URL
```
/api
```

### Endpoints

#### **POST** `/api/scan`
Upload a photo for AI analysis.

Request:
```json
{
  "image": "base64_encoded_image"
}
```

Response:
```json
{
  "type": "Plastic Bottles",
  "weight": 15,
  "unit": "kg",
  "price": 60000,
  "ideas": [
    { "title": "Bottle planter", "estimatedPrice": 25000 }
  ]
}
```

- `unit` is always one of `kg`, `gram`, `sacks`, `pcs`
- `price` is in Indonesian Rupiah (IDR)
- Errors return a JSON body with an `error` message

---

## 🗺️ Roadmap

The long-term vision for **Trashcash** is lasting social and environmental impact:

### Phase 1: MVP & Validation (Q1 2025)
- [x] Web and mobile app with AI scan
- [x] Basic marketplace for buying and selling waste
- [x] Community and education section
- [ ] Testing with 100+ early users

### Phase 2: Enhanced Marketplace (Q2 2025)
- [ ] Integrated digital payments
- [ ] Logistics and pickup service
- [ ] Rating system for collectors
- [ ] Expansion to 5 major cities

### Phase 3: AI Enhancement (Q3 2025)
- [ ] AI model with 95%+ accuracy
- [ ] Detection of 50+ waste categories
- [ ] Real-time price estimation based on demand
- [ ] Integration with IoT smart bins

### Phase 4: Strategic Partnerships (Q4 2025)
- [ ] Partnerships with national waste banks
- [ ] Partnerships with the recycling industry
- [ ] Integration with corporate CSR programs
- [ ] Certification from the Ministry of Environment

### Phase 5: National Scale (2026)
- [ ] Expansion to 50+ cities in Indonesia
- [ ] B2B platform for industry
- [ ] Carbon credit marketplace
- [ ] Expansion to ASEAN countries

---

## 👥 Contributors

Built with ❤️ by a team of passionate developers and environmentalists:

| Name | Role | Contribution |
|------|------|--------------|
| **Johanes Enda** | Project Lead & Full-Stack Developer | Architecture, Backend API, AI Integration |
| **Jonathan Kevin** | Mobile Developer | Flutter UI/UX, State Management |
| **Jovan Diego** | Business Model | Computer Vision, Model Training |
| **Joshua Pratama** | Data Collection | User Interface, User Experience Design |
| **David Sam** | Backend Developer | Database Design, API Development |

### How to Contribute
1. Fork this repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---

## 📞 Contact

**Team Trashcash**
- 📧 Email: team.trashcash@gmail.com
- 🌐 Website: [trashcash.id](https://trashcash.id)
- 📱 Instagram: [@trashcash.official](https://instagram.com/trashcash.official)
- 💼 LinkedIn: [Trashcash Team](https://linkedin.com/company/trashcash)

**Repository:** [github.com/jovansitungkir30-dot/trashcash](https://github.com/jovansitungkir30-dot/trashcash)

---

<div align="center">
  <p><strong>Let's turn waste into blessings together! 🌱♻️</strong></p>
  <p><em>"Every piece of trash is a treasure waiting to be discovered"</em></p>
</div>
