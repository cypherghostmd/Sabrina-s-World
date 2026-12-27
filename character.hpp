#ifndef CHARACTER_HPP
#define CHARACTER_HPP

#include <QObject>
#include <QtGlobal>
#include <QtQml/qqmlregistration.h>

class Character : public QObject {
    Q_OBJECT
    QML_ELEMENT
    QML_UNCREATABLE("Character é uma classe base; instancie um Player.")

public:
    enum Direcao {
        Esquerda = -1,
        Direita = 1
    };
    Q_ENUM(Direcao)

    enum Acao {
        Parada,
        Andando,
        Pulando,
        Chutando,
        Beijando
    };
    Q_ENUM(Acao)

    Q_PROPERTY(qreal x READ x WRITE setX NOTIFY xChanged FINAL)
    Q_PROPERTY(qreal y READ y WRITE setY NOTIFY yChanged FINAL)
    Q_PROPERTY(Direcao direcao READ direcao NOTIFY direcaoChanged FINAL)
    Q_PROPERTY(Acao acao READ acao NOTIFY acaoChanged FINAL)
    Q_PROPERTY(bool noChao READ noChao NOTIFY noChaoChanged FINAL)

    Q_PROPERTY(qreal chao READ chao WRITE setChao NOTIFY chaoChanged FINAL)
    Q_PROPERTY(qreal larguraMundo READ larguraMundo WRITE setLarguraMundo NOTIFY larguraMundoChanged FINAL)
    Q_PROPERTY(qreal larguraCorpo READ larguraCorpo WRITE setLarguraCorpo NOTIFY larguraCorpoChanged FINAL)
    Q_PROPERTY(qreal gravidade READ gravidade WRITE setGravidade NOTIFY gravidadeChanged FINAL)

    explicit Character(QObject *parent = nullptr) : QObject(parent) {}
    ~Character() override = default;

    qreal x() const { return m_x; }
    qreal y() const { return m_y; }
    qreal velocidadeX() const { return m_vx; }
    qreal velocidadeY() const { return m_vy; }
    Direcao direcao() const { return m_direcao; }
    Acao acao() const { return m_acao; }
    bool noChao() const { return m_noChao; }
    qreal chao() const { return m_chao; }
    qreal larguraMundo() const { return m_larguraMundo; }
    qreal larguraCorpo() const { return m_larguraCorpo; }
    qreal gravidade() const { return m_gravidade; }

    void setX(qreal x)
    {
        if (m_x == x){
            return;
        }
        m_x = x;
        emit xChanged();
    }

    void setY(qreal y)
    {
        if (m_y == y) {
            return;
        }
        m_y = y;
        emit yChanged();
    }

    void setChao(qreal chao)
    {
        if (m_chao == chao) {
            return;
        }
        m_chao = chao;
        emit chaoChanged();
        if (m_noChao) {
            setY(m_chao);
        }
    }

    void setLarguraMundo(qreal largura)
    {
        if (m_larguraMundo == largura){
            return;
        }
        m_larguraMundo = largura;
        emit larguraMundoChanged();
    }

    void setLarguraCorpo(qreal largura)
    {
        if (m_larguraCorpo == largura) {
            return;
        }
        m_larguraCorpo = largura;
        emit larguraCorpoChanged();
    }

    void setGravidade(qreal gravidade)
    {
        if (m_gravidade == gravidade) {
            return;
        }
        m_gravidade = gravidade;
        emit gravidadeChanged();
    }

    Q_INVOKABLE void posicionar(qreal x)
    {
        m_vx = 0;
        m_vy = 0;
        setNoChao(true);
        setX(limitarX(x));
        setY(m_chao);
    }

    Q_INVOKABLE virtual void atualizar(qreal dt)
    {
        dt = qBound<qreal>(0.0, dt, 0.05);

        if (m_vx != 0){
            setX(limitarX(m_x + m_vx * dt));
        }
        if (!m_noChao) {
            m_vy += m_gravidade * dt;
            setY(m_y + m_vy * dt);
            if (m_y >= m_chao) {
                setY(m_chao);
                m_vy = 0;
                setNoChao(true);
            }
        }
    }

protected:
    void setVelocidadeX(qreal v) { m_vx = v; }
    void setVelocidadeY(qreal v) { m_vy = v; }

    void setNoChao(bool noChao) {
        if (m_noChao == noChao) {
            return;
        }
        m_noChao = noChao;
        emit noChaoChanged();
    }

    void setDirecao(Direcao direcao) {
        if (m_direcao == direcao) {
            return;
        }
        m_direcao = direcao;
        emit direcaoChanged();
    }

    void setAcao(Acao acao)
    {
        if (m_acao == acao) {
            return;
        }
        m_acao = acao;
        emit acaoChanged();
    }

    qreal limitarX(qreal x) const
    {
        if (m_larguraMundo <= 0) {
            return x;
        }
        const qreal meia = m_larguraCorpo / 2;
        const qreal minimo = meia;
        const qreal maximo = qMax(meia, m_larguraMundo - meia);
        return qBound(minimo, x, maximo);
    }

private:
    qreal m_x = 0;
    qreal m_y = 0;
    qreal m_vx = 0;
    qreal m_vy = 0;
    Direcao m_direcao = Direita;
    Acao m_acao = Parada;
    bool m_noChao = true;

    qreal m_chao = 0;
    qreal m_larguraMundo = 0;
    qreal m_larguraCorpo = 0;
    qreal m_gravidade = 2800;

signals:
    void xChanged();
    void yChanged();
    void direcaoChanged();
    void acaoChanged();
    void noChaoChanged();
    void chaoChanged();
    void larguraMundoChanged();
    void larguraCorpoChanged();
    void gravidadeChanged();
};

#endif
