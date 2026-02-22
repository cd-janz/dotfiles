import Quickshell
import Quickshell.Hyprland
import QtQuick

Item {
  id: root
  property var theme

  implicitWidth: contentRow.implicitWidth
  implicitHeight: 28

  Row {
    id: contentRow
    anchors.verticalCenter: parent.verticalCenter
    spacing: 5
    Repeater {
      model: 10
      Rectangle {
        id: wsPill
        property int wsId: index + 1
        property bool isFocused: Hyprland.focusedWorkspace != null && Hyprland.focusedWorkspace.id === wsId
        property bool isOccupied: {
          if(Hyprland.workspaces && Hyprland.workspaces.values){
            return Hyprland.workspaces.values.some(w => w.id === wsId)
          }
          return false
        }
        height: 14
        width: isFocused ? 35 : 14
        radius: 7
        anchors.verticalCenter: parent.verticalCenter
        color: {
          return root.theme.accent
        }
        Behavior on width { NumberAnimation {
          duration: 300; easing.type: Easing.OutExpo
        }}
        Behavior on color { ColorAnimation { duration: 200 } }

        MouseArea {
          anchors.fill: parent
          hoverEnabled: true
          cursorShape: Qt.PointingHandCursor
          onClicked: {
            Hyprland.dispatch("workspace " + wsPill.wsId)
          }
          onEntered: if (!isFocused && !isOccupied) wsPill.opacitty = 0.7
          onExited: wsPill.opacity = 1.0
        }
      }
    }
  }
}
