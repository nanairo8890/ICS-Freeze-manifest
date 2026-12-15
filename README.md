<div align="center">

<img src="icsfreeze-icon.png" alt="ICS Freeze by Nanairo8890" width="280">

# ICS Freeze: PixelExperience Reborn Edition by Nanairo8890

**POCO F5 Pro / Redmi K60** · `mondrian` · Snapdragon 8+ Gen 1 · **Android 17**

**Base developer:** [LF52406](https://github.com/LF52406)

</div>

---

> [!NOTE]
> This is the source manifest of the PixelExperience Reborn edition of **ICS Freeze**, made by
> **Nanairo8890** with LF52406's permission. ICS Freeze brings the look of Android 4.0 Ice Cream
> Sandwich and CyanogenMod 9 to Android 17.
>
> The base is **[PixelExperience Reborn](https://github.com/PixelExperience-Reborn)** by LF52406: the
> Android 17 bring-up, the mondrian device trees, the kernel and the fixes are that project's work.
> The official source is at
> [PixelExperience-Reborn/manifest](https://github.com/PixelExperience-Reborn/manifest).
>
> Report problems with this edition to Nanairo8890, not to LF52406.

> [!IMPORTANT]
> **Work in progress.** The source builds with the fixes below, but it has not been booted on a phone
> yet, and there are no downloads.

## Source

| File | What it is |
|:--|:--|
| `icsfreeze.xml` | Entry point of this edition. LF52406's mondrian source, with the fixes in `patches/` on top |
| `aosp17_pe_mondrian_build.xml` | LF52406's Android 17 manifest for mondrian |
| `patches/` | The fixes of this edition and the script that applies them |
| [`docs/README-PixelExperience-Reborn.md`](docs/README-PixelExperience-Reborn.md) | Original README of the base |

```bash
repo init -u https://github.com/nanairo8890/ICS-Freeze-manifest -b icsfreeze -m icsfreeze.xml --no-clone-bundle
repo sync -c -j4 --no-clone-bundle
bash .repo/manifests/patches/apply.sh
```

## Fixes

| Project | Fix |
|:--|:--|
| `vendor/aosp` | `apns-conf.xml` is defined only when the product packages it: products with their own list stopped the build |
| `vendor/aosp` | The patched WebView asks for the device variant of `webview`, which the build could not find |
| `device/xiaomi/mondrian` | LF52406's port of the HyperOS SELinux rules builds with Android 17 and passes its policy checks. The Qualcomm telephony apps get their own domain, as in HyperOS |

`apply.sh` downloads the HyperOS rules from
[LF52406's device tree](https://github.com/PixelExperience-Reborn/android_device_xiaomi_mondrian)
(commit `9308678`) and applies the changes on top of them. The base still boots permissive by default:
the rules have not been tested on a phone yet.

## Credits

- [LF52406](https://github.com/LF52406) and [PixelExperience Reborn](https://github.com/PixelExperience-Reborn): Android 17 base, device trees, kernel and HyperOS SELinux port for mondrian
- [PixelExperience](https://github.com/PixelExperience): the original project
- [LineageOS](https://github.com/LineageOS) and CyanogenMod
- [Android Open Source Project](https://source.android.com)
