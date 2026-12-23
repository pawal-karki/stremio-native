# <img src="app/ui/assets/images/app_logo.png" width="40" align="center" alt="" /> Stremio Native, by Pawal

A native desktop app for browsing and watching your Stremio library. It is written in Rust, draws its interface with [Slint](https://slint.dev/) instead of a web view, and plays video through mpv.

This is my version of the project: it adds macOS support, a green holiday theme and a set of interface fixes.

![Stremio Native interface](app/assets/preview.png)

## About me

**Pawal Karki Dholi** ([@pawal-karki](https://github.com/pawal-karki))

> Every day feels like a journey to win something now days!

- Company: Vetted.work
- Location: Itahari
- Website: [pawal.com.np](https://pawal.com.np)

## What I changed (December 2026)

- Builds and runs on macOS, including Keychain storage and an app bundle script
- A wrong password now shows a readable error on the login page
- Catalog rows no longer stay blank after a profile sync
- Animated startup splash instead of a login page flash
- Green holiday theme, including the login page
- Settings shows one sidebar section at a time, with separate Subtitles and Audio pages
- Centred player and back button icons, and a clearer stream source list
- Delete in Downloads removes the item and its file
- Long downloads no longer time out, pause and cancel work on stuck items, and Reveal opens Finder
- Board categories can be hidden and restored
- Stream sources show their file size
- Fixed a crash when scrolling past the end of a list with a touchpad
- Hardware video decoding and ⌘M on macOS
- Holiday and promo pop-ups are turned off

## Build on macOS

You need the [Rust toolchain](https://rustup.rs/) and these Homebrew packages: `mpv`, `libtorrent-rasterbar`, `boost`, `libarchive` and `pkg-config`.

```bash
export CXXFLAGS="-I/opt/homebrew/include"
export PKG_CONFIG_PATH="/opt/homebrew/opt/libarchive/lib/pkgconfig:/opt/homebrew/lib/pkgconfig"
cargo run --release --package stremio-native
```

## Credits and license

Based on [stremio-native/stremio-native](https://github.com/stremio-native/stremio-native) by its original authors. My changes are listed above. Licensed under [GPL-3.0](LICENSE); third-party notices are in [`licenses/`](licenses).

This project is independent. It is not affiliated with or endorsed by the makers of Stremio.
