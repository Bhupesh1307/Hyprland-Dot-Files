import QtQuick
import "../../ThemeSwitcher"

Rectangle {
    id: root

    property bool active: false
    property string icon
    property string label

    signal toggled()

    radius: height/2

    color: {
        if (active) {
            return Theme.primary
        } else {
            if (Theme.barBg === Theme.barLightBg) {
                return "#ffffff"
            } else {
                return "#32323a"
            }
        }
    }

    Row {
        anchors.left: root.label !== "" ? parent.left : undefined
        anchors.leftMargin: 28
        anchors.horizontalCenter: root.label === "" ? parent.horizontalCenter : undefined
        anchors.verticalCenter: parent.verticalCenter
        spacing: 15

        Text {
            id: buttonIcon
            anchors.verticalCenter: parent.verticalCenter
            text: root.icon
            font {
                family: "Material Symbols Rounded"
                pixelSize: 28
            }
            color: {
                if (Theme.barBg === Theme.barLightBg) {
                    return "#000000"
                } else {
                    return "#ffffff"
                }
            }
        }

        Text {
            id: buttonLabel
            visible: root.label !== ""
            anchors.verticalCenter: parent.verticalCenter
            text: root.label
            font {
                family: "Ubuntu Sans"
                pixelSize: 20
                weight: 600
            }
            color: {
                if (Theme.barBg === Theme.barLightBg) {
                    return "#000000"
                } else {
                    return "#ffffff"
                }
            }
        }
    }

    MouseArea {
        anchors.fill: parent

        onClicked: {
            root.active = !root.active
            root.toggled()
        }
    }
}