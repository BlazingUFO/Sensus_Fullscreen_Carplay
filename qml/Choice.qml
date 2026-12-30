// CarPlay Full - one thing that can be off or on: its name, two buttons beside it, and what there is to say about it.
import QtQuick 2.0
import "Theme.js" as T

Column {
    id: choice
    property string name: ""
    property string label: ""
    property string says: ""
    property bool on: false
    signal chosen(bool yes)
    spacing: 8
    Item {
        width: parent.width; height: 72
        Text { anchors.verticalCenter: parent.verticalCenter; text: choice.label; color: T.text; font.pixelSize: 28 }
        Row {
            anchors.right: parent.right
            spacing: 12
            Repeater {
                model: ["Off", "On"]
                Key {
                    objectName: choice.name + index
                    width: 140; height: 72; size: 28
                    on: choice.on === (index === 1)
                    label: modelData
                    onTapped: choice.chosen(index === 1)
                }
            }
        }
    }
    Text { objectName: choice.name + "Says"; width: parent.width; height: 60; text: choice.says; color: T.text2; font.pixelSize: 24; wrapMode: Text.WordWrap }
}
