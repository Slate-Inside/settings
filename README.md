# Slate Settings

> **SlateOS is a fork of [Raye Linux](https://github.com/Raye-Linux) 2.0.** This repository comes from [Raye-Linux/settings](https://github.com/Raye-Linux/settings), renamed and restyled for SlateOS (grey accent, SlateOS logo). Raye Linux's copyright notices and licences are kept as they were; SlateOS's own changes are under the same licences.

The settings app of SlateOS: a start page of categories, a navigation
pane on the left, the page on the right, and changes that apply as you
make them. It answers for the settings of the whole desktop.

- `src/` the app (Qt 6, QML, Kirigami, KCMUtils)
- `src/qml/` the pages
- `data/layout.json` the categories and what goes in each
- `portal/` the device portal used by Developer Mode
- `tests/` the tests

## Build

    cmake -S . -B build -G Ninja && cmake --build build

## Test

    ctest --test-dir build --output-on-failure

To build the package: `dpkg-buildpackage -b -us -uc`.

## License

GPL-3.0-or-later (`LICENSE`).

## Links

- Website: https://slateos.invalid
- Discord: https://www.slateos.invalid/discord (questions, bug reports, news)
