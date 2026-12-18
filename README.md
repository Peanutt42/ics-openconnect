OpenConnect for Android (FORK!)
=======================

> [!NOTE]
> This is a fork of [ics-openconnect](https://gitlab.com/openconnect/ics-openconnect). I do not want to claim any ownership of pre-existing code that is not by myself.
>
> Here is the official (and more trustworthy) [F-Droid App link](https://f-droid.org/packages/net.openconnect_vpn.android) of the offical ic.
>
> This fork only adds a `flake.nix` as well as small patches in order to be able to build this project on NixOS,
> as well as Quality-of-Live features (coming soon™︎).
>
> There are also instructions on how to configure the app for the Uni-Ulm VPN `vpn.uni-ulm.de` that you can look at in [UNI_ULM_MANUAL.md](UNI_ULM_MANUAL.md).

> [!WARNING]
> There are multiple unofficial Apps in the Play Store and on Github that not all disclose that they are a fork
> and or that they are not the authors of the ics-openconnect of the OpenConnect VPN project.
>
> Some seem to have used LLMs to rewrite the UI and added Ads into the Interface without any other fixes or improvements.
> This violates the GPLv2 LICENSE of the original ics-openconnect project, which i completly despise.
> Please do not install any of the un-official ics-openconnect forks / clones without proper attribution,
> especially ones trying to earn a profit from work that is not theirs, that was written and maintained by people in the interest of the greater good.

[<img src="https://f-droid.org/badge/get-it-on.png"
    alt="Get it on F-Droid"
    height="80">](https://f-droid.org/packages/net.openconnect_vpn.android)

### NOTE

**There are no official openconnect packages in the Google Play Store.**
Get involved (see #1) to release the Android client.

---

Multi-protocol version, based on [openconnect](http://www.infradead.org/openconnect). [XDA thread](https://xdaforums.com/t/app-6-0-v1-12-openconnect-ssl-vpn-client-for-cisco-anyconnect.2616121/)

This is a VPN client for Android, based on the Linux build of
[OpenConnect](http://www.infradead.org/openconnect/).

Much of the Java code was derived from [OpenVPN for Android](https://play.google.com/store/apps/details?id=de.blinkt.openvpn&hl=en) by Arne Schwabe.

OpenConnect for Android is released under the GPLv2 license.  For more
information see the [COPYING](COPYING) and [doc/LICENSE.txt](misc/doc/LICENSE.txt)
files.

Changelog: see [doc/CHANGES.txt](misc/doc/CHANGES.txt)

## Downloads and support

You can download the latest release from the GitLab [releases](https://gitlab.com/openconnect/ics-openconnect/-/releases) page directly, or from [F-Droid](https://f-droid.org/packages/net.openconnect_vpn.android)

## Screenshots

|<img src="metadata/en-US/images/phoneScreenshots/screenshot-0.png" alt="screenshot-0" height="400" width="180">|<img src="metadata/en-US/images/phoneScreenshots/screenshot-1.png" alt="screenshot-1" height="400" width="180">|<img src="metadata/en-US/images/phoneScreenshots/screenshot-2.png" alt="screenshot-2" height="400" width="180">|<img src="metadata/en-US/images/phoneScreenshots/screenshot-3.png" alt="screenshot-3" height="400" width="180">|<img src="metadata/en-US/images/phoneScreenshots/screenshot-4.png" alt="screenshot-4" height="400" width="180">|
|---|---|---|---|---|

## Building from source

### Prerequisites

On the host side you'll need to install:

* Android SDK in your $PATH (both platform-tools/ and tools/ directories)
* $ANDROID\_HOME pointed at the Android SDK directory
* JDK 17 and a recent version of Apache ant in your $PATH
* Use the Android SDK Manager to install `"platform-tools" "build-tools;34.0.0" "platforms;android-35"`
* NDK r27c, nominally unzipped under /opt/android-sdk-linux\_x86/
* Host-side gcc, make, etc. (Red Hat "Development Tools" group or Debian build-essential)
* git, autoconf, automake, and libtool

If you encounter any issues, take a look at [`misc/Dockerfile`](https://gitlab.com/openconnect/ics-openconnect/-/blob/master/misc/Dockerfile).

### Compiling the external dependencies

Building OpenConnect from source requires compiling several .jar files and
native binaries from external packages.  These commands will build the binary
components and copy them into the appropriate library and asset directories:

```sh
git clone --recursive https://gitlab.com/openconnect/ics-openconnect
cd ics-openconnect
make -C external
```

This procedure only runs on a Linux PC.  If you are unable to build from
source, you can try fetching the cached artifacts from a recent [CI build](https://gitlab.com/openconnect/ics-openconnect/-/pipelines).


### Compiling the app

After the binary components are built, this compiles the Java sources into
an APK file:

```sh
cd ics-openconnect
./gradlew assembleDebug
```

To install the APK on a device:

    adb install -r app/build/outputs/apk/debug/app-debug.apk

Logs of successful (and not-so-successful) builds can be found on this project's
[CI page](https://gitlab.com/openconnect/ics-openconnect/-/pipelines).
