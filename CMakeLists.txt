cmake_minimum_required(VERSION 3.21)
project(gladiators)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)

find_package(Qt6 COMPONENTS
        Core
        Gui
        Qml
        Quick
        QuickControls2
        REQUIRED)

qt_standard_project_setup(REQUIRES 6.5)
if (POLICY QTP0004)
    qt_policy(SET QTP0004 NEW)
endif ()

add_executable(gladiators main.cpp
        src/entities/ItemType.h
        src/entities/FightType.h
        src/entities/GladiatorZone.h
        src/entities/Item.cpp
        src/entities/Item.h
        src/entities/Gladiator.cpp
        src/entities/Gladiator.h
        src/entities/Fight.cpp
        src/entities/Fight.h
        src/entities/Turn.cpp
        src/entities/Turn.h
        src/inventory/InventoryService.cpp
        src/inventory/InventoryService.h
        src/shop/ShopService.cpp
        src/shop/ShopService.h
        src/character/CharacterService.cpp
        src/character/CharacterService.h
        src/character/StatType.h
        src/arena/ArenaService.cpp
        src/arena/ArenaService.h
        src/entities/ItemName.h
        src/save/SaveService.cpp
        src/save/SaveService.h
        src/battle/BattleService.cpp
        src/battle/BattleService.h
        src/console/ConsoleGame.cpp
        src/console/ConsoleGame.h
        src/ui/GameController.cpp
        src/ui/GameController.h
)

set_source_files_properties(src/qml/theme/Theme.qml
        PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(gladiators
        URI Gladiators
        VERSION 1.0
        RESOURCE_PREFIX /qt/qml
        QML_FILES
            src/qml/Main.qml
            src/qml/theme/Theme.qml
            src/qml/components/AppTabBar.qml
            src/qml/components/ConfirmDialog.qml
            src/qml/components/FighterAvatar.qml
            src/qml/components/GoldBadge.qml
            src/qml/components/HpBar.qml
            src/qml/components/ItemIcon.qml
            src/qml/components/PrimaryButton.qml
            src/qml/components/SecondaryButton.qml
            src/qml/components/SectionCard.qml
            src/qml/screens/start/StartScreen.qml
            src/qml/screens/start/CreateGladiatorDialog.qml
            src/qml/screens/character/CharacterScreen.qml
            src/qml/screens/character/CharacterSummaryCard.qml
            src/qml/screens/character/CharacterStatsCard.qml
            src/qml/screens/character/StatRow.qml
            src/qml/screens/inventory/InventoryScreen.qml
            src/qml/screens/inventory/BackpackPanel.qml
            src/qml/screens/inventory/InventoryItemTile.qml
            src/qml/screens/inventory/ItemActionBar.qml
            src/qml/screens/inventory/EquippedPanel.qml
            src/qml/screens/inventory/EquippedSlotRow.qml
            src/qml/screens/shop/ShopScreen.qml
            src/qml/screens/shop/ShopTableHeader.qml
            src/qml/screens/shop/ShopItemRow.qml
            src/qml/screens/shop/ShopActionBar.qml
            src/qml/screens/arena/ArenaScreen.qml
            src/qml/screens/arena/ArenaBanner.qml
            src/qml/screens/arena/ArenaOpponentRow.qml
            src/qml/screens/battle/BattleScreen.qml
            src/qml/screens/battle/FighterCard.qml
            src/qml/screens/battle/TurnControlsPanel.qml
            src/qml/screens/battle/ZoneSelector.qml
            src/qml/screens/battle/BattleLogPanel.qml
            src/qml/screens/rating/RatingScreen.qml
            src/qml/screens/rating/RatingRow.qml
)

target_link_libraries(gladiators PRIVATE
        Qt6::Core
        Qt6::Gui
        Qt6::Qml
        Qt6::Quick
        Qt6::QuickControls2
)

if (WIN32 AND NOT DEFINED CMAKE_TOOLCHAIN_FILE)
    set(QT_INSTALL_PATH "${CMAKE_PREFIX_PATH}")
    if (NOT EXISTS "${QT_INSTALL_PATH}/bin")
        set(QT_INSTALL_PATH "${QT_INSTALL_PATH}/..")
        if (NOT EXISTS "${QT_INSTALL_PATH}/bin")
            set(QT_INSTALL_PATH "${QT_INSTALL_PATH}/..")
        endif ()
    endif ()
    if (EXISTS "${QT_INSTALL_PATH}/plugins/platforms/qwindows.dll")
        add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
                COMMAND ${CMAKE_COMMAND} -E make_directory
                "$<TARGET_FILE_DIR:${PROJECT_NAME}>/plugins/platforms/")
        add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
                COMMAND ${CMAKE_COMMAND} -E copy_if_different
                "${QT_INSTALL_PATH}/plugins/platforms/qwindows.dll"
                "$<TARGET_FILE_DIR:${PROJECT_NAME}>/plugins/platforms/")
    endif ()
    foreach (QT_LIB Core Gui Network OpenGL Qml QmlMeta QmlModels QmlWorkerScript Quick QuickControls2 QuickControls2Basic QuickControls2BasicStyleImpl QuickControls2Impl QuickEffects QuickLayouts QuickShapes QuickTemplates2)
        if (EXISTS "${QT_INSTALL_PATH}/bin/Qt6${QT_LIB}.dll")
            add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
                    COMMAND ${CMAKE_COMMAND} -E copy_if_different
                    "${QT_INSTALL_PATH}/bin/Qt6${QT_LIB}.dll"
                    "$<TARGET_FILE_DIR:${PROJECT_NAME}>")
        endif ()
    endforeach ()
    foreach (QML_DIR QtQuick QtQml)
        if (EXISTS "${QT_INSTALL_PATH}/qml/${QML_DIR}")
            add_custom_command(TARGET ${PROJECT_NAME} POST_BUILD
                    COMMAND ${CMAKE_COMMAND} -E copy_directory
                    "${QT_INSTALL_PATH}/qml/${QML_DIR}"
                    "$<TARGET_FILE_DIR:${PROJECT_NAME}>/qml/${QML_DIR}")
        endif ()
    endforeach ()
endif ()
