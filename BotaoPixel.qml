import QtQuick

Image {
    id: botao

    property string texto: ""
    property color corTexto: "#F0E6FA"
    property color corHover: "#FFB0DC"

    readonly property bool hovered: area.containsMouse && botao.enabled
    signal clicado()

    source: "images/utils/botao_3_largo.png"
    smooth: false
    opacity: enabled ? 1.0 : 0.4

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Text {
        anchors.centerIn: parent
        text: botao.texto
        font.family: fonteStardew.name
        font.pixelSize: 30
        color: botao.hovered ? botao.corHover : botao.corTexto
        renderType: Text.NativeRendering
    }

    MouseArea {
        id: area
        anchors.fill: parent
        hoverEnabled: true
        cursorShape: Qt.BlankCursor
        onClicked: botao.clicado()
    }
}
