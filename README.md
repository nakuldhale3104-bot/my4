# Smart Cafe Frontend (Flutter)

Production-focused Flutter foundation for LAN-first Smart Cafe tablets and runner devices.

## Run

```bash
flutter pub get
flutter run \
  --dart-define=API_BASE_URL=http://192.168.1.10:3000/api \
  --dart-define=SOCKET_URL=http://192.168.1.10:3000 \
  --dart-define=DEVICE_ROLE=tablet
```

## Initial architecture

- `lib/src/core/config`: compile-time environment config.
- `lib/src/core/network`: API and Socket.io clients with LAN-safe defaults.
- `lib/src/core/storage`: lightweight local persistence abstraction.
- `lib/src/core/di`: service bootstrap/registry.
- `lib/src/features`: feature-first UI modules.

## Next suggested implementation

1. Menu catalogue feature + repository layer.
2. Cart domain models and offline queue for order submission.
3. Socket events for kitchen/order status sync.
4. Runner app screens toggled by `DEVICE_ROLE`.
