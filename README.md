# E-commerce UI test

A small shop UI built as a test project: three screens, BLoC for state, custom page transitions.

- **Splash** screen that leads into the app
- **Home** with the product list
- **Product detail** opened with a custom page transition

There's no backend. Products come from local fake data, since the point was the UI and state handling.

```
lib/
  pages/    splash, home, product detail
  bloc/     product state
  model/    product model
  data/     fake products
  styles/   colours and text styles
  tools/    helpers
```

```bash
flutter pub get
flutter run
```
