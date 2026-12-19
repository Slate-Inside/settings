// SPDX-License-Identifier: GPL-3.0-or-later
// Accounts › Slate account. Signed out: what the account does and the
// buttons to sign in or create one (both open the browser; no password
// is ever typed here). Signed in: who you are, what the account changes
// on this PC, links to Slate backup and Your devices, and signing out.
// Only shown when SlateAccount.available (the hidden preview switch).
import QtQuick
import QtQuick.Layouts
import QtQuick.Dialogs
import org.slate.settings
import org.slate.account

PageScaffold {
    id: page

    property string failure: ""
    property bool syncedOnOpen: false

    crumbs: [{ text: i18nc("@title settings category", "Accounts"), target: "accounts" },
             { text: i18nc("@title settings page", "Slate account") }]

    Component.onCompleted: SlateAccount.refresh()

    Connections {
        target: SlateAccount
        function onStateChanged() {
            // Opening the page is a good moment to pick up other PCs' changes.
            if (SlateAccount.signedIn && !page.syncedOnOpen) {
                page.syncedOnOpen = true
                SlateAccount.syncNow()
            }
        }
        function onActionFailed(action, code) {
            if (action !== "SyncNow" && code !== "choose")
                page.failure = code
        }
    }

    AccountErrorBar {
        Layout.fillWidth: true
        Layout.bottomMargin: Theme.s3
        code: page.failure !== "" ? page.failure : SlateAccount.error
        onClosed: page.failure = ""
    }

    SlateAccountConnect {
        Layout.fillWidth: true
        Layout.bottomMargin: Theme.s3
    }

    // Signed out

    Card {
        Layout.fillWidth: true
        visible: SlateAccount.loaded && !SlateAccount.signedIn && SlateAccount.stage === ""
        searchId: "sign-in"
        iconName: "slate-eye"
        iconFallback: "org.slate.settings"
        title: i18nc("@label", "Sign in with a Slate account")
        description: i18nc("@info", "Your settings and apps on all your PCs. Slate works the same without one.")

        Row {
            spacing: Theme.s3
            Button {
                text: i18nc("@action:button", "Create account")
                onClicked: SlateAccount.signIn(true)
            }
            Button {
                accent: true
                text: i18nc("@action:button", "Sign in")
                onClicked: SlateAccount.signIn(false)
            }
        }
    }

    SectionHeader {
        visible: SlateAccount.loaded && !SlateAccount.signedIn
        text: i18nc("@title", "With a Slate account")
    }
    Card {
        Layout.fillWidth: true
        visible: SlateAccount.loaded && !SlateAccount.signedIn
        iconName: "preferences-desktop-theme-global"
        title: i18nc("@label", "Your settings follow you")
        description: i18nc("@info", "Theme, wallpaper, taskbar, language, accessibility and the rest of Settings, on every PC you sign in to.")
    }
    Card {
        Layout.fillWidth: true
        visible: SlateAccount.loaded && !SlateAccount.signedIn
        iconName: "org.slate.store"
        iconFallback: "system-software-install"
        title: i18nc("@label", "Your apps in the Store")
        description: i18nc("@info", "See what's installed on your other PCs and get it here in one click.")
    }
    Card {
        Layout.fillWidth: true
        visible: SlateAccount.loaded && !SlateAccount.signedIn
        iconName: "computer"
        title: i18nc("@label", "Your devices")
        description: i18nc("@info", "See your PCs in one list and sign out one you no longer have.")
    }

    // Signed in

    RowLayout {
        Layout.fillWidth: true
        Layout.bottomMargin: Theme.s5
        visible: SlateAccount.signedIn
        spacing: Theme.s6

        PersonPicture {
            size: 72
            source: SlateAccount.picture
            name: SlateAccount.displayName
        }
        ColumnLayout {
            Layout.fillWidth: true
            spacing: Theme.s1
            Text {
                Layout.fillWidth: true
                text: SlateAccount.displayName
                font: Theme.subtitle
                color: Theme.text
                elide: Text.ElideRight
            }
            Text {
                Layout.fillWidth: true
                text: SlateAccount.email
                font: Theme.body
                color: Theme.textSecondary
                elide: Text.ElideRight
            }
            HyperlinkButton {
                font: Theme.captionStrong
                text: i18nc("@action:button opens account.slateos.invalid", "Manage your account")
                onClicked: Qt.openUrlExternally(SlateAccount.manageUrl)
            }
        }
    }

    SectionHeader {
        visible: SlateAccount.signedIn
        first: true
        text: i18nc("@title", "Your info")
    }
    ComboCard {
        id: modeCard
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "picture-and-name"
        iconName: "org.slate.settings-your-info"
        iconFallback: "user-identity"
        title: i18nc("@label", "Use my account's picture and name on this PC")
        description: i18nc("@info", "Shown on the lock screen and in Start. Your sign-in name doesn't change.")
        textRole: "text"
        valueRole: "value"
        model: [
            { value: "both", text: i18nc("@item", "Picture and name") },
            { value: "picture", text: i18nc("@item", "Picture only") },
            { value: "name", text: i18nc("@item", "Name only") },
            { value: "none", text: i18nc("@item", "Neither") }
        ]
        currentIndex: Math.max(0, indexOfValue(SlateAccount.profileMode))
        onActivated: (index) => SlateAccount.setProfileMode(model[index].value)
    }
    ButtonCard {
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "account-name"
        iconName: "edit-rename"
        title: i18nc("@label", "Name")
        description: SlateAccount.displayName
        buttonText: i18nc("@action:button", "Change")
        onButtonClicked: {
            nameField.text = SlateAccount.displayName
            nameDialog.open()
        }
    }
    ButtonCard {
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "account-picture"
        iconName: "camera-photo"
        title: i18nc("@label", "Picture")
        description: i18nc("@info", "Your other devices get it too")
        buttonText: i18nc("@action:button", "Choose a picture")
        onButtonClicked: pictureDialog.open()
    }

    SectionHeader {
        visible: SlateAccount.signedIn
        text: i18nc("@title", "Settings and devices")
    }
    NavCard {
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "slate-backup"
        iconName: "org.slate.settings-backup"
        iconFallback: "folder-sync"
        title: i18nc("@title settings page", "Slate backup")
        description: i18nc("@info", "Choose what syncs and remember your apps")
        target: "accounts/slate-backup"
    }
    NavCard {
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "your-devices"
        iconName: "computer"
        title: i18nc("@title settings page", "Your devices")
        description: i18nc("@info", "The PCs signed in to your account")
        target: "accounts/your-devices"
    }

    SectionHeader {
        visible: SlateAccount.signedIn
        text: i18nc("@title", "Sign-in")
    }
    ButtonCard {
        Layout.fillWidth: true
        visible: SlateAccount.signedIn
        searchId: "sign-out"
        iconName: "system-log-out"
        title: i18nc("@label", "Sign out on this PC")
        description: i18nc("@info", "Your settings stay on this PC and stop syncing.")
        buttonText: i18nc("@action:button", "Sign out")
        onButtonClicked: signOutDialog.open()
    }

    ContentDialog {
        id: nameDialog
        title: i18nc("@title:window", "Change your name")
        primaryText: i18nc("@action:button", "Save")
        primaryEnabled: nameField.text.trim().length > 0 && nameField.text.trim().length <= 64
        onAccepted: SlateAccount.setDisplayName(nameField.text)

        TextField {
            id: nameField
            Layout.fillWidth: true
            maximumLength: 64
            Accessible.name: i18nc("@label", "Name")
        }
    }

    ContentDialog {
        id: signOutDialog
        title: i18nc("@title:window", "Sign out of your Slate account?")
        text: i18nc("@info", "Your settings stay on this PC and stop syncing. You can keep the picture and name your account gave this PC, or put back the ones it had before.")
        primaryText: i18nc("@action:button", "Sign out")
        secondaryText: i18nc("@action:button", "Put them back and sign out")
        onAccepted: SlateAccount.signOut(false)
        onSecondaryClicked: SlateAccount.signOut(true)
    }

    FileDialog {
        id: pictureDialog
        title: i18nc("@title:window", "Choose a picture")
        fileMode: FileDialog.OpenFile
        nameFilters: [i18nc("@item file type", "Pictures (*.jpg *.jpeg *.png *.webp)")]
        onAccepted: SlateAccount.uploadPicture(selectedFile)
    }
}
