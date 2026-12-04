# TrashCash Technical Documentation

## Arsitektur Aplikasi

### Frontend Architecture
```
trashcash-prototype/
├── index.html          # Main application entry point
├── chat.html           # Chat detail page
├── demo.html           # Feature showcase page
├── ai-demo.html        # AI detection demo
├── styles.css          # Main stylesheet with design system
├── script.js           # Application logic and interactions
├── data.js             # Sample data and mock API
├── manifest.json       # PWA manifest
├── package.json        # Project configuration
└── README.md           # User documentation
```

### Design System Implementation

#### Color Palette
```css
:root {
    --eco-green: #27AE60;        /* Primary brand color */
    --cuan-yellow: #F39C12;      /* Secondary/accent color */
    --neutral-white: #FFFFFF;    /* Background */
    --neutral-gray-light: #F2F2F7; /* Cards, inputs */
    --neutral-gray-medium: #8A8A8E; /* Secondary text */
    --neutral-gray-dark: #1C1C1E;  /* Primary text */
    --error-red: #E74C3C;        /* Error states */
    --info-blue: #007AFF;        /* Information */
}
```

#### Typography Scale
```css
--heading-1: 28px;    /* Page titles */
--heading-2: 22px;    /* Section titles */
--body: 17px;         /* Main content */
--caption: 14px;      /* Labels, captions */
```

#### Component Library

**Buttons:**
- `.btn-primary`: Main actions (green background)
- `.btn-secondary`: Secondary actions (green border)
- `.btn-text`: Tertiary actions (text only)

**Cards:**
- `.offer-card`: Waste listing cards
- `.stat-card`: Statistics display
- `.chat-item`: Chat conversation items

**Modals:**
- `.modal`: Base modal container
- `.modal-content`: Modal body
- `.overlay`: Background overlay

### JavaScript Architecture

#### Core Functions
```javascript
// Navigation
showHome()          # Display home page
showSearch()        # Display search page
showChat()          # Display chat page
showProfile()       # Display profile page

// Modal Management
showModal(modal)    # Show specific modal
hideModal(modal)    # Hide specific modal
closeAllModals()    # Close all open modals

// Waste Selling Flow
openCameraModal()   # Start photo capture
takePicture()       # Simulate photo taking
showPhotoPreview()  # Display photo with form
showPreview()       # Show offer preview
publishOffer()      # Publish the offer

// Data Management
loadOffers()        # Load sample offers
createOfferCard()   # Generate offer HTML
```

#### State Management
```javascript
// Application State
let currentPhoto = null;      // Current captured photo
let currentOfferData = null;  // Current offer being created
let sampleOffers = [...];     // Available offers list

// User State (from data.js)
currentUser: {
    id, name, location, rating, 
    totalTransactions, totalEarnings
}
```

### Data Structure

#### Offer Object
```javascript
{
    id: number,
    type: string,           // 'Kardus', 'Botol Plastik', etc.
    weight: number,
    unit: string,           // 'kg', 'karung'
    price: string,          // 'Buka Nego', 'Rp 15.000'
    estimatedPrice: number,
    location: string,
    distance: number,       // in km
    seller: {
        id, name, rating, avatar
    },
    images: string[],
    description: string,
    createdAt: string,
    status: string          // 'available', 'sold', 'reserved'
}
```

#### Chat Conversation
```javascript
{
    id: number,
    participant: {
        id, name, rating, avatar
    },
    lastMessage: string,
    lastMessageTime: string,
    unreadCount: number,
    messages: [
        {
            id, senderId, text, timestamp, type
        }
    ]
}
```

### Progressive Web App Features

#### Manifest Configuration
- **App Name:** TrashCash - Marketplace Sampah
- **Display Mode:** Standalone (fullscreen app experience)
- **Theme Color:** #27AE60 (EcoGreen)
- **Icons:** SVG icons in multiple sizes
- **Shortcuts:** Quick access to Sell and Search features

#### PWA Features Implemented
- ✅ Responsive design (mobile-first)
- ✅ Manifest.json for installability
- ✅ Meta tags for iOS compatibility
- ✅ Offline-ready structure
- ⏳ Service Worker (future implementation)
- ⏳ Push notifications (future implementation)

### Performance Optimizations

#### CSS Optimizations
- CSS custom properties for consistent theming
- Efficient grid and flexbox layouts
- Minimal external dependencies
- Optimized animations and transitions

#### JavaScript Optimizations
- Vanilla JS for minimal bundle size
- Event delegation for better performance
- Lazy loading of content
- Efficient DOM manipulation

#### Image Optimizations
- SVG icons for scalability
- Placeholder images for demos
- Compressed image formats (future: WebP)

### Browser Compatibility

#### Supported Browsers
- ✅ Chrome 80+ (Android/Desktop)
- ✅ Safari 13+ (iOS/macOS)
- ✅ Firefox 75+ (Android/Desktop)
- ✅ Edge 80+ (Desktop)

#### Fallbacks
- CSS Grid with Flexbox fallback
- SVG with PNG fallback for icons
- Modern JS with polyfills (if needed)

### Development Workflow

#### Local Development
```bash
# Install dependencies
npm install

# Start development server
npm run dev        # Live reload server on port 3000
npm start          # Basic HTTP server

# Build for production
npm run build      # Minify and optimize files
```

#### File Structure Best Practices
- Separation of concerns (HTML/CSS/JS)
- Modular JavaScript functions
- Reusable CSS components
- Consistent naming conventions

### API Integration Points

#### Future Backend Integration
```javascript
// User Authentication
POST /api/auth/login
POST /api/auth/register
GET  /api/auth/profile

// Offers Management
GET  /api/offers              # List all offers
POST /api/offers              # Create new offer
GET  /api/offers/:id          # Get offer details
PUT  /api/offers/:id          # Update offer
DELETE /api/offers/:id        # Delete offer

// Chat System
GET  /api/conversations       # User's conversations
POST /api/conversations       # Start new conversation
GET  /api/conversations/:id/messages  # Get messages
POST /api/conversations/:id/messages  # Send message

// File Upload
POST /api/upload/photo        # Upload waste photos

// Geolocation
GET  /api/offers/nearby?lat=&lng=&radius=  # Nearby offers
```

### Security Considerations

#### Data Validation
- Input sanitization for all forms
- Image upload validation
- Location data privacy
- User authentication tokens

#### Privacy Features
- Location permission requests
- Data anonymization options
- GDPR compliance ready
- Secure chat encryption (future)

### Testing Strategy

#### Unit Testing (Future)
- JavaScript function testing
- CSS component testing
- Form validation testing

#### Integration Testing (Future)
- User flow testing
- API integration testing
- Cross-browser testing

#### User Acceptance Testing
- ✅ Sell waste flow completion
- ✅ Search and filter functionality
- ✅ Chat interface usability
- ✅ Mobile responsiveness

### Deployment

#### Static Hosting
- GitHub Pages
- Netlify
- Vercel
- Firebase Hosting

#### CDN Configuration
- Gzip compression
- Browser caching
- Image optimization
- Minification

### Monitoring & Analytics

#### Performance Metrics
- Page load times
- User interaction tracking
- Conversion rates (offer creation/completion)
- Mobile usage patterns

#### Error Tracking
- JavaScript error logging
- User feedback collection
- Performance bottleneck identification

---

**Last Updated:** July 2025  
**Version:** 1.0.0  
**Team:** TrashCash Development Team
