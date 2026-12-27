#ifndef PLAYER_HPP
#define PLAYER_HPP

#include "character.hpp"

#include <QString>

class Player : public Character {
    Q_OBJECT
    QML_ELEMENT

    Q_PROPERTY(QString sprite READ sprite NOTIFY spriteChanged FINAL)
    Q_PROPERTY(qreal velocidadeAndar READ velocidadeAndar WRITE setVelocidadeAndar NOTIFY velocidadeAndarChanged FINAL)
    Q_PROPERTY(qreal forcaPulo READ forcaPulo WRITE setForcaPulo NOTIFY forcaPuloChanged FINAL)

public:
    explicit Player(QObject *parent = nullptr);

    QString sprite() const {
        return m_sprite;
    }
    qreal velocidadeAndar() const {
        return m_velocidadeAndar;
    }
    qreal forcaPulo() const {
        return m_forcaPulo;
    }

    void setVelocidadeAndar(qreal v);
    void setForcaPulo(qreal v);

    Q_INVOKABLE bool teclaPressionada(int tecla, bool repetida = false);
    Q_INVOKABLE bool teclaSolta(int tecla);
    Q_INVOKABLE void soltarTeclas();

    Q_INVOKABLE void pular();
    Q_INVOKABLE void chutar();
    Q_INVOKABLE void beijar();

    void atualizar(qreal dt) override;

private:
    void iniciarAcao(Acao acao);
    void atualizarSprite(Acao acao, int quadro);

    bool m_esquerda = false;
    bool m_direita = false;

    qreal m_velocidadeAndar = 520;
    qreal m_forcaPulo = 1150;

    qreal m_bufferPulo = 0;
    qreal m_tempoAcao = 0;
    Acao m_acaoTemporaria = Parada;
    qreal m_tempoAnimacao = 0;

    QString m_sprite;

signals:
    void spriteChanged();
    void velocidadeAndarChanged();
    void forcaPuloChanged();
};

#endif
