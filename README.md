# 🚀 FuelDash — Doorstep Petrol & Diesel Delivery App for India 🇮🇳

FuelDash is a complete, production-grade on-demand fuel delivery web application engineered for Indian metros (Coimbatore, Chennai, Bengaluru, Mumbai, Delhi). Designed with a high-octane fuel aesthetic, glassmorphism UI, real-time GPS fleet tracking, and strict PESO (Petroleum & Explosives Safety Organisation) compliance.

---

## 🌟 Highlights & Key Features

- **Fuel Theme & Visual Polish:**
  - Deep charcoal backgrounds (`#080a0f`), fuel-orange (`#ff6600`), amber (`#f59e0b`), and neon-yellow glow accents.
  - Interactive **Fuel Nozzle Hero Animation** with real-time fluid stream and digital tank level gauge.
  - **Animated Delivery Truck Highway Banner** cruising continuously across the screen.
  - **Animated India Map** with pulsating dots on active metro hubs (Coimbatore, Chennai, Bengaluru, Mumbai, Delhi).
  - Floating ambient fuel droplet particle system (Canvas engine).
  - Animated live counters: *10,000+ Litres Delivered*, *500+ Happy Customers*, *99.8% On-Time SLA*.
  - Dark / Light mode toggle.

- **Fixed Indian Fuel Pricing & Live Cost Engine:**
  - **Petrol:** ₹120 / Litre
  - **Diesel:** ₹115 / Litre
  - Dynamic quantity slider & steppers (Min 5L, Max 100L).
  - Configurable delivery fees (₹5/km or flat ₹50 base) + Express surcharge (₹99 for 30-min priority).
  - Statutory 18% GST tax invoice calculation.

- **Interactive Maps & 20 km Delivery Radius Enforcement:**
  - Dual map engine: **Google Maps API** + zero-configuration interactive map with custom Indian fuel station markers (IndianOil, BPCL, HP, Shell, Jio-bp).
  - Accurate **Haversine Distance Formula** calculation between selected petrol pump and delivery doorstep.
  - **Strict 20 km delivery radius rule**: Orders beyond 20 km are immediately flagged with a warning banner: *"Sorry, delivery is available only within 20 km of the selected petrol pump."*
  - Renders a 20 km radius boundary circle around the chosen pump, plus direct route trajectory and estimated delivery duration.

- **8-Step Frictionless Order & Payment Flow:**
  1. Select fuel grade (Petrol / Diesel).
  2. Select quantity (5L – 100L) with live price breakdown.
  3. Pick nearby pump & drop doorstep delivery pin.
  4. Confirm recipient contact and parking level/landmark.
  5. Choose Standard (60-90 min) or Express (30 min) delivery.
  6. Review order summary & GST invoice.
  7. Payment: Cash on Delivery (COD) + simulated Razorpay/UPI gateway (QR code, Google Pay, PhonePe, Paytm, BHIM, Cards).
  8. Order confirmation with animated confetti, success checkmark, and tracking ID (`FD-IND-XXXX`).

- **Safety & Regulatory Compliance:**
  - PESO certified Mobile Refuelling Units (MRU) notice.
  - Mandatory 18+ age verification checkbox at checkout.
  - Anti-static grounding and double-walled aerospace container certification notices.

- **Live Fleet Tracking:**
  - Live animated delivery truck moving on the map along the delivery route towards destination.
  - 4-stage delivery status stepper: *Placed ➔ Confirmed ➔ Out for Delivery ➔ Delivered*.
  - Assigned technician telemetry: driver photo, contact button, vehicle registration number (`TN 38 BG 4291` / `KA 01 EK 7741`), and live ETA countdown.

- **User Accounts & Admin Operations:**
  - JWT Authentication, bcrypt password encryption, and Google Sign-In support.
  - Forgot password flow with simulated 6-digit OTP verification.
  - Profile management with saved addresses (Home, Office, Fleet Yard).
  - Full **Admin Dashboard**: Live order status updating, dynamic fuel pricing editor (adjust Petrol/Diesel rates live), and petrol pump fleet manager.

---

## 🛠️ Tech Stack

| Layer | Technologies |
|---|---|
| **Frontend** | React 18, Vite, Tailwind CSS, Framer Motion, Leaflet, Lucide Icons, Canvas Confetti |
| **Backend** | Node.js, Express, REST APIs, JWT, Bcrypt.js, CORS |
| **Database** | MongoDB with Mongoose ODM + Resilient Zero-Config Embedded Store Fallback |
| **Maps** | Google Maps JavaScript API + Places API support + Leaflet OpenStreetMap fallback |
| **Compliance** | PESO guidelines, Legal Metrology calibration, 18+ ID verification |

---

## 📂 Project Directory Structure

```
EMERFUE/
├── client/
│   ├── index.html
│   ├── package.json
│   ├── vite.config.js
│   ├── tailwind.config.js
│   ├── postcss.config.js
│   ├── .env.example
│   └── src/
│       ├── main.jsx
│       ├── App.jsx
│       ├── index.css
│       ├── context/
│       │   ├── AuthContext.jsx
│       │   ├── ThemeContext.jsx
│       │   └── OrderContext.jsx
│       ├── components/
│       │   ├── Navbar.jsx
│       │   ├── Footer.jsx
│       │   ├── FuelDropletsBackground.jsx
│       │   ├── DeliveryTruckBanner.jsx
│       │   ├── AnimatedIndiaMap.jsx
│       │   ├── FuelNozzleHeroAnimation.jsx
│       │   ├── AnimatedCounter.jsx
│       │   ├── MapSelector.jsx
│       │   ├── LiveTrackerMap.jsx
│       │   └── PaymentModal.jsx
│       ├── pages/
│       │   ├── HomePage.jsx
│       │   ├── OrderFuelPage.jsx
│       │   ├── OrderConfirmationPage.jsx
│       │   ├── MyOrdersPage.jsx
│       │   ├── OrderTrackingPage.jsx
│       │   ├── AuthPage.jsx
│       │   ├── ForgotPasswordModal.jsx
│       │   ├── ProfilePage.jsx
│       │   └── AdminDashboardPage.jsx
│       └── utils/
│           ├── api.js
│           └── haversine.js
├── server/
│   ├── package.json
│   ├── server.js
│   ├── .env
│   ├── .env.example
│   ├── config/
│   │   ├── db.js
│   │   └── store.js
│   ├── middleware/
│   │   └── authMiddleware.js
│   ├── models/
│   │   ├── User.js
│   │   ├── Order.js
│   │   ├── Pump.js
│   │   └── Settings.js
│   ├── routes/
│   │   ├── authRoutes.js
│   │   ├── pumpRoutes.js
│   │   ├── orderRoutes.js
│   │   └── adminRoutes.js
│   └── seed/
│       └── seedData.js
├── package.json (root runner)
└── README.md
```

---

## ⚡ Quick Start & Run Instructions

### 1. Prerequisites
- **Node.js**: v18 or higher (v24 LTS verified)
- **MongoDB**: Optional (If local MongoDB is running, it connects automatically. If not installed or stopped, FuelDash activates its built-in zero-config database store so you can test all features immediately without any setup!)

### 2. Run the Backend Server
In the root directory or in `server/`:
```bash
cd server
npm start
```
> The server starts on **http://localhost:5000** and auto-seeds 15 petrol pumps across Coimbatore, Chennai, Bengaluru, Mumbai, and Delhi, plus demo customer and admin accounts.

### 3. Run the Frontend Client
In a new terminal window:
```bash
cd client
npm run dev
```
> The client launches on **http://localhost:5173**. Open this in your browser to experience FuelDash!

### 4. Or Run Both Concurrently
From the root directory:
```bash
npm run dev
```

---

## 🔑 Demo Login Credentials

For quick testing, the Sign In page contains **1-Click Demo Buttons** or you can type:

| Role | Username / Email | Password | Access |
|---|---|---|---|
| **Demo Customer** | `customer@fueldash.in` | `customer123` | Ordering, History, Live Tracking, Profile |
| **Demo Admin** | `admin@fueldash.in` | `admin123` | Full Admin Console, Live Price Editor, Pump Fleet |

---

## 🗺️ Seeded Petrol Pumps in India

FuelDash comes pre-loaded with verified petrol stations in key Indian hubs:

1. **Coimbatore**:
   - *Indian Oil Swathi Fuels* (Cross Cut Road, Gandhipuram)
   - *Bharat Petroleum Auto Care* (Avinashi Road, Peelamedu)
   - *HPCL City Station* (DB Road, RS Puram)
   - *Shell Fuel Station Singanallur* (Trichy Road)
   - *Jio-bp Mobility Station* (Sathy Road, Saravanampatti)

2. **Chennai**:
   - *Bharat Petroleum Express* (Mount Road, Anna Salai)
   - *Indian Oil City Point* (Pondy Bazaar, T. Nagar)
   - *HP OMR IT Corridor Station* (Thoraipakkam, OMR)
   - *Shell Auto Care Guindy* (Inner Ring Road, Guindy)

3. **Bengaluru**:
   - *IndianOil COCO Koramangala* (80ft Road, 4th Block)
   - *Shell Indiranagar 100ft Hub* (HAL 2nd Stage)
   - *Bharat Petroleum Greenways* (HSR Layout Sector 1)
   - *HP Whitefield Tech Fuel Station* (ITPL Main Road)

4. **Mumbai & Delhi**:
   - *IndianOil BKC Auto Hub* (Bandra Kurla Complex, Mumbai)
   - *IndianOil Connaught Hub* (Outer Circle, Connaught Place, New Delhi)

---

## 🔒 Safety, PESO & Legal Metrology

- All refuelling operations are conducted by PESO hazmat certified delivery partners.
- Mobile Refuelling Units feature double-walled aluminum alloy tanks with spark arrestors and grounding clamps.
- All deliveries require explicit **18+ age verification** and address confirmation.
