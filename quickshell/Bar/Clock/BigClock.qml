import Quickshell
import QtQuick
import "../../ThemeSwitcher"

Rectangle {
    color: {
        if (Theme.barBg === Theme.barLightBg) {
            return "#f7f5ff"
        } else {
            return "#0f0f0f"
        }
    }
    border.width: 1
    border.color: {
        if (Theme.barBg === Theme.barLightBg) {
            return "#f0f8ff"
        } else {
            return "#2d2d2d"
        }
    }
                
    radius: 25

    SystemClock {
        id: clock
        precision: SystemClock.Seconds
    }

    Text {
        id: clockText

        anchors.verticalCenter: parent.verticalCenter
        anchors.left: parent.left
        anchors.leftMargin: 15

        text: Qt.formatTime(clock.date, "hh:mm:ss A")

        color: {
            if (Theme.barBg === Theme.barLightBg) {
                return "#0f0f0f"
            } else {
                return "#ffffff"
            }
        }
        font {
            family: "Poppins"
            pixelSize: 45
            weight: 500
        }
    }
}