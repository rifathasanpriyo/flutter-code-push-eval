# Flutter OTA Code Push Prototype (`dart_eval` + `flutter_eval`)

A lightweight Over-The-Air (OTA) Code Push prototype for Flutter using a pure Dart bytecode interpreter (`dart_eval` & `flutter_eval`) — update Flutter UI and logic dynamically on a real device via compiled `.evc` bytecode **without rebuilding or forking the Flutter Engine**.

## Project Structure

```text
.
├── ota_demo_app/   # Main Flutter host app (HotSwapLoader + HotSwap)
└── ota_patch/      # Dynamic patch package compiled to .evc bytecode
```

## How It Works

1. **Host App (`ota_demo_app`):** Wraps the app in `HotSwapLoader` and marks replaceable UI sections with `HotSwap(id: '#home_page', ...)`. If no patch is available, it falls back cleanly to the original native Flutter UI.
2. **Patch Package (`ota_patch`):** Defines replacement widgets/logic annotated with `@RuntimeOverride('#home_page')` and compiles them to binary `.evc` bytecode using `dart_eval`.
3. **Runtime Hot-Swap:** On startup, the host app fetches `patch_v1.evc`, loads it into the embedded Dart bytecode VM via `flutter_eval` bindings, and renders the updated UI dynamically.

## Quick Start (Local Testing)

### 1. Compile the Patch (`.evc`)
```bash
dart pub global activate dart_eval
cd ota_patch
dart_eval compile -o patch_v1.evc
```

### 2. Serve the Patch Locally
```bash
cd ota_patch
npx serve -p 8000
# or: python -m http.server 8000
```

### 3. Forward Port for Real Android Device (via USB)
```bash
adb reverse tcp:8000 tcp:8000
```

### 4. Run the Host App
```bash
cd ota_demo_app
flutter run
```

Now edit `ota_patch/lib/main.dart`, re-run `dart_eval compile -o patch_v1.evc`, and simply close & reopen the app on your device — no rebuild needed!
