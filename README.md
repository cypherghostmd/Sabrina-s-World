<p align="center"><img src="docs/monograma.jpg" width="150" alt="Monograma SC com um coração"></p>

<h1 align="center"><img src="docs/titulo.png" width="100%" alt="Sabrina's World"></h1>

<p align="center"><img src="docs/capa.jpg" width="100%" alt="Foto de Sabrina Carpenter com uma marca de beijo no ombro"></p>

<p align="center">
<img src="https://img.shields.io/badge/Qt-6.10%2B-CBB3EC?style=for-the-badge&logo=qt&logoColor=2D2669" alt="Qt 6.10 ou mais novo">
<img src="https://img.shields.io/badge/C%2B%2B-QML-A9C1D6?style=for-the-badge&logo=cplusplus&logoColor=2D2669" alt="C++ e QML">
<img src="https://img.shields.io/badge/CMake-3.16%2B-FFB0DC?style=for-the-badge&logo=cmake&logoColor=2D2669" alt="CMake 3.16 ou mais novo">
</p>

## <img src="docs/h_jogo.png" alt="O jogo" width="280">

**Sabrina's World** é um jogo de plataforma 2D em pixel art, feito como trabalho final com Qt Quick e C++. Você acompanha a Sabrina por sete cenários, andando, pulando, chutando e mandando beijos, ao som de um toca-discos próprio no menu.

<p align="center">
<img src="docs/andando.gif" height="200" alt="Sabrina andando">
&nbsp;&nbsp;&nbsp;&nbsp;
<img src="docs/chute.gif" height="200" alt="Sabrina chutando">
</p>

- Sete fases, cada uma valendo 100 pontos ao chegar na borda direita da tela.
- Salvar pelo menu de pausa, além de carregar e apagar o save pelo menu.
- Volume da música e tela cheia ficam guardados entre uma sessão e outra.
- Cursor, botões e fonte em estilo pixel.

## <img src="docs/h_fases.png" alt="As fases" width="280">

<p align="center"><img src="docs/fases.png" width="100%" alt="Os sete cenários do jogo, numerados"></p>

## <img src="docs/h_controles.png" alt="Controles" width="280">

| Ação | Teclas |
|:--|:--|
| Andar | <kbd>A</kbd> <kbd>D</kbd> ou <kbd>←</kbd> <kbd>→</kbd> |
| Pular | <kbd>Espaço</kbd>, <kbd>W</kbd> ou <kbd>↑</kbd> |
| Chutar | <kbd>Z</kbd> ou <kbd>J</kbd> |
| Mandar beijo | <kbd>X</kbd> ou <kbd>K</kbd> |
| Pausar e voltar | <kbd>Esc</kbd> |

Nos menus, use o mouse. Na tela de opções, <kbd>←</kbd> e <kbd>→</kbd> ajustam o volume.

## <img src="docs/h_trilha.png" alt="Trilha sonora" width="280">

O player do menu gira o vinil da faixa atual e permite pausar, trocar de música e arrastar a barra de progresso.

<table align="center">
<tr><td align="center" width="25%"><img src="docs/disco1.png" width="100" alt="Disco de Espresso"><br>Espresso</td><td align="center" width="25%"><img src="docs/disco2.png" width="100" alt="Disco de Juno"><br>Juno</td><td align="center" width="25%"><img src="docs/disco3.png" width="100" alt="Disco de Feather"><br>Feather</td><td align="center" width="25%"><img src="docs/disco4.png" width="100" alt="Disco de House Tour"><br>House Tour</td></tr>
<tr><td align="center" width="25%"><img src="docs/disco5.png" width="100" alt="Disco de Taste"><br>Taste</td><td align="center" width="25%"><img src="docs/disco6.png" width="100" alt="Disco de Tears"><br>Tears</td><td align="center" width="25%"><img src="docs/disco7.png" width="100" alt="Disco de Please Please Please"><br>Please Please Please</td><td align="center" width="25%"><img src="docs/disco8.png" width="100" alt="Disco de Manchild"><br>Manchild</td></tr>
</table>

<p align="center"><img src="docs/vinis.jpg" width="420" alt="Coleção de vinis da Sabrina Carpenter sobre um tecido florido"></p>

## <img src="docs/h_rodar.png" alt="Como rodar" width="280">

Você precisa do **Qt 6.10 ou mais novo** (com o módulo Qt Multimedia), **CMake 3.16+** e um compilador C++.

**Pelo Qt Creator:** abra o arquivo `CMakeLists.txt`, escolha um kit do Qt 6.10+ e clique em *Run*.

**Pelo terminal** (dentro da pasta do projeto, trocando o caminho do Qt pelo seu):

```bash
cmake -S . -B build/release -DCMAKE_PREFIX_PATH=/caminho/para/Qt/6.10.0/gcc_64
cmake --build build/release
./build/release/appsabrina
```

## <img src="docs/h_dentro.png" alt="Por dentro" width="280">

A lógica fica em C++ e as telas em QML.

| Arquivo | O que faz |
|:--|:--|
| `gameController.*` | Estados do jogo, fases, pontos, save e configurações |
| `character.hpp` | Classe base com movimento, gravidade e limites da tela |
| `player.*` | Teclado, pulo, chute, beijo e animações |
| `Main.qml` | Janela, troca de telas, cursor e lista de músicas |
| `FaseBase.qml` | Base das fases: HUD, pausa e conclusão |
| `Fase1.qml` a `Fase7.qml` | Cenário e altura do chão de cada fase |
| `MusicPlayer.qml` | O toca-discos |

Para criar uma fase nova, copie um `FaseN.qml`, troque o fundo, registre o arquivo no `CMakeLists.txt` e aumente o total em `gameController.hpp` (`kTotalFases`) e em `LoadSave.qml` (`totalFases`).

O save (`save.txt`) e as preferências (`config.ini`) ficam na pasta de dados do aplicativo do seu sistema.

## <img src="docs/h_obrigada.png" alt="Agradecimentos" width="280">

<p align="center"><img src="docs/botas.jpg" width="360" alt="Botas de plataforma com strass e uma plaquinha de coração escrita Man's Best Friend"></p>

- Fonte [Stardew Item Font](https://fontstruct.com/fontstructions/show/2132336), de **atheybee**, sob a FontStruct Commercial Software EULA.
- Fonte [Great Vibes](https://fonts.google.com/specimen/Great+Vibes) no título, sob a SIL Open Font License.
- Projeto de fã, sem fins comerciais e sem vínculo oficial com Sabrina Carpenter. Músicas, fotos e marcas pertencem aos respectivos donos.

<p align="center">Feito com muito glitter e um espresso do lado. 💋</p>
