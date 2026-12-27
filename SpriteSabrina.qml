import QtQuick

Image {
    id: sprite

    required property Character personagem
    property real alturaAlvo: 200

    source: personagem.sprite

    height: alturaAlvo
    width: sourceSize.height > 0 ? sourceSize.width * alturaAlvo / sourceSize.height : 0
    smooth: false
    mirror: personagem.direcao === Character.Esquerda

    x: personagem.x - width / 2
    y: personagem.y - height
}
