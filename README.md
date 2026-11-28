# shop_app (e_commerce-app)

A Flutter shopping app: sign up and login, home with banners, categories and products, product details, search, favorites, cart, orders, complaints, notifications, profile, and a map screen to pick a delivery place. It uses the public student demo API at `https://student.valuxapps.com/api/`.

| Login | Login validation | Sign up |
|-------|------------------|---------|
| ![Login](docs/screenshots/login.png) | ![Validation](docs/screenshots/login_validation.png) | ![Sign up](docs/screenshots/signup.png) |

Screenshots are from the web build. Screens behind login (home, cart, favorites) were not captured.

## Requirements

- Flutter stable with Dart SDK `>=3.4 <4.0`
- Android: minSdk 23 (needed by `flutter_secure_storage`)

## Run

```bash
flutter pub get
flutter run --dart-define=GOOGLE_MAPS_API_KEY=your_google_maps_key
```

| Define | Required | Purpose |
|--------|----------|---------|
| `GOOGLE_MAPS_API_KEY` | only for the map screen | Google Places key used for place search and details. Without it, place search returns nothing. |

No key is stored in the repo. Do not commit yours. For local use, keep keys in a file outside the repo, for example `--dart-define-from-file=../shop_app.env.json`.

## Google Maps setup (map screen)

The map screen uses `google_maps_flutter`, which also needs the key on each platform. Add it locally and keep it out of commits:

- Android: in `android/app/src/main/AndroidManifest.xml`, inside `<application>`, add
  `<meta-data android:name="com.google.android.geo.API_KEY" android:value="YOUR_MAPS_KEY"/>`
- iOS: in `ios/Runner/AppDelegate.swift`, `import GoogleMaps` and call `GMSServices.provideAPIKey("YOUR_MAPS_KEY")` in `application(_:didFinishLaunchingWithOptions:)`.
- Web: add the Maps JavaScript API script with your key to `web/index.html`.

Enable the Places API and Maps SDKs for the key in Google Cloud, and restrict the key to your app.

## Project notes

- One shared `Dio` client (`lib/core/network/dio_client.dart`) with 20 s timeouts. It adds the auth token to every request except sign in and sign up.
- The auth token is stored with `flutter_secure_storage`. A token saved by an older version in SharedPreferences is moved on first start.
- Run the tests with `flutter test`.
