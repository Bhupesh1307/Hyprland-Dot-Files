import QtQuick
import QtQuick.Layouts
import "../../ThemeSwitcher"

Rectangle {
    id: root

    property bool active: false
    property string icon
    property string label

    signal expandRequested()
    
    radius: height/2
    clip: true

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

    RowLayout {
        anchors.fill: parent

        Item {
            Layout.fillWidth: true
            Layout.fillHeight: true

            Row {
                anchors.fill: parent
                anchors.leftMargin: 25
                spacing: 15

                Text {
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
                }
            }
        }

        Item {
            Layout.preferredWidth: 45
            Layout.fillHeight: true

            Text {
                anchors.centerIn: parent
                text: "arrow_forward_ios"
                font {
                    family: "Material Symbols Rounded"
                    pixelSize: 16
                }
                color: {
                    if (Theme.barBg === Theme.barLightBg) {
                        return "#000000"
                    } else {
                        return "#ffffff"
                    }
                }
            }

            MouseArea {
                anchors.fill: parent

                onClicked: {
                    root.expandRequested()
                }
            }
        }
    }
}