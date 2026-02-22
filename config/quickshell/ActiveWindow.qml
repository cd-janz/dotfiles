import Quickshell
import Quickshell.Io
import QtQuick

Item {
  id: root
  property var theme
  property int maxWidth: 250
  implicitWidth: textContainer.width
  implicitHeight: 28

  property string windowTitle: "Desktop"

  Process {
    id: windowWatcher
    command: [
      "bash", "-c", 
      `
      while true; do
        TITLE=$(hyprctl activewindow 2>/dev/null | awk -F'class: ' '/class: /{print $2}')
        if [ -z "$TITLE" ]; then
          echo "Desktop"
        else
          echo "$TITLE"
        fi
        sleep 0.4
      done
      `
    ]
    running: true
    stdout: SplitParser {
      onRead: data => {
        var line = data.trim();
        if (line !== ""){
          root.windowTitle = line;
        }
      }
    }
  }

  Rectangle {
    id: textContainer
    width: Math.min(windowText.implicitWidth + 30, root.maxWidth)
    height: 28
    color: root.theme.accent
    radius: 14
    anchors.centerIn: parent

    Behavior on width { NumberAnimation { duration: 100 } }

    Text {
      id: windowText
      anchors.centerIn: parent
      width: parent.width - 30
      text: root.windowTitle
      color: root.theme.foreground
      font.family: root.theme.mainFont
      font.pixelSize: root.theme.fontSize
      font.bold: true
      horizontalAlignment: Text.AlignHCenter
      elide: Text.ElideRight
      clip: true
    }
  }
}
