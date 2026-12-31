# DermoSense

Private source-code delivery for the DermoSense skincare catalogue, ingredient comparison and experience-sharing prototype.

## Structure

- `mobile/`: Flutter mobile application, native iOS integration, assets and tests.
- `backend/`: Node.js / Express API, MySQL migrations, catalogue source data and backend tests.

## Requirements

Flutter SDK compatible with `mobile/pubspec.yaml`, Xcode for iOS deployment, Node.js 22.9 or later, and MySQL. Android is included as a source target but was not evaluated for the project.

## Backend setup

```sh
cd backend
npm ci
cp .env.example .env
# Set your own database and external-service configuration in .env.
npm test
npm start
```

Apply the SQL files according to `backend/sql/README.md`; some files are verification queries or historical catalogue changes, so do not blindly execute every file against an existing database. Existing cloud resources are not created automatically.

## Mobile setup

```sh
cd mobile
flutter pub get
flutter test
flutter run --dart-define=API_BASE_URL=https://YOUR_API_HOST
```

For a physical iPhone, configure your development team in Xcode and enable Developer Mode on the device. Google Sign-In requires your own compatible OAuth client configuration; see the component READMEs.

## Demo accounts

The interface includes labelled synthetic demonstration profiles. Their passwords are deliberately absent from this delivery. Supply `DEMO_PASSWORD_1` through `DEMO_PASSWORD_4` via Flutter build configuration if you are authorised to use those accounts. Without these values, sign in manually with a test account.

## Security and delivery scope

This repository excludes local environment files, private keys, database backups, runtime logs and personal user records. API keys remain server-side. Never commit `.env` files or production database exports. The source upload is an isolated copy; the original working directories and installed application are unchanged.

Product catalogue data and bundled font licences are retained with their source references. Third-party product images and cloud storage contents are not bundled. This is a university prototype and does not diagnose conditions or guarantee product safety.
