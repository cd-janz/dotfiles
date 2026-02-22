import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  implicitWidth: 42
  implicitHeight: 24
  property var theme
  property var isPlaying: false
  property var audioLevels: [0, 0, 0, 0, 0]

  Process {
    id: playerStatusWatcher
    command: [
      "bash", "-c",
      "playerctl status --follow 2>/dev/null"
    ]
    running: true

    stdout: SplitParser {
      onRead: data => {
        var line = data.trim();
        root.isPlaying = (line === "Playing");
      }
    }
  }

  Timer {
    interval: 100
    running: root.isPlaying
    repeat: true
    onTriggered: {
      root.audioLevels = [
        Math.floor(Math.random() * 80) + 10,
        Math.floor(Math.random() * 80) + 10,
        Math.floor(Math.random() * 80) + 10,
        Math.floor(Math.random() * 80) + 10,
        Math.floor(Math.random() * 80) + 10,
        Math.floor(Math.random() * 80) + 10
      ]
    }
  }

  onIsPlayingChanged: {
    if (!root.isPlaying){
      root.audioLevels = [0, 0, 0, 0, 0]
    }
  }

  Row {
    id: row
    anchors.centerIn: parent
    spacing: 2

    Repeater {
      model: 5
      Rectangle {
        id: bar
        width: 3
        radius: 2
        color: root.theme.foreground
        anchors.verticalCenter: parent.verticalCenter

        property int distanceFromCenter: Math.abs(index - 2)
        property int minHeight: 4
        property int limitHeight: 18 - (distanceFromCenter * 4)

        height: {
          var level = root.audioLevels[index] || 0;
          return minHeight + ((level / 100) * (limitHeight - minHeight));
        }

        Behavior on height {
          NumberAnimation { duration: 100; easing.type: Easing.OutCubic }
        }
      }
    }
  }
}
