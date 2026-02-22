import Quickshell
import Quickshell.Io
import QtQuick
import Qt5Compat.GraphicalEffects

Rectangle {
  id: root
  property var theme
  
  property string netState: "Disconnected"
  property string rxSpeed: "0 KB/s"
  property string txSpeed: "0 KB/s"

  color: "transparent"
  radius: 15

  implicitWidth: contentRow.implicitWidth + 20
  implicitHeight: 28

  Behavior on implicitWidth { NumberAnimation {
    duration: 200; easing.type: Easing.InOutQuad
  }}

  Process {
    id: networkMonitor
    command: [
      "bash", "-c",
      "~/dotfiles/config/quickshell/scripts/network_speed.sh"
    ]
    running: true
    stdout: SplitParser {
      onRead: data => {
        var line = data.trim();
        if (line === "") return;
        var parts = line.split(";");
        if (parts.length >= 3){
          root.netState = parts[0];
          root.rxSpeed = parts[1];
          root.txSpeed = parts[2];
        }
      }
    }
  }
  Row {
    id: contentRow
    anchors.centerIn: parent
    spacing: 8

    Item {
      width: 16
      height: 16
      anchors.verticalCenter: parent.verticalCenter

      Image {
        id: netIcon
        source: {
          if (root.netState === "Disconnected") return "../../icons/no_wifi.svg";
          if (root.netState === "Unstable") return "../../icons/may_wifi.svg";
          return "../../icons/wifi.svg";
        }
        sourceSize.width: 16
        sourceSize.height: 16
        anchors.centerIn: parent
        visible: false
      }

      ColorOverlay {
        anchors.fill: netIcon
        source: netIcon
        color: root.theme.foreground
      }
    }
    Text {
      id: internetLabel
      anchors.verticalCenter: parent.verticalCenter
      visible: root.netState === "Connected"
      color: root.theme.foreground
      font.pixelSize: root.theme.fontSize
      font.family: root.theme.mainFont
      font.bold: true
      text: " " + root.rxSpeed + "  " + root.txSpeed
    }
  }
}
