<p align="center"><img src="icons/play_store_icon_512.png" width="120" alt="Lawwin"></p>

# Lawwin – لوّن

App Android (Flutter) pour enfants : colorier et apprendre l'arabe.
Langue principale : **portugais**, aussi en anglais, français et arabe.

## Ce que contient l'app
- **Studio de coloriage** : 23 dessins (20 lettres arabes + 3 pages de chiffres), voix en arabe + traduction.
- **10 livres d'activités** (coloriage, tracé au doigt, chiffres, formes, mots, Ramadan et Aïd) : 227 pages.
- **3 niveaux d'âge** : 2–4 ans, 5–7 ans, 8 ans et +.
- **Récompenses** : étoiles, galerie des dessins de l'enfant, 5 trophées.
- **100 % hors ligne** : aucune connexion internet, aucune donnée collectée.

## Lancer l'app sur un téléphone Android
1. Installer **Flutter** et **Android Studio**.
2. Dans Android Studio : *Settings › Languages & Frameworks › Android SDK › SDK Tools*,
   cocher *Show Package Details* puis **NDK (Side by side) 28.2.13676358**, et cliquer sur *Apply*.
3. Sur le téléphone : activer les **options pour développeurs** et le **débogage USB**, brancher le câble USB et autoriser l'ordinateur.
4. Sous Windows : double-cliquer sur **`LANCER.bat`**.
   Ailleurs :
   ```
   flutter create --org com.lawwin --project-name lawwin_coloring --platforms android .
   flutter pub get
   flutter run
   ```

## Publier sur Google Play
1. **`CREER-CLE-PLAY.bat`** crée la clé de signature (`.jks`) et `android/key.properties`.
   Ces deux fichiers ne doivent **jamais** aller sur GitHub : ils sont dans `.gitignore`.
2. **`PUBLIER-PLAY.bat`** fabrique `build/app/outputs/bundle/release/app-release.aab`, à envoyer sur la Google Play Console.

## Organisation du projet
| Dossier | Contenu |
|---|---|
| `lib/main.dart` | l'app Flutter : WebView plein écran, voix (flutter_tts), bouton retour |
| `assets/index.html` | l'accueil : studio, bibliothèque, âges, étoiles, galerie |
| `assets/books/` | les 10 livres × 4 langues (`b1_pt.html`, …) |
| `assets/covers/` | les couvertures des livres |
| `android/` | la configuration Android (icône, écran de démarrage, signature) |
| `icons/` | l'icône 512 px pour Google Play |

Identifiant de l'app : `com.lawwin.lawwin_coloring`. Il ne pourra plus changer une fois l'app publiée.
