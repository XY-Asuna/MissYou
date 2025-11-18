import QtQuick
import QtQuick.Layouts
import QtQuick.Controls

Item {
    id:diaLogBox
    anchors.fill: parent
    Rectangle{
        id:dialogBox
        color: "#C4E1FF"
        height: parent.height/3
        width: parent.width
        radius: 10
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 0
        opacity: 0.6
        border.width:5
        border.color: "#ACD6FF"
    }


}
