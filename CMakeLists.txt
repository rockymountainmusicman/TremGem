cmake_minimum_required(VERSION 3.22)
project(TremGem VERSION 1.0.1 LANGUAGES C CXX)
set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

include(FetchContent)
FetchContent_Declare(JUCE
    GIT_REPOSITORY https://github.com/juce-framework/JUCE.git
    GIT_TAG 8.0.12)
FetchContent_MakeAvailable(JUCE)

set(TG_ICON_ARGS "")
if(EXISTS "${CMAKE_CURRENT_SOURCE_DIR}/icon.png")
    set(TG_ICON_ARGS ICON_BIG "${CMAKE_CURRENT_SOURCE_DIR}/icon.png" ICON_SMALL "${CMAKE_CURRENT_SOURCE_DIR}/icons/icon-small.png")
endif()

juce_add_plugin(TremGem
    PRODUCT_NAME "TremGem"
    BUNDLE_ID com.ufxaudio.tremgem
    MICROPHONE_PERMISSION_ENABLED TRUE
    MICROPHONE_PERMISSION_TEXT "TremGem needs your audio input to process it."
    COMPANY_NAME "Umberfield Audio"
    PLUGIN_MANUFACTURER_CODE Spka
    PLUGIN_CODE Tgm1
    FORMATS Standalone VST3 AU
    IS_SYNTH FALSE
    NEEDS_MIDI_INPUT FALSE
    NEEDS_MIDI_OUTPUT FALSE
    VST3_CATEGORIES Fx Modulation
    COPY_PLUGIN_AFTER_BUILD FALSE
    ${TG_ICON_ARGS})

# JUCE has just made an .ico or .icns from the PNGs. Use the hand-drawn ones instead: they have a simpler drawing for the
# smallest sizes.
get_target_property(APP_ICON_FILE TremGem JUCE_ICON_FILE)
if(APP_ICON_FILE)
    get_filename_component(APP_ICON_EXT "${APP_ICON_FILE}" EXT)
    configure_file("${CMAKE_CURRENT_SOURCE_DIR}/icons/icon${APP_ICON_EXT}" "${APP_ICON_FILE}" COPYONLY)
endif()

target_sources(TremGem PRIVATE PluginProcessor.cpp PluginEditor.cpp)

target_compile_definitions(TremGem PUBLIC
    JUCE_WEB_BROWSER=0
    JUCE_USE_CURL=0
    JUCE_VST3_CAN_REPLACE_VST2=0
    JUCE_DISPLAY_SPLASH_SCREEN=0
    JUCE_STRICT_REFCOUNTEDPOINTER=1)

# ASIO drivers in the Windows standalone app. JUCE has shipped the ASIO headers since 8.0.11, so no SDK folder is needed here.
if(WIN32)
    target_compile_definitions(TremGem PUBLIC JUCE_ASIO=1)
endif()

# the standalone program's own window: maximize button, and a corner grip that stops at the edges of the screen
target_sources(TremGem_Standalone PRIVATE StandaloneApp.cpp)
target_compile_definitions(TremGem_Standalone PRIVATE JUCE_USE_CUSTOM_PLUGIN_STANDALONE_APP=1)

target_link_libraries(TremGem PRIVATE
    juce::juce_audio_utils
    juce::juce_dsp
    PUBLIC
    juce::juce_recommended_config_flags
    juce::juce_recommended_lto_flags)
