import QtQuick

Item {
    id: info

    property string texto: ""
    property color cor: "#F0E6FA"
    property int tamanho: 30
    property bool comDivisor: true

    width: 117 * 3
    height: col.implicitHeight + 24

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Rectangle {
        anchors.fill: parent
        color: "#CBB3EC"
        border.color: "#9B80D4"
        border.width: 3
    }

    Column {
        id: col
        anchors.centerIn: parent
        spacing: 6

        Text {
            text: info.texto
            font.family: fonteStardew.name
            font.pixelSize: info.tamanho
            color: info.cor
            renderType: Text.NativeRendering
            anchors.horizontalCenter: parent.horizontalCenter
        }

        Image {
            visible: info.comDivisor
            source: "images/utils/purple_line_pixel.png"
            smooth: false
            width: 97 * 3
            height: 9 * 3
            anchors.horizontalCenter: parent.horizontalCenter
        }
    }
}
