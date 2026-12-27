cmake_minimum_required(VERSION 3.16)

project(sabrina VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick Multimedia)

qt_standard_project_setup(REQUIRES 6.10)

if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appsabrina
    main.cpp
    gameController.cpp
    player.cpp
)

qt_add_qml_module(appsabrina
    URI sabrina
    QML_FILES
        Main.qml
        MusicPlayer.qml
        MenuPrincipal.qml
        MenuSecundario.qml
        Options.qml
        LoadSave.qml
        TelaBase.qml
        FaseBase.qml
        SpriteSabrina.qml
        BotaoPixel.qml
        CaixaInfo.qml
        Fase1.qml
        Fase2.qml
        Fase3.qml
        Fase4.qml
        Fase5.qml
        Fase6.qml
        Fase7.qml
    RESOURCES
        images/backgrounds/cenario01_pixel_1280.png
        images/backgrounds/cenario02_pixel_1280.png
        images/backgrounds/cenario03_pixel_1280.png
        images/backgrounds/cenario04_pixel_1280.png
        images/backgrounds/cenario05_pixel_1280.png
        images/backgrounds/cenario06_pixel_1280.png
        images/backgrounds/cenario07_pixel_1280.png
        images/backgrounds/cenario09_pixel_1280.png

        images/utils/music_player.png
        images/utils/botao_play_roxo.png
        images/utils/botao_pause_roxo.png
        images/utils/purple_line_pixel.png
        images/utils/load.png
        images/utils/botao_1.png
        images/utils/botao_3_largo.png

        images/sprites_sabrina/andando/frame1.png
        images/sprites_sabrina/andando/frame2.png
        images/sprites_sabrina/andando/frame3.png
        images/sprites_sabrina/andando/frame4.png
        images/sprites_sabrina/beijo/frame1.png
        images/sprites_sabrina/beijo/frame2.png
        images/sprites_sabrina/chutando/frame1.png
        images/sprites_sabrina/chutando/frame2.png
        images/sprites_sabrina/chutando/frame3.png
        images/sprites_sabrina/chutando/frame4.png
        images/sprites_sabrina/pose/frame1.png
        images/sprites_sabrina/pose/frame2.png
        images/sprites_sabrina/pose/frame3.png
        images/sprites_sabrina/pulando/frame1.png
        images/sprites_sabrina/pulando/frame2.png
        images/sprites_sabrina/pulando/frame3.png
        images/sprites_sabrina/pulando/frame4.png

        images/discos/vinil_espresso.png
        images/discos/tears_vinil.png
        images/discos/taste_vinil.png
        images/discos/house_tour_vinil.png
        images/discos/please_vinil.png
        images/discos/juno_vinil.png
        images/discos/feather_vinil.png
        images/discos/manchild_vinil.png

        images/cursor/mao_pixelart.png
        images/cursor/seta_pixelart.png

        font/fonts/stardew-item-font.otf

        musics/espresso.mp3
        musics/tears.mp3
        musics/taste.mp3
        musics/house_tour.mp3
        musics/please.mp3
        musics/Juno.mp3
        musics/feather.mp3
        musics/manchild.mp3
    SOURCES
        gameController.cpp
        gameController.hpp
        player.cpp
        player.hpp
        character.hpp
)

set_target_properties(appsabrina PROPERTIES
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appsabrina
    PRIVATE Qt6::Quick Qt6::Multimedia
)

install(TARGETS appsabrina
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
