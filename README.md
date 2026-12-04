# Z-Library GTK2 port — GitHub Actions build for Kindle Oasis 3

This repository includes a preliminary C/GTK2 port and a GitHub Actions workflow that cross-compiles an ARM hard-float (`armhf`) executable. It is a **build experiment, not yet a verified Kindle Oasis 3 binary**.

## Build on GitHub

1. Create a new GitHub repository.
2. Upload the complete contents of this folder (the `.github`, `source`, and `extension` folders plus this README). Do not upload only the ZIP as a single file.
3. Commit the files to `main`.
4. Open the repository's **Actions** tab.
5. Select **Build Kindle Oasis 3 GTK2 app**.
6. Click **Run workflow**.
7. When the run finishes, open it and download the artifact named `zlibrary-kindle-oasis3-armhf`.

The workflow uses Ubuntu 22.04 with Debian/Ubuntu ARM hard-float development packages. It produces `zlibrary-kindle-oasis3-armhf.zip` containing a KUAL extension directory.

## Install the artifact

Extract the ZIP. Copy its `extensions/zlibrary` folder to the Kindle's `extensions/` folder (commonly `/mnt/us/extensions/zlibrary`). Launch **Z-Library** from KUAL.

## Compatibility warning — important

The Oasis 3 is an ARM Linux device, but CPU architecture alone does not establish binary compatibility. The workflow's Ubuntu ARM libraries may require a newer glibc than the Kindle firmware provides. Also, stock Kindle firmware does not generally provide GTK2 as a supported application runtime. Therefore, a successful GitHub build does **not** prove that the executable will launch on the Kindle. It may fail with a missing `libgtk-x11-2.0.so.0`, another missing library, or a `GLIBC_x.y not found` error.

Before treating this as a device-ready release, collect these details on the Kindle (KUAL → kterm):

```sh
uname -m
ldd --version
cat /etc/prettyversion.txt
```

Also check whether GTK2 is present:

```sh
ls -l /usr/lib/libgtk-x11-2.0.so.0 /usr/lib/libgdk-x11-2.0.so.0 2>&1
```

The exact firmware version and system ABI are needed to choose a matching Kindle sysroot/toolchain and determine whether GTK2 plus its dependencies can be supplied safely. Do not overwrite Kindle system libraries.

## Current limitations

- Early port; not all KOReader plugin behavior has been reproduced.
- Login/search/download API behavior can change independently of this app.
- The app makes network requests synchronously, so the interface can pause during network activity.
- The current KUAL launcher assumes the Kindle's existing graphical session can host GTK2; this must be verified on-device.
- No claim is made that this workflow's output has been tested on a Kindle.
