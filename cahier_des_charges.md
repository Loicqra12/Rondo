# CAHIER DES CHARGES – Application Mobile RONDO

## 1. Présentation du projet
*   **Nom du produit** : Rondo
*   **Type** : Application mobile (Android / iOS) + plateforme web future
*   **Concept** : Réseau social d’événements permettant à toute personne ou établissement (maquis, bars, lounges, restaurants, etc.) d’organiser, publier et promouvoir des fêtes, chill, soirées et événements partout en Côte d’Ivoire.
*   **Slogan proposé** : Connecte tes vibes.

## 2. Objectifs du projet
### 🎯 Objectif principal
Créer une plateforme communautaire qui connecte les personnes autour d’événements, avec géolocalisation, publication de soirées, interaction sociale et services intégrés.

### 🎯 Objectifs secondaires
*   Faciliter la découverte des soirées en fonction de la localisation et des préférences.
*   Permettre aux établissements d’augmenter leur visibilité et leurs revenus.
*   Offrir à tout particulier la possibilité de créer un événement privé ou public.
*   Intégrer des services additionnels : billetterie, cagnotte, réservations, prestataires.

## 3. Public cible
*   Jeunes actifs / étudiants (18 – 35 ans)
*   Organisateurs de soirées / promoteurs événementiels
*   Propriétaires de maquis / bars / lounges / restaurants
*   DJs, artistes, photographes, prestataires événementiels

## 4. Fonctionnalités détaillées
### 🔹 Compte & Profil
| Utilisateur | Établissement | Organisateur |
| :--- | :--- | :--- |
| Voir / suivre événements | Statistiques | Gestion d’événement |
| Publier stories / photos | Pages promos | Billetterie |
| RSVP | Menu boissons/nourriture | Cagnotte |
| Messagerie | Offres fidélité | Liste d’invités |

### 🔹 Flux d’événements
*   Carte géolocalisée des soirées
*   Filtre par : ambiance, prix, quartier, heure, type d’événement
*   Events publics / privés / VIP

### 🔹 Interactions sociales
*   Likes, commentaires, partages
*   Stories et Lives durant une soirée
*   Groupes communautaires (ex : “Chilleurs de Cocody”)

### 🔹 Paiements & monétisation
*   Achat de tickets d’accès
*   Cagnotte pour les événements privés (Mobile Money / Wave…)
*   Promotions payantes pour les établissements
*   Offres partenaires (DJ, boissons, sécurité)

### 🔹 Sécurité
*   Vérification des organisateurs et établissements
*   Signalement d’événements ou d’utilisateurs
*   Modération des contenus

## 5. Technologies recommandées
| Partie | Choix recommandé |
| :--- | :--- |
| Application mobile | Flutter |
| Backend | Node.js + Express |
| Base de données | MongoDB |
| Authentification | OTP + Google + Apple |
| Paiement | Mobile Money API / Wave |
| Maps | Google Maps / Mapbox |
| Notifications | Firebase Cloud Messaging |

## 6. Design / UI / UX : "Néon Liquide" (Vision 2025-2026)
*   **Stratégie** : "Free-to-use" au lancement pour adoption massive.
*   **Principe** : Immersif, vivant, radicalement simple.
*   **Palette** :
    *   **Fond** : Noir absolu (#000000) pour économiser la batterie et contraste maximal.
    *   **Lumière (Action)** : Bleu Acier (#4682B4) traité comme un néon (effet glow/halo). Tout ce qui est interactif est lumineux.
*   **Matériaux** : **Glassmorphism** (verre dépoli, translucidité) pour la profondeur.
*   **Typographie** : Sans-serif moderne, large et audacieuse. Texte blanc, mots-clés en Bleu Acier.
*   **Logo** : Symbole sans texte (Bleu Acier & Noir) ✔️ (Fourni par l'utilisateur).

## 7. Écrans & Flux (Détails V1)

### 📱 Écrans Clés
1.  **Splash & Go** : Fond noir, logo néon pulsant, slogan "Connecte tes vibes", bouton "Autoriser & Découvrir".
2.  **Vibe Map (Accueil)** : Carte "Midnight mode", halos pulsants pour les lieux actifs, bulles stories flottantes, nav bar glassmorphic (Recherche, Logo, Profil).
3.  **Story Viewer** : Plein écran, immersif, infos lieu en haut à gauche, bouton "Y ALLER" néon en bas.
4.  **Fiche Express** : Bottom sheet glassmorphic, tags néon (#Chill, #Terrasse), bouton "LANCER L’ITINÉRAIRE", galerie stories.
5.  **Auth (Simple)** : Fond noir, champs bordures néon, "Continuer avec Google/Apple".
6.  **Profil** : Avatar halo, badges (#Explorateur), cartes flottantes (Favoris, Notifs).
7.  **Upload Story** : Prévisualisation, cercle progression bleu, toggle géoloc, bouton "Publier sur la vibe map".
8.  **Recherche** : Panneau latéral gauche, filtres vivants (#Maquis, #DJ), slider distance.
9.  **Tableau de Bord Pro** : Stats (vues, visiteurs), bouton "Publier Story", gestion promos.
10. **Notifications** : Cartes bordure néon, focus sur l'action ("Une nouvelle vibe à 800m").

### 🔄 Parcours Utilisateurs (User Flows)
*   **Découverte** : Splash → Map → Halo → Story → "Y ALLER" → Fiche → Itinéraire.
*   **Contribution** : Map → Publier Story → Upload → Publication sur Map.
*   **Favoris** : Map → Lieu → Fiche → Favoris → Profil → Liste Favoris.
*   **Pro** : Profil → Devenir Pro → Validation → Dashboard → Gestion.
