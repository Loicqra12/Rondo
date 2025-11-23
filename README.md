# Rondo

**Connecte tes vibes.**

Rondo est une application mobile qui permet d'organiser et découvrir des événements en Côte d'Ivoire : chills, fêtes, soirées, maquis, bars, lounges ou maisons privées. Les utilisateurs peuvent publier des stories géolocalisées pour partager l'ambiance en temps réel.

## 📱 Stack Technique

### Mobile (Flutter)
- **Framework** : Flutter 3.7+
- **State Management** : Riverpod
- **Maps** : Google Maps Flutter
- **Design** : Néon Liquide (dark mode, glassmorphism, neon accents)

### Backend (Node.js)
- **Runtime** : Node.js
- **Framework** : Express
- **Database** : MongoDB
- **Auth** : JWT

## 🚀 Installation

### Prérequis
- Flutter SDK 3.7+
- Node.js 18+
- MongoDB (local ou Atlas)

### Backend
```bash
cd backend
npm install
cp .env.example .env  # Configurer les variables d'environnement
npm run dev
```

### Mobile
```bash
cd rondo_mobile
flutter pub get
flutter run -d chrome  # Ou -d <device>
```

## 📁 Structure du Projet

```
Rondo/
├── backend/              # API Node.js + MongoDB
│   ├── models/          # Mongoose schemas
│   ├── routes/          # API routes
│   └── middleware/      # Auth middleware
└── rondo_mobile/        # Application Flutter
    ├── lib/
    │   ├── core/        # Theme, widgets partagés
    │   └── features/    # Écrans par fonctionnalité
    └── assets/          # Images, map styles
```

## 🎨 Design Philosophy

**Néon Liquide** : Interface sombre avec accents bleu néon, effets de glassmorphisme, et animations fluides pour une expérience immersive.

## 📄 License

MIT

---

Créé avec ❤️ en Côte d'Ivoire
