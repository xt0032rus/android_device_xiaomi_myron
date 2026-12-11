# Upstream sources for December 2026 adaptations

- Author: NullCode1337 <contact.nullcode@proton.me>
  - Commit: https://github.com/K90PM-Development/android_device_xiaomi_myron/commit/47f706c201a9552ff2e0d31dbb64a15789cd5652
  - Subject: myron: props: Set ro.product.marketname per SKU
- Author: NullCode1337 <contact.nullcode@proton.me>
  - Commit: https://github.com/K90PM-Development/android_device_xiaomi_myron/commit/463ce2b51cb9619e6957890ec1b5040b4964fe11
  - Subject: myron: props: Set radio build_region per SKU
- Author: NullCode1337 <contact.nullcode@proton.me>
  - Commit: https://github.com/K90PM-Development/android_device_xiaomi_myron/commit/e5f1bdaf498ae6e62a23e332a7aa99a1a7de6c76
  - Subject: myron: Add 4k120 support by patching sensormodule
- Author: NullCode1337 <contact.nullcode@proton.me>
  - Commit: https://github.com/K90PM-Development/android_device_xiaomi_myron/commit/36751c71f70c9160ec99eec5f4d5ae2b0a3327a7
  - Subject: myron: Fix slo-mo compatibility with 4k120

Adaptations: preserve local product configuration; gate existing eSIM interfaces;
use the current camera classes2 layout and callback registers.
4K120 includes the subsequent slow-motion compatibility fix.
Device validation of camera modes is still required.
