import QtQuick
pragma ComponentBehavior: Bound

TelaBase {
    id: load_save

    sobreClicavel:
        btnContinuar.hovered && GameController.temSave
        || btnApagar.hovered && GameController.temSave
        || btnVoltar.hovered
        || btnSim.hovered
        || btnNao.hovered

    readonly property int totalFases: 7
    readonly property color corTexto: "#F0E6FA"
    readonly property color corHover: "#FFB0DC"

    property bool confirmandoApagar: false
    property string mensagemErro: ""

    FontLoader {
        id: fonteStardew
        source: "font/fonts/stardew-item-font.otf"
    }

    component Divisor: Image {
        source: "images/utils/purple_line_pixel.png"
        smooth: false
        width: 97 * 3
        height: 9 * 3
    }

    component Info: Item {
        id: info
        property string texto: ""
        property color cor: load_save.corTexto
        property int tamanho: 30
        property bool comDivisor: true

        width: 117 * 3
        height: col.implicitHeight + 24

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
            Divisor {
                visible: info.comDivisor
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }
    }

    component BotaoMenu: Image {
        id: botao
        property string texto: ""
        property color color: botao.hovered ? load_save.corHover : load_save.corTexto

        readonly property bool hovered: area.containsMouse
        signal clicado()

        smooth: false
        opacity: enabled ? 1.0 : 0.4

        Text {
            anchors.centerIn: parent
            text: botao.texto
            font.family: fonteStardew.name
            font.pixelSize: 30
            color: botao.color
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

    Image {
        id: painel
        source: "images/utils/load.png"
        anchors.centerIn: parent
        width: 160 * 3
        height: 174 * 3
        smooth: false

        Column {
            id: conteudo
            anchors.top: parent.top
            anchors.topMargin: 60
            anchors.horizontalCenter: parent.horizontalCenter
            width: parent.width
            spacing: 10

            Info {
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Load game")
                tamanho: 38
            }

            Info {
                visible: GameController.temSave
                anchors.horizontalCenter: parent.horizontalCenter
                comDivisor: false
                tamanho: 26
                texto: GameController.temSave
                       ? qsTr("Stage ") + GameController.dadosSave.fase + " / " + load_save.totalFases
                       : ""
            }

            Info {
                visible: GameController.temSave
                anchors.horizontalCenter: parent.horizontalCenter
                comDivisor: false
                tamanho: 26
                texto: GameController.temSave
                       ? qsTr("Points ") + String(GameController.dadosSave.points ?? 0)
                       : ""
            }

            Info {
                visible: GameController.temSave
                anchors.horizontalCenter: parent.horizontalCenter
                tamanho: 26
                texto: {
                    if (!GameController.temSave || !GameController.dadosSave.data)
                        return ""
                    const date = new Date(GameController.dadosSave.data)
                    return isNaN(date.getTime())
                            ? GameController.dadosSave.data
                            : Qt.formatDateTime(date, "dd/MM/yyyy HH:mm")
                }
            }

            Info {
                visible: !GameController.temSave
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("No save found")
            }

            Info {
                visible: load_save.mensagemErro.length > 0
                anchors.horizontalCenter: parent.horizontalCenter
                texto: load_save.mensagemErro
                cor: load_save.corHover
                tamanho: 24
                comDivisor: false
            }

            Item { width: 1; height: 10 }

            BotaoMenu {
                id: btnContinuar
                visible: !load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                source: "images/utils/botao_3_largo.png"
                Text {
                    anchors.centerIn: parent
                    text: qsTr("Continue")
                    font.family: fonteStardew.name
                    font.pixelSize: 30
                    color: GameController.temSave ? load_save.corHover : load_save.corTexto
                    renderType: Text.NativeRendering
                }
                enabled: GameController.temSave
                onClicado: load_save.continuar()
            }

            BotaoMenu {
                id: btnApagar
                visible: !load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                source: "images/utils/botao_3_largo.png"
                Text {
                    anchors.centerIn: parent
                    text: qsTr("Delete save")
                    font.family: fonteStardew.name
                    font.pixelSize: 30
                    color: GameController.temSave ? load_save.corHover : load_save.corTexto
                    renderType: Text.NativeRendering
                }
                enabled: GameController.temSave
                onClicado: load_save.confirmandoApagar = true
            }

            BotaoMenu {
                id: btnVoltar
                visible: !load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                source: "images/utils/botao_3_largo.png"
                texto: qsTr("Go back")
                onClicado: GameController.menuSecundario()
            }

            Info {
                visible: load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                texto: qsTr("Delete this save?")
            }

            BotaoMenu {
                id: btnSim
                visible: load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                source: "images/utils/botao_1.png"
                texto: qsTr("Delete")
                onClicado: load_save.apagar()
            }

            BotaoMenu {
                id: btnNao
                visible: load_save.confirmandoApagar
                anchors.horizontalCenter: parent.horizontalCenter
                source: "images/utils/botao_1.png"
                texto: qsTr("Cancel")
                onClicado: load_save.confirmandoApagar = false
            }
        }
    }

    function continuar() {
        load_save.mensagemErro = ""
        GameController.carregarJogo()
    }

    function apagar() {
        load_save.confirmandoApagar = false
        if (!GameController.apagarSave()){
            load_save.mensagemErro = qsTr("Could not delete the save")
        }
    }

    focus: true
    Component.onCompleted: forceActiveFocus()

    Keys.onEscapePressed: {
        if (load_save.confirmandoApagar) {
            load_save.confirmandoApagar = false
        } else {
            GameController.menuSecundario()
        }
    }
    Keys.onReturnPressed: {
        if (load_save.confirmandoApagar) {
            load_save.apagar()
        } else if (GameController.temSave) {
            load_save.continuar()
        }
    }

    Connections {
        target: GameController
        function onErroSave(mensagem) {
            load_save.mensagemErro = mensagem
        }
    }
}
