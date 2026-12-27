import QtQuick
pragma ComponentBehavior: Bound

Item {
    id: menu_secundario

    signal escolhido(string acao)

    property int hoverCount: 0
    readonly property bool sobreClicavel: hoverCount > 0

    implicitWidth: coluna.implicitWidth
    implicitHeight: coluna.implicitHeight

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    Column {
        id: coluna
        spacing: 8
        anchors.bottom: parent.bottom
        anchors.bottomMargin: 100

        Repeater {
            model: [
                { texto: "New game", acao: "novo"},
                { texto: "Load save", acao: "carregar"},
                { texto: "Go back", acao: "voltar"}
            ]

            delegate: Column {
                id: item
                required property var modelData
                spacing: 8
                anchors.horizontalCenter: parent.horizontalCenter

                Text {
                    text: item.modelData.texto
                    font.family: fonteStardew.name
                    font.pixelSize: 30
                    color: area.containsMouse ? "#FFB0DC" : "#F0E6FA"
                    renderType: Text.NativeRendering
                    anchors.horizontalCenter: parent.horizontalCenter

                    MouseArea {
                        id: area
                        anchors.fill: parent
                        hoverEnabled: true
                        cursorShape: Qt.BlankCursor

                        onContainsMouseChanged: menu_secundario.hoverCount += containsMouse ? 1 : -1
                        onClicked: menu_secundario.escolhido(item.modelData.acao)
                    }
                }

                Image {
                    source: "images/utils/purple_line_pixel.png"
                    smooth: false
                    width: 97 * 3
                    height: 9 * 3
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }
    }
}