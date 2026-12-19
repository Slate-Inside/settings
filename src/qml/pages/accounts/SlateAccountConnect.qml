// SPDX-License-Identifier: GPL-3.0-or-later
// A sign-in from start to end: the browser step, the first sync, the
// question when the account already has other settings, and the line
// that says it worked. Shown on Your info and on the Slate account page.
import QtQuick
import QtQuick.Layouts
import QtQuick.Templates as T
import org.slate.settings
import org.slate.account

ColumnLayout {
    id: flow

    spacing: Theme.s1
    visible: SlateAccount.stage !== "" || SlateAccount.choosePending || SlateAccount.justConnected

    Connections {
        target: SlateAccount
        function onStateChanged() {
            if (SlateAccount.choosePending && !chooseDialog.asked) {
                chooseDialog.asked = true
                chooseDialog.open()
            }
        }
    }

    Card {
        Layout.fillWidth: true
        visible: SlateAccount.stage === "browser"
        iconName: "internet-web-browser"
        title: i18nc("@label", "Finish in your browser")
        description: i18nc("@info", "Sign in or create your account on the page that just opened. New account? Open the link in the email we send, then sign in on that same page.")
        Button {
            text: i18nc("@action:button", "Cancel")
            onClicked: SlateAccount.cancelSignIn()
        }
    }

    Card {
        Layout.fillWidth: true
        visible: SlateAccount.stage === "syncing"
        iconName: "folder-sync"
        title: i18nc("@label", "Syncing your settings")
        description: i18nc("@info", "Your settings and picture are going to your Slate account. This takes a few seconds.")
    }
    ProgressBar {
        Layout.fillWidth: true
        visible: SlateAccount.stage === "syncing"
        indeterminate: true
    }

    Card {
        Layout.fillWidth: true
        visible: SlateAccount.choosePending && SlateAccount.stage === ""
        iconName: "dialog-question"
        title: i18nc("@label", "Which settings do you want to keep?")
        description: i18ncp("@info", "Your Slate account already has settings, and %1 is different on this PC.",
                            "Your Slate account already has settings, and %1 are different on this PC.",
                            SlateAccount.chooseDiffer)
        Row {
            spacing: Theme.s3
            Button {
                text: i18nc("@action:button", "Keep this PC's")
                onClicked: SlateAccount.keepSettings("pc")
            }
            Button {
                accent: true
                text: i18nc("@action:button", "Use the account's")
                onClicked: SlateAccount.keepSettings("account")
            }
        }
    }

    InfoBar {
        Layout.fillWidth: true
        open: SlateAccount.justConnected
        severity: "success"
        title: i18nc("@info", "Your Slate account is connected")
        message: i18nc("@info", "Your settings and picture now stay the same on every PC you sign in to.")
        onClosed: SlateAccount.dismissConnected()
    }

    ContentDialog {
        id: chooseDialog
        property bool asked: false
        parent: T.Overlay.overlay
        anchors.centerIn: parent
        title: i18nc("@title:window", "Which settings do you want to keep?")
        text: i18ncp("@info", "Your Slate account already has settings from another PC, and %1 of them is different here. Keep this PC's and they go to your account, or use your account's and this PC changes to match. Your picture goes with the choice.",
                     "Your Slate account already has settings from another PC, and %1 of them are different here. Keep this PC's and they go to your account, or use your account's and this PC changes to match. Your picture goes with the choice.",
                     SlateAccount.chooseDiffer)
        primaryText: i18nc("@action:button", "Use my account's")
        secondaryText: i18nc("@action:button", "Keep this PC's")
        closeText: i18nc("@action:button", "Decide later")
        onAccepted: SlateAccount.keepSettings("account")
        onSecondaryClicked: SlateAccount.keepSettings("pc")
    }
}
