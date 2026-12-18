# CCAster — iOS 12 port work

This repository is a porting workspace for **iPhone 6 / iOS 12.5.7 / arm64 / rootful**.

## Build on GitHub

1. Create a new GitHub repository.
2. Upload the contents of this folder to the repository root (the `.github` folder must also be uploaded).
3. Open **Actions** → **Build iOS 12 DEB** → **Run workflow**.
4. When the workflow finishes, download the `CCAster-iOS12-DEB` artifact.

The workflow installs Theos and an iOS SDK, then runs `make package`.

## Build locally (macOS)

Install Theos, an iOS SDK, `dpkg`, and `ldid`, then run:

```sh
make clean
make package FINALPACKAGE=1
```

The resulting package is placed in `packages/`.

## Compatibility warning

This is **not yet a completed or device-tested iOS 12 port**. The original tweak
logic still targets iOS 16 Control Center private classes and contains post-iOS-12
UIKit APIs. A successful compile or DEB packaging step does not guarantee runtime
compatibility. See [PORT_STATUS.md](PORT_STATUS.md) before installing anything.

Target package: `com.futur3sn0w.ccaster`
Target firmware: iOS 12.x
Target architecture: `iphoneos-arm64`
