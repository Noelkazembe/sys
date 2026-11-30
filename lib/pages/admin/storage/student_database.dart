  VERCEL_TOKEN: ***
  FLUTTER_ROOT: /opt/hostedtoolcache/flutter/stable-3.50.1-x64/flutter
  PUB_CACHE: /home/runner/.pub-cache
Compiling lib/main.dart for the Web...                          
lib/db_init_web.dart:5:3:
Error: Setter not found: 'databaseFactory'.
  databaseFactory = databaseFactoryFfiWebNoWebWorker;
  ^^^^^^^^^^^^^^^
Error: Compilation failed.
Wasm dry run findings:
Found incompatibilities with WebAssembly.

file:///home/runner/.pub-cache/hosted/pub.dev/image-4.3.0/lib/src/exif/ifd_directory.dart 174:26 - avoid_double_and_int_checks lint violation: Explicit check for double or int. (13)
file:///home/runner/.pub-cache/hosted/pub.dev/image-4.3.0/lib/src/exif/ifd_directory.dart 183:26 - avoid_double_and_int_checks lint violation: Explicit check for double or int. (13)

Consider addressing these issues to enable wasm builds. See docs for more info: https://docs.flutter.dev/platform-integration/web/wasm

Use --no-wasm-dry-run to disable these warnings.
Target dart2js failed: Error: Failed to compile application for the Web.
Compiling lib/main.dart for the Web...                             48.8s
Error: Failed to compile application for the Web.
Process completed with exit code 1.