# CraftD Flutter example

This example renders a JSON payload with the built-in `CraftDTextView` and
`CraftDButton` builders and handles a button deeplink through `onAction`.

From the repository checkout:

```sh
cd flutter/craftd_widget/example
flutter pub get
flutter test
flutter create --platforms=android,ios,web .
flutter run
```

The platform generation command creates local runners; they are not required
for the widget test. See [`lib/main.dart`](lib/main.dart) for the full runnable
example. In an existing app, add `craftd_widget` to your pubspec and copy the
screen into your app; the path dependency here is for repository development.

## Payload and rendering

Each item has a `key` and `value`. Decode the response with `jsonDecode`, map
items through `SimpleProperties.fromJson`, and pass the list to `CraftDynamic`
with a `CraftDBuilderManager` and an `onAction` callback. The example uses an
embedded fixture so it needs no server or credentials. For production, fetch
JSON with your app's HTTP client and validate it before rendering.

`CraftDynamic` is a scrollable list: put it in a bounded area, such as a
Scaffold body or an Expanded child of a Column. Keep the manager outside build
when registering custom builders. Use `manager.add([yourBuilder])` to replace
an official builder with the same key.

Actions carry data such as `deeplink` and analytics. The host decides which
routes are allowed and how to handle analytics. This example handles only
`craftd://continue` and shows a SnackBar. Unknown component keys render empty.

Explicit colors keep this example compatible with the current published
package. See the [Flutter guide](https://codandotv.github.io/CraftD/how-to-use/futter/)
for custom builders and the repository's `flutter/sample` for a larger sample.
