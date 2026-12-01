import Quickshell
import QtQuick
import QtQuick.Layouts
import ".."

Popup {
    id: statusPopup

    implicitWidth: 450
    implicitHeight: 400

    anchor.rect.x: (anchorWindow.width - statusPopup.width - 10)

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 15
        spacing: 18

        RowLayout {
            Layout.fillWidth: true
            spacing: 15

            ColumnLayout {
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                spacing: 8

                Tile {
                    id: wifiTile
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    onExpandRequested: console.log("open wifi list")
                    icon: "android_wifi_3_bar"
                    label: "Wi-Fi"
                }

                Tile {
                    id: btTile
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    onExpandRequested: console.log("open bluetooth list")
                    icon: "bluetooth"
                    label: "Bluetooth"
                }
            }

            ColumnLayout {
                id: circleGrid
                Layout.fillWidth: true
                Layout.preferredWidth: 1
                spacing: 8

                ToggleButton {
                    Layout.fillWidth: true
                    Layout.preferredHeight: 80
                    icon: "bedtime"
                    label: "Focus"
                }

                RowLayout {
                    Layout.fillWidth: true
                    Layout.topMargin: 5
                    Layout.bottomMargin: 5
                    Layout.leftMargin: 12
                    spacing: 35

                    ToggleButton {
                        Layout.preferredWidth: 70
                        Layout.preferredHeight: 70
                        icon: "local_cafe"
                    }
                        
                    ToggleButton {
                        Layout.preferredWidth: 70
                        Layout.preferredHeight: 70
                        icon: "energy_savings_leaf"
                    }
                }
            }
        }
        RowLayout {
            Layout.fillWidth: true
            Layout.leftMargin: 15
            Layout.rightMargin: 15

            ToggleButton {
                Layout.preferredWidth: 70
                Layout.preferredHeight: 70
                icon: "travel"
            }

            Item { Layout.fillWidth: true }
                        
            ToggleButton {
                Layout.preferredWidth: 70
                Layout.preferredHeight: 70
                icon: "stadia_controller"
            }

            Item { Layout.fillWidth: true }

            ToggleButton {
                Layout.preferredWidth: 70
                Layout.preferredHeight: 70
                icon: "visibility"
            }

            Item { Layout.fillWidth: true }
                        
            ToggleButton {
                Layout.preferredWidth: 70
                Layout.preferredHeight: 70
                icon: "screenshot_region"
            }
        }

        RowLayout {
            // Another Row for Brightnes and volume sliders
        }
    }
}