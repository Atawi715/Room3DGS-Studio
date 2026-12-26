import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
ApplicationWindow {
    width: 1280; height: 800; minimumWidth: 900; minimumHeight: 600
    visible: true; title: "Room3DGS Studio"; color: "#10131b"
    property string videoPath: ""
    RowLayout {
        anchors.fill: parent; spacing: 0
        Rectangle {
            Layout.fillHeight: true; Layout.preferredWidth: 220; color: "#181d29"
            ColumnLayout {
                anchors.fill: parent; anchors.margins: 24; spacing: 20
                Label { text: "ROOM / 3DGS"; color: "#8d9cff"; font.pixelSize: 22; font.bold: true }
                Label { text: "WORKSPACE"; color: "#788197" }
                Label { text: "Overview"; color: "#ffffff"; font.pixelSize: 16 }
                Label { text: "Projects"; color: "#aab2c5"; font.pixelSize: 16 }
                Label { text: "Processing"; color: "#aab2c5"; font.pixelSize: 16 }
                Item { Layout.fillHeight: true }
                Label { text: "Local workstation"; color: "#788197" }
            }
        }
        ColumnLayout {
            Layout.fillWidth: true; Layout.fillHeight: true; Layout.margins: 36; spacing: 22
            Label { text: "Reconstruct reality."; color: "white"; font.pixelSize: 36; font.bold: true }
            Label { text: "Local video to 3D Gaussian Splatting"; color: "#9da7bb"; font.pixelSize: 17 }
            Rectangle {
                Layout.fillWidth: true; Layout.preferredHeight: 230; radius: 20; color: "#1b2130"
                border.color: "#30394d"
                Column {
                    anchors.centerIn: parent; spacing: 16
                    Label { anchors.horizontalCenter: parent.horizontalCenter; text: videoPath ? videoPath : "Choose a room video"; color: "white"; font.pixelSize: 16; elide: Text.ElideMiddle; width: 420; horizontalAlignment: Text.AlignHCenter }
                    Button { anchors.horizontalCenter: parent.horizontalCenter; text: "Browse video"; onClicked: { var p=bridge.choose_video(); if(p) videoPath=p } }
                }
            }
            Label { text: "Reconstruction pipeline"; color: "white"; font.pixelSize: 22; font.bold: true }
            RowLayout {
                Layout.fillWidth: true
                Repeater {
                    model: ["01  Frames","02  Features","03  Matching","04  Mapping","05  Brush"]
                    Rectangle {
                        Layout.fillWidth: true; Layout.preferredHeight: 95; radius: 14; color: "#1b2130"
                        Column { anchors.centerIn: parent; spacing: 8
                            Label { anchors.horizontalCenter: parent.horizontalCenter; text: modelData; color: "white" }
                            Label { anchors.horizontalCenter: parent.horizontalCenter; text: "Waiting"; color: "#788197" }
                        }
                    }
                }
            }
            Label { text: "Preview build — processing engine not connected yet"; color: "#788197" }
            Item { Layout.fillHeight: true }
        }
    }
}
