# Open source components of Utsushima

Source code of the LGPL libraries that were modified for the iOS / iPadOS app **Utsushima** (SevenWells).
The source code of the app itself is not included.

iOS / iPadOS アプリ「Utsushima」で、変更を加えて使っている LGPL のライブラリのソースコードです。
アプリ本体のソースコードは含みません。

**Download: [Releases](https://github.com/SW-strike/utsushima-open-source/releases)** (the files below are attached to the release)

| File | Contents | License |
|---|---|---|
| `MobileVLCKit-3.7.5-utsushima.1-source.tar.gz` | Complete source of the modified MobileVLCKit 3.7.5, including VLC, FFmpeg and the other libraries built into it | LGPL 2.1 or later; see below |
| `AMSMB2-4.0.3-Utsushima.zip` | Complete source of the modified AMSMB2 4.0.3 and libsmb2 | LGPL 2.1 |
| `SHA256SUMS.txt` | Checksums of the files above | |

## MobileVLCKit

Based on:

- VLCKit 3.7.5: <https://code.videolan.org/videolan/VLCKit>, commit `a213fd113c5c014556b40765966e77d439f0ddf9`
- VLC 3.0.x: <https://code.videolan.org/videolan/vlc>, commit `6de05adc`, plus the patches in VLCKit's `libvlc/patches`

Changed on 2026-12-19 and 2026-12-20. Code that is not licensed under the LGPL was left out:

- ZVBI is disabled. The telx module is used for teletext subtitles.
- Seven plugins are left out: stream_out_rtp, vod_rtsp, rotate, mono, dolby_surround_decoder, dummy (control) and syslog.
- The yadif and yadif2x deinterlacing modes are removed.
- FFmpeg's aarch64 AC-3 encoder DSP files are not built. The C code is used instead.
- Three changes to the build script: a device-only option, contribs built one by one, and the simulator framework for arm64-only builds.

Inside the archive:

- `VLCKit/`: the source tree with all changes applied, including VLC in `VLCKit/libvlc/vlc`
- `VLCKit/libvlc/vlc/contrib/tarballs/`: the original source packages of the bundled libraries. VLC's patches for them are in `contrib/src/`
- `VLCKit/libvlc/vlc/extras/tools/`: the original packages of the build tools
- `changes/`: the changes as separate patch files
- `build.sh`: the build procedure

The bundled libraries keep their own licenses. They are in the source packages, and the app shows them under
Settings > Licenses (設定 > ライセンス).

The source tree of VLC and some source packages also contain files under the GPL. They are included only because the
upstream sources are kept complete. The files listed above are not compiled into the framework.

### Build

On an Apple silicon Mac with Xcode 26.4 and about 15 GB of free space, extract the archive to a path without spaces
and outside any other git repository, then run:

```bash
XCODE=/Applications/Xcode.app/Contents/Developer ./build.sh
```

Nothing is downloaded. The result is `VLCKit/build/MobileVLCKit.xcframework`. In the app, MobileVLCKit is a separate
dynamic framework (`Frameworks/MobileVLCKit.framework`).

## AMSMB2 and libsmb2

Based on AMSMB2 4.0.3 (<https://github.com/amosavian/AMSMB2>) and libsmb2
(<https://github.com/sahlberg/libsmb2>, commit `aff9fa6ba9f41cfd3c15d184554601ec3f6d8d03`).
The changes are listed in `CHANGES-UTSUSHIMA.txt` in the ZIP file. It builds as a Swift package.

## Contact

sevenwells.jp@gmail.com

This project is not affiliated with or endorsed by VideoLAN.
