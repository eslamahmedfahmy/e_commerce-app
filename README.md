# shop_app (e_commerce-app)

A Flutter shopping app: sign up and login, home with banners, categories and products, product details, search, favorites, cart, orders, complaints, notifications, profile, and a map screen to pick a delivery place.

## Backend

The app talks to the hosted [shop-api](https://github.com/eslamahmedfahmy/shop-api) (live at `https://shop-api-rtk0.onrender.com/api/`). It replaces the old student demo API, which no longer resolves.

- The base URL is the default. Override it with `--dart-define=API_BASE_URL=https://your-host/api/` (keep the trailing slash).
- The server runs on a free Render tier. After idle time the first request can take 30 to 60 seconds. Wait and retry.

## Screenshots

The first three are from this branch's own web build: `flutter build web
--release`, served locally, opened in headless Chrome at 390x844, signed in
with a test account on the live shop-api backend.

| Login | Register | Home |
|---|---|---|
| <img src="docs/screenshots/login.png" width="240"> | <img src="docs/screenshots/register.png" width="240"> | <img src="docs/screenshots/home.png" width="240"> |

The rest were captured in the earlier review noted below and have not been
re-captured on this branch.

| Category | Details | Search |
|---|---|---|
| <img src="docs/screenshots/category.png" width="240"> | <img src="docs/screenshots/details.png" width="240"> | <img src="docs/screenshots/search.png" width="240"> |

| Favorites | Cart | Orders |
|---|---|---|
| <img src="docs/screenshots/favorites.png" width="240"> | <img src="docs/screenshots/cart.png" width="240"> | <img src="docs/screenshots/orders.png" width="240"> |

| Settings | Edit profile | Notifications |
|---|---|---|
| <img src="docs/screenshots/settings.png" width="240"> | <img src="docs/screenshots/edit_profile.png" width="240"> | <img src="docs/screenshots/notifications.png" width="240"> |

| Complaint sent | | |
|---|---|---|
| <img src="docs/screenshots/complaint_sent.png" width="240"> | | |

## Verification

Checked on this branch:

- `flutter analyze`: no issues.
- `flutter test`: 4 of 4 pass.
- The backend host answers: `https://shop-api-rtk0.onrender.com/api/` returned its usual JSON 404 for the bare path today.

Not verified on this branch: the app running end to end against that backend (only login, register and the home feed were driven in the browser for the screenshots above), and the Android build, which the workflow in `.github/workflows/flutter.yml` runs for the first time.

Recorded in an earlier review, not re-run since:

- Passed then: register, login, logout and login again, home with images, favorites, add to cart and cart total, product details, search, category list, orders list, cancel order, send complaint, settings page, notifications screen (empty state), edit profile (saved on the server, checked with a fresh login).
- Not covered then: Android and iOS builds, the map screen and checkout place picker (needs a Google Maps key, so test orders were created through the API), a notification list with real items (the server had none), error paths of edit profile (duplicate or invalid email).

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

## Modules

- `lib/core/network`: shared Dio client, base URL from `API_BASE_URL`.
- `lib/core/services`: secure token storage.
- `lib/features/authentication`: register, login, logout.
- `lib/features/home_data`: products, categories, banners, search, details, orders, complaints.
- `lib/features/Setting`: profile, edit profile (`PUT update-profile`), notifications (opened from the home bell), orders, complaints.
- `lib/features/favorite`, `cart`, `google_map`.
- Complaints send the signed-in user's own name, phone and email.
