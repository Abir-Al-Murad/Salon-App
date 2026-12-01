# Smart Salon Flutter app

Feature data and domain layers connect to the TypeScript API in `../Server`. The existing auth architecture is the reference pattern. Matching layers are now scaffolded for catalog, bookings and queue, transfers, staff, dashboard, finance, inventory, reviews, and notifications; this work adds API models, remote data sources, repository contracts and implementations, and use cases without adding screens.

## Run against the local API

Start the backend and database, apply migrations, seed an administrator, and run the API from `Server` as described in its README. Then launch the Flutter client:

```sh
cd salon_app
flutter pub get
flutter run
```

The API base URL defaults to `http://10.0.2.2:5000/api/v1` for an Android emulator. Override it for another device or deployment:

```sh
flutter run --dart-define=API_BASE_URL=http://localhost:5000/api/v1
```

For a physical phone, replace `localhost` with the development machine's LAN IP. The Android debug manifest allows local HTTP traffic; use HTTPS for production builds.
