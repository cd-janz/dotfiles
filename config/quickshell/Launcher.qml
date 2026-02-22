import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects

Item {
  id: root
  property var theme
  property var icon
  implicitWidth: 28
  implicitHeight: 28

  Rectangle {
    anchors.fill: parent
    color: root.theme.accent
    radius: 15

    Image{
      id: icon
      source: root.icon
      anchors.centerIn: parent
      sourceSize.width: 18
      sourceSize.height: 18
      visible: false
    }

    ColorOverlay {
      anchors.fill: icon
      source: icon
      color: root.theme.foreground
    }

    MouseArea {
      id: mouse
      anchors.fill: parent
      hoverEnabled: true
      cursorShape: Qt.PointingHandCursor
    }

  }

}
