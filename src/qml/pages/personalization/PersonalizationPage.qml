// SPDX-License-Identifier: GPL-3.0-or-later
// Personalization: the desktop as it is now, drawn small, next to
// "Select a theme to apply" (Slate Night, Slate Day); the desktop style
// (Windows 11 or Windows 10 layout); then a card per page.
import QtQuick
import QtQuick.Layouts
import org.slate.settings

PageScaffold {
    id: page

    title: i18nc("@title settings category", "Personalization")
    showBack: false

    AppearanceSettings { id: looks }
    BackgroundSettings { id: background }

    // the Slate wallpaper, what the themes are drawn over
    readonly property url slateWallpaper: background.wallpapers.length > 0 ? background.wallpapers[0].preview : ""

    banner: Component {
        RowLayout {
            spacing: Theme.s7
            PersonalizationPreview {
                Layout.alignment: Qt.AlignTop
                windows10: shellLook.windows10
                image: background.mode === "picture" ? (background.previewImage.toString() !== "" ? background.previewImage : page.slateWallpaper) : ""
                color: background.mode === "color" ? background.color : Theme.backdropSolid
            }
            ColumnLayout {
                Layout.fillWidth: true
                Layout.alignment: Qt.AlignTop
                spacing: Theme.s3
                Text {
                    text: i18nc("@title:group", "Select a theme to apply")
                    font: Theme.bodyStrong
                    color: Theme.text
                }
                ThemesChoice {
                    Layout.fillWidth: true
                    appearance: looks
                    wallpaper: page.slateWallpaper
                }
            }
        }
    }

    ShellLook { id: shellLook }

    ComboCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-taskbar"
        iconFallback: "preferences-desktop"
        title: i18nc("@label:listbox", "Desktop style")
        description: i18nc("@info", "The taskbar, Start and window corners, laid out like Windows 11 or Windows 10")
        searchId: "desktop-style"
        textRole: "text"
        valueRole: "value"
        model: [{ text: i18nc("@item:inlistbox desktop style", "Windows 11 style"), value: "windows11" },
                { text: i18nc("@item:inlistbox desktop style", "Windows 10 style"), value: "windows10" }]
        currentIndex: Math.max(0, indexOfValue(shellLook.look))
        onActivated: (index) => {
            shellLook.look = model[index].value
            currentIndex = Qt.binding(() => Math.max(0, indexOfValue(shellLook.look)))
        }
    }

    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-personalization"
        iconFallback: "preferences-desktop"
        title: i18nc("@title settings page", "Desktop environment")
        description: i18nc("@info", "KDE Plasma or Hyprland, the desktop you sign in to")
        target: "personalization/desktop"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-background"
        iconFallback: "preferences-desktop-wallpaper"
        title: i18nc("@title settings page", "Background")
        description: i18nc("@info", "Background picture, color, slideshow")
        target: "personalization/background"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-colors"
        iconFallback: "preferences-desktop-color"
        title: i18nc("@title settings page", "Colors")
        description: i18nc("@info", "Accent color, transparency effects, dark or light")
        target: "personalization/colors"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-themes"
        iconFallback: "preferences-desktop-theme-global"
        title: i18nc("@title settings page", "Themes")
        description: i18nc("@info", "Slate Night, Slate Day and other themes")
        target: "personalization/themes"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-lock-screen"
        iconFallback: "system-lock-screen"
        title: i18nc("@title settings page", "Lock screen")
        description: i18nc("@info", "Lock and sign-in screen pictures, screen timeout")
        target: "personalization/lock-screen"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-text-input"
        iconFallback: "input-keyboard-virtual"
        title: i18nc("@title settings page", "Text input")
        description: i18nc("@info", "On-screen keyboard")
        target: "personalization/text-input"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-start"
        iconFallback: "start-here"
        title: i18nc("@title settings page", "Start")
        description: i18nc("@info", "Recent apps and items, folders")
        target: "personalization/start"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-taskbar"
        iconFallback: "configure"
        title: i18nc("@title settings page", "Taskbar")
        description: i18nc("@info", "Taskbar behaviors, system pins")
        target: "personalization/taskbar"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-fonts"
        iconFallback: "preferences-desktop-font"
        title: i18nc("@title settings page", "Fonts")
        description: i18nc("@info", "Install, manage")
        target: "personalization/fonts"
    }
    NavCard {
        Layout.fillWidth: true
        iconName: "org.slate.settings-sounds"
        iconFallback: "preferences-desktop-notification"
        title: i18nc("@title settings page", "Sounds")
        description: i18nc("@info", "Sounds the system plays")
        target: "personalization/sounds"
    }
}
