# Homebrew tap for vidp

Homebrew tap for [vidp](https://github.com/vidplabs/vidp), a minimal
libmpv-based macOS video player.

## Install

```sh
brew tap vidplabs/vidp
brew install --cask vidp
```

Installed from the old `mdopeace` tap? Run `brew untap mdopeace/vidp` first, or
Homebrew reports the cask in multiple taps.

This installs `vidp.app` into `/Applications`. The `--cask` flag is optional —
plain `brew install vidp` finds it too.

There is no manual copy step: a cask writes to `/Applications` directly, which a
formula cannot (formula installs run in a sandbox under `opt/`). No compiler and
no `brew install mpv` are needed either — the app bundles its own libmpv and
FFmpeg, so it runs standalone.

## Requirements

The Vidp cask requires **Apple Silicon**. Intel users can build from source on
macOS 15 or later.

The minimum macOS version depends on which build the tap offers:

| Vidp cask version | Minimum macOS |
| --- | --- |
| 0.19.1 | macOS 26 (Tahoe) |
| 0.20.0 | macOS 15 (Sequoia), once this version is available in the tap |

Run `brew update` and then `brew info --cask vidp` to check the version your
tap offers. On macOS 15, wait until it offers the compatible cask before
installing or upgrading. The app bundles libmpv and FFmpeg.

## Updating

Use **Vidp → Check for Updates…** for either a Homebrew or direct-download
installation. Vidp v0.18.3 uses the built-in updater it shipped with. Newer
builds that include Sparkle use the same menu command. Sparkle checks the
signature on the update before installing it. Follow the prompts to install
and relaunch.

If you prefer Homebrew, refresh the tap and check its version before explicitly
upgrading or reinstalling, especially after an in-app update:

```sh
brew update
brew info --cask vidp
```

For an upgrade, proceed only if the tap offers a newer version than **Vidp →
About Vidp** shows. For a reinstall, use the same or a newer version to avoid
replacing Vidp with an older build.

Once the tap marks Vidp as self-updating, [Homebrew can compare the installed
app's version](https://docs.brew.sh/FAQ#how-does-brew-upgrade-handle-apps-that-update-themselves) without
reinstalling a current copy. If Homebrew skips the cask, use **Check for
Updates…** or explicitly name it with `brew upgrade --cask vidp` after checking
the tap version.

macOS asks for permission the first time you open a video from **Desktop**,
**Documents** or **Downloads**. Choose **Allow**, or playback will silently sit
there doing nothing until you do.

## Migrating from the formula

Releases before 0.13.0 shipped a formula, which installed the app under `opt/`
and asked you to copy it into `/Applications` by hand. The tap now ships a cask.

On Homebrew 5.0.6+ `brew update` migrates the formula to the cask for you. It
fails if a copy is already sitting in `/Applications` — exactly what the old
manual step left behind — and the old formula keg keeps `mpv` pinned as a
dependency, so `brew uninstall mpv` refuses until it's gone. Remove both first:

```sh
rm -rf /Applications/vidp.app
brew uninstall --formula vidp
brew install --cask vidp
```

## In a Brewfile

```ruby
tap "vidplabs/vidp"
cask "vidp"
```

## Maintaining

`version`/`url`/`sha256` in `Casks/vidp.rb` are updated automatically by the
release workflow in the [app repo](https://github.com/vidplabs/vidp): every
release runs `scripts/update-tap.sh`, which writes the cask, deletes `Formula/`
and rewrites `tap_migrations.json` before opening and merging a PR here. Keep
those three together, or `brew upgrade` fails with "No available formula".

## Contributing

`main` is branch-protected — open a pull request with any changes.

## Documentation

`brew help`, `man brew` or check [Homebrew's documentation](https://docs.brew.sh).

## License

This tap's cask and support files are licensed under the [BSD 2-Clause
License](LICENSE). Vidp itself has separate license notices in the app
repository and in each release.
