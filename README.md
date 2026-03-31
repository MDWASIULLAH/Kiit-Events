# 🎓 KIIT Events Hub

A premium, all-in-one platform designed to revolutionize how students interact with campus life at KIIT. From discovering technical workshops to joining cultural societies and earning certificates, KIIT Events Hub is the digital heartbeat of university engagement.

### 🌐 [Live Website](https://kiitevents.vercel.app/)

![KIIT Events Banner](<website .png>)

---

## ✨ Key Features

### 👨‍🎓 For Students
- **Personalized Dashboard**: Track registered events, certificates, and participation analytics.
- **Digital ID & QR Tickets**: Seamless event check-ins with unique QR-based identity.
- **Event Watchlist**: Never miss an update by saving events to your personal watchlist.
- **Certificate Portal**: Automatically generate and download verified PDF certificates for attended events.
- **XP & Leaderboard**: Gamified experience—earn XP for participation and climb the campus leaderboard.
- **Society Discovery**: Explore and join various technical, cultural, sports, and literary societies.

### 🏢 For Society Organizers
- **Event Management**: Create, edit, and manage event listings with dynamic registration forms.
- **Real-time Analytics**: Track registration trends and attendee demographics.
- **Society Portal**: Manage society profiles, recruitment processes, and member lists.

### 🛡️ Administrative Control
- **Super-Admin Dashboard**: Full oversight of the platform, including society approvals and global system configurations.
- **Nexus Chat**: Real-time communication bridge for coordination and support.

---

## 🛠️ Technology Stack

- **Frontend**: 
  - **HTML5 & Vanilla JavaScript (ES6+)** for core logic.
  - **Tailwind CSS** (via CDN) for modern, responsive, and high-performance styling.
  - **Chart.js** for interactive data visualizations and analytics.
  - **jsPDF** for dynamic certificate generation.
- **Backend & Infrastructure**:
  - **Supabase**: Powering Authentication, PostgreSQL Database, and Real-time subscriptions.
  - **Vercel**: High-performance hosting and deployment.

---

## 📂 Project Structure

```text
├── super-admin/         # Super admin specific dashboards
├── About/               # Dedicated about pages and assets
├── assets/              # Static assets (images, logos)
├── migrations/          # Supabase database schema migrations
├── supabase-backend/    # Edge functions and backend configurations
├── index.html           # Main landing page
├── auth.html            # Unified login/signup portal
├── student-dashboard.js # Core logic for student interactive features
├── script.js            # Main application router and shared logic
├── supabase.js          # Supabase client configuration
└── vercel.json          # Vercel deployment configuration
```

---

## 🚀 Getting Started

### Prerequisites
- A modern web browser.
- A Supabase project (if running your own instance).

### Local Setup
1. **Clone the repository**:
   ```bash
   git clone https://github.com/yourusername/kiit-events.git
   cd kiit-events
   ```
2. **Configure Supabase**:
   - Rename `supabase_keys.json.example` (if exists) or create a `supabase.js` file with your credentials.
3. **Run locally**:
   Since it's a static site, you can use any local server:
   ```bash
   # Using Live Server (VS Code Extension)
   # Or using Python
   python -m http.server 8000
   ```

---

## 🎨 Design Philosophy

KIIT Events Hub focuses on **Premium Aesthetics** and **Dynamic Interactions**:
- **Glassmorphism**: Subtle blur effects and transparent surfaces.
- **Dark Mode First**: A sleek, focused interface that reduces eye strain.
- **Micro-animations**: Smooth transitions and hover effects for a responsive feel.

---

## 🤝 Credits

Made with ❤️ by the students of KIIT.

- **Main Link**: [https://kiitevents.vercel.app/](https://kiitevents.vercel.app/)
- **Contact**: Reach out via the platform's support chat.

---
© 2026 KIIT Events. All rights reserved.
