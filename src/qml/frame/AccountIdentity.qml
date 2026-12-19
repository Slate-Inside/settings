// SPDX-License-Identifier: GPL-3.0-or-later
// Who to show at the top of Settings: the Slate account when this PC is
// signed in to one (its name, email and picture, like a Microsoft account
// on Windows), else the account of this PC. The Slate account module ships
// on its own, so it is read through a Loader and its absence is fine.
pragma Singleton
import QtQuick
import org.slate.settings

Item {
    id: identity

    readonly property var slate: loader.status === Loader.Ready && loader.item ? loader.item.account : null
    readonly property bool signedIn: slate !== null && slate.signedIn
    readonly property bool usesAccountPicture: signedIn && slate.picture.toString() !== ""
        && (slate.profileMode === "both" || slate.profileMode === "picture")
    readonly property string name: signedIn && slate.displayName !== "" ? slate.displayName : CurrentUser.displayName
    readonly property string email: signedIn ? slate.email : ""
    readonly property url picture: usesAccountPicture ? slate.picture : CurrentUser.picture
    readonly property url manageUrl: signedIn ? slate.manageUrl : ""

    Loader {
        id: loader
        active: Router.isAvailable("accounts/slate-account")
        source: Qt.resolvedUrl("../pages/accounts/SlateAccountHandle.qml")
    }
}
