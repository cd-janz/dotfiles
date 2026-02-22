import Quickshell
import QtQuick
import Qt5Compat.GraphicalEffects
import "./components/music"

Rectangle {

  id: root
  implicitWidth: contentRow.width + 20
  implicitHeight: 28

  property var theme

  color: root.theme.accent
  radius: 15

  Row {
    id: contentRow
    anchors.centerIn: parent
    spacing: 10

    Visualizer {
      id: visualizer
      theme: root.theme
    }

    AudioLabel {
      id: audioLabel
      theme: root.theme
    }

    PlayerControl {
      id: playerControl
      theme: root.theme
    }

  }

}
