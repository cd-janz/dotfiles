import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects
import "./components/network"

Rectangle {
  id: root
  property var theme
  color: root.theme.accent
  radius: 15

  implicitWidth: contentRow.width
  implicitHeight: 28

  Row {
    id: contentRow
    anchors.centerIn: parent
    spacing: 10
    width: networkStatus.implicitWidth

    Internet{
      id: networkStatus
      theme: root.theme
    }

  }
}
