import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  implicitWidth: contentRow.width
  implicitHeight: 24
  property var theme
  property string playerStatus: "Paused"
  Process {
    id: statusProcess
    command: ["sh", "-c", "playerctl status --follow"]
    running: true
    stdout: SplitParser {
      onRead: data => {
        var status = data.trim();
        if (status !== ""){
          root.playerStatus = status;
        }
      }
    }
  }

  Process { id: prevCommand; command: ["playerctl", "previous"] }
  Process { id: playCommand; command: ["playerctl", "play-pause"] }
  Process { id: nextCommand; command: ["playerctl", "next"] }

  Row {
    id: contentRow
    anchors.verticalCenter: parent.verticalCenter
    spacing: 2

    Rectangle {
      width: 24
      height: 24
      radius: 12
      color: prevMouse.containsMouse ? root.theme.background : "transparent"
      Behavior on color { ColorAnimation {duration: 100} }

      Text {
        anchors.centerIn: parent
        text: "󰒮"
        font.family: root.theme ? root.theme.mainFont : "Sans"
        font.pixelSize: root.theme ? root.theme.fontSize + 3 : 14
        color: root.theme.foreground
      }

      MouseArea {
        id: prevMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          prevCommand.running = false
          prevCommand.running = true
        }
      }
    }

    Rectangle {
      width: 24
      height: 24
      radius: 12
      color: playMouse.containsMouse ? root.theme.background : "transparent"
      Behavior on color { ColorAnimation {duration: 100} }

      Text {
        anchors.centerIn: parent
        text: root.playerStatus === "Playing" ? "" : ""
        font.family: root.theme ? root.theme.mainFont : "Sans"
        font.pixelSize: root.theme ? root.theme.fontSize + 6 : 14
        color: root.theme.foreground
      }

      MouseArea {
        id: playMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          playCommand.running = false
          playCommand.running = true
        }
      }
    }

    Rectangle {
      width: 24
      height: 24
      radius: 12
      color: nextMouse.containsMouse ? root.theme.background : "transparent"
      Behavior on color { ColorAnimation {duration: 100} }

      Text {
        anchors.centerIn: parent
        text: "󰒭"
        font.family: root.theme ? root.theme.mainFont : "Sans"
        font.pixelSize: root.theme ? root.theme.fontSize + 3 : 14
        color: root.theme.foreground
      }

      MouseArea {
        id: nextMouse
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.PointingHandCursor
        onClicked: {
          nextCommand.running = false
          nextCommand.running = true
        }
      }
    }
  }
}
