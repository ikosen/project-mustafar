// Project Mustafar — SDDM theme (matches Fortress Vader Hyprlock layout 1:1)
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt5Compat.GraphicalEffects

Rectangle {
    id: root
    width: 1920
    height: 1080
    color: root.voidColor

    property string voidColor: config.VoidColor || "#0B0B0D"
    property string surfaceColor: config.SurfaceColor || "#111114"
    property real surfaceOpacity: config.SurfaceOpacity !== undefined ? parseFloat(config.SurfaceOpacity) : 0.87
    property string borderColor: config.BorderColor || "#2E2E38"
    property string textColor: config.TextColor || "#E6E2DC"
    property string secondaryColor: config.SecondaryColor || "#9A9590"
    property string mutedColor: config.MutedColor || "#5F5B57"
    property string accentColor: config.AccentColor || "#DC2626"
    property string emberColor: config.EmberColor || "#EA580C"

    property string fontFamily: config.FontFamily || "Inter"
    property string monoFont: config.MonoFont || "JetBrainsMono Nerd Font"
    property string accentFont: config.AccentFont || "Aurebesh"
    property int blurRadius: config.BlurRadius !== undefined ? parseInt(config.BlurRadius) : 48
    property string targetUser: hiddenUserHelper.currentText !== "" ? hiddenUserHelper.currentText : (userModel.lastUser || "sebastian")
    property bool loginError: false

    // Helper to reliably pick the default/last user from SDDM's userModel
    ComboBox {
        id: hiddenUserHelper
        visible: false
        model: userModel
        textRole: "name"
        currentIndex: userModel.lastIndex >= 0 ? userModel.lastIndex : 0
    }

    // Blurred & darkened Mustafar wallpaper
    Image {
        id: bgImage
        anchors.fill: parent
        source: config.Background || ""
        fillMode: Image.PreserveAspectCrop
        visible: false
    }

    FastBlur {
        anchors.fill: bgImage
        source: bgImage
        radius: 36
        transparentBorder: false
        visible: bgImage.status === Image.Ready
    }

    Rectangle {
        anchors.fill: parent
        color: root.voidColor
        opacity: 0.55
    }

    // Centered Fortress Vader stack (matches hyprlock.conf)
    Column {
        anchors.centerIn: parent
        spacing: 0

        Text {
            id: clockText
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.textColor
            font.family: root.fontFamily
            font.pixelSize: 96
            font.weight: Font.Bold
            text: Qt.formatTime(new Date(), "HH:mm")
        }

        Text {
            id: dateText
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.secondaryColor
            font.family: root.fontFamily
            font.pixelSize: 18
            text: Qt.formatDate(new Date(), "dddd, dd MMMM yyyy")
        }

        Item { width: 1; height: 28 }

        // Aurebesh Easter Egg
        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.accentColor
            font.family: root.accentFont
            font.pixelSize: 20
            text: "FORTRESS VADER"
        }

        Item { width: 1; height: 10 }

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.mutedColor
            font.family: root.monoFont
            font.pixelSize: 11
            text: "MUSTAFAR // SECTOR 04"
        }

        Item { width: 1; height: 42 }

        // Architectural 2px password input (press Enter to log in)
        TextField {
            id: passwordField
            cursorVisible: false
            cursorDelegate: Item {}
            anchors.horizontalCenter: parent.horizontalCenter
            width: 300
            height: 46
            horizontalAlignment: TextInput.AlignHCenter
            echoMode: TextInput.Password
            Text {
            anchors.centerIn: parent
            text: "AUTHENTICATE"
            color: root.mutedColor
            font.family: root.monoFont
            font.pixelSize: 12
            font.letterSpacing: 2
            visible: passwordField.text.length === 0
            }
            color: root.textColor
            font.family: root.monoFont
            font.pixelSize: 13
            font.letterSpacing: 2
            focus: true

            onTextChanged: root.loginError = false

            background: Rectangle {
                radius: 2
                color: Qt.rgba(
                    parseInt(root.surfaceColor.substr(1, 2), 16) / 255,
                    parseInt(root.surfaceColor.substr(3, 2), 16) / 255,
                    parseInt(root.surfaceColor.substr(5, 2), 16) / 255,
                    root.surfaceOpacity
                )
                border.width: 2
                border.color: root.loginError ? root.accentColor : root.borderColor
            }

            Keys.onReturnPressed: sddm.login(root.targetUser, passwordField.text, sessionSelector.currentIndex)
            Keys.onEnterPressed: sddm.login(root.targetUser, passwordField.text, sessionSelector.currentIndex)
        }

        Item { width: 1; height: 12 }

        Text {
            id: errorMessage
            anchors.horizontalCenter: parent.horizontalCenter
            color: root.accentColor
            font.family: root.monoFont
            font.pixelSize: 12
            font.letterSpacing: 1.5
            text: ""
            visible: text !== ""
        }
    }

    // Live clock updater
    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: {
            var now = new Date()
            clockText.text = Qt.formatTime(now, "HH:mm")
            dateText.text = Qt.formatDate(now, "dddd, dd MMMM yyyy")
        }
    }

    // Minimal bottom bar: session selector + Reboot/Shutdown
    RowLayout {
        anchors.bottom: parent.bottom
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.margins: 28

        ComboBox {
            id: sessionSelector
            Layout.preferredWidth: 190
            Layout.preferredHeight: 34
            model: sessionModel
            textRole: "name"
            currentIndex: sessionModel.lastIndex
            font.family: root.fontFamily
            font.pixelSize: 12

            background: Rectangle {
                radius: 2
                color: root.surfaceColor
                opacity: root.surfaceOpacity
                border.color: root.borderColor
                border.width: 1
            }

            contentItem: Text {
                leftPadding: 12
                text: sessionSelector.displayText
                font: sessionSelector.font
                color: root.secondaryColor
                verticalAlignment: Text.AlignVCenter
            }
        }

        Item { Layout.fillWidth: true }

        Row {
            spacing: 10

            Button {
                text: "REBOOT"
                visible: sddm.canReboot
                onClicked: sddm.reboot()
                font.family: root.monoFont
                font.pixelSize: 11
                height: 34
                background: Rectangle {
                    radius: 2
                    color: parent.hovered ? root.borderColor : root.surfaceColor
                    border.color: root.borderColor
                    border.width: 1
                }
                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: root.secondaryColor
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 14
                    rightPadding: 14
                }
            }

            Button {
                text: "SHUTDOWN"
                visible: sddm.canPowerOff
                onClicked: sddm.powerOff()
                font.family: root.monoFont
                font.pixelSize: 11
                height: 34
                background: Rectangle {
                    radius: 2
                    color: parent.hovered ? root.accentColor : root.surfaceColor
                    border.color: parent.hovered ? root.accentColor : root.borderColor
                    border.width: 1
                }
                contentItem: Text {
                    text: parent.text
                    font: parent.font
                    color: parent.hovered ? root.textColor : root.secondaryColor
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignVCenter
                    leftPadding: 14
                    rightPadding: 14
                }
            }
        }
    }

    Connections {
        target: sddm
        function onLoginFailed() {
            root.loginError = true
            errorMessage.text = "ACCESS DENIED"
            passwordField.text = ""
            passwordField.focus = true
        }
        function onLoginSucceeded() {
            root.loginError = false
            errorMessage.text = ""
        }
    }

    Component.onCompleted: passwordField.forceActiveFocus()
}