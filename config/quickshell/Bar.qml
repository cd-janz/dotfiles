import Quickshell
import QtQuick

Scope {
  id: bar
  property var currentTheme
	Variants {
		model: Quickshell.screens
		PanelWindow {
			required property var modelData
			screen: modelData
      implicitWidth: Screen.width
			implicitHeight: 36
			anchors {
				top: true
				left: true
				right: true
			}
      color: currentTheme.background
      Row{
        id: leftRow
        spacing: 10
        anchors {
          left: parent.left
          leftMargin: 10
          verticalCenter: parent.verticalCenter
        }
        Launcher {
          id: launcher
          theme: bar.currentTheme
          icon: "icons/launcher.svg"
          anchors.verticalCenter: parent.verticalCenter
        }
        Workspaces{
          id: workspaces
          theme: bar.currentTheme
        }
        ActiveWindow {
          id: focusWindow
          theme: bar.currentTheme
        }
      }
      Row{
        id: centerRow
        anchors {
          horizontalCenter: parent.horizontalCenter
          verticalCenter: parent.verticalCenter
        }
        spacing: 10
        Music {
          id: playerUtils
          theme: bar.currentTheme
        }
        Time {
          id: timeUtils
          theme: bar.currentTheme
        }
      }
      Row {
        id: rightGroup
        anchors {
          right: parent.right
          rightMargin: 10
          verticalCenter: parent.verticalCenter
        }
        spacing: 10
        Network {
          id: networkUtils
          theme: bar.currentTheme
          anchors.verticalCenter: parent.verticalCenter
        }
        Launcher {
          id: energyUtils
          theme: bar.currentTheme
          icon: "icons/power.svg"
          anchors.verticalCenter: parent.verticalCenter
        }
      }
		}
	}
}
