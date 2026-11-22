-- All tunables used by the other modules; edit this file directly, or override
-- individual keys in ~/.config/caelestia/hypr-vars.lua (that file wins).

local scheme = require("scheme.current")

return {
    terminal                   = "kitty",
    browser                    = "zen-beta",
    editor                     = "neovide",
    fileExplorer               = "nautilus",
    audioSettings              = "pavucontrol",

    touchpadDisableTyping      = true,
    touchpadScrollFactor       = 0.3,
    gestureFingers             = 3,
    workspaceSwipeFingers      = 4,
    gestureFingersMore         = 4,

    blurEnabled                = true,
    blurSpecialWs              = false,
    blurPopups                 = true,
    blurInputMethods           = true,
    blurSize                   = 4,
    blurPasses                 = 3,
    blurXray                   = false,
    blurNoise                  = 0.02,

    shadowEnabled              = true,
    shadowRange                = 15,
    shadowRenderPower          = 4,
    shadowColour               = "rgba(" .. scheme.inversePrimary .. "10)",

    workspaceGaps              = 20,
    windowGapsIn               = 5,
    windowGapsOut              = 10,
    singleWindowGapsOut        = 20,

    windowOpacity              = 1,
    windowRounding             = 14,
    windowBorderSize           = 1,
    activeWindowBorderColour   = "rgba(" .. scheme.primary .. "e6)",
    inactiveWindowBorderColour = "rgba(" .. scheme.onSurfaceVariant .. "11)",

    volumeStep                 = 2,
    volumeMax                  = 100,
    cursorTheme                = "Bibata-Modern-Classic",
    cursorSize                 = 24,
    sleepGestureCmd            = "systemctl suspend",

    kbMoveWinToWs              = "SUPER + ALT",
    kbMoveWinToWsGroup         = "CTRL + SUPER + ALT",
    kbGoToWs                   = "SUPER",
    kbGoToWsGroup              = "CTRL + SUPER",
    kbNextWs                   = "CTRL + SUPER + Right",
    kbPrevWs                   = "CTRL + SUPER + Left",

    kbWindowGroupCycleNext     = "ALT + TAB",
    kbWindowGroupCyclePrev     = "SHIFT + ALT + TAB",
    kbUngroup                  = "SUPER + U",
    kbToggleGroup              = "SUPER + Comma",

    kbMoveWindow               = "SUPER + Z",
    kbResizeWindow             = "SUPER + X",
    kbWindowPip                = "SUPER + ALT + backslash",
    kbPinWindow                = "SUPER + P", -- unused: SUPER + P is bound to the editor
    kbWindowFullscreen         = "SUPER + D",
    kbWindowBorderedFullscreen = "SUPER + F",
    kbToggleWindowFloating     = "SUPER + ALT + space",
    kbCloseWindow              = "SUPER + C",

    kbScrollingMoveWin         = "SUPER + SHIFT",
    kbToggleLayout             = "SUPER + Backslash",

    kbSpecialWs                = "SUPER + S",
    kbSystemMonitorWs          = "CTRL + SHIFT + Escape",
    kbMusicWs                  = "SUPER + M",
    kbCommunicationWs          = "SUPER + B",
    kbTodoWs                   = "SUPER + R",

    kbTerminal                 = "SUPER + Q",
    kbBrowser                  = "SUPER + W",
    kbEditor                   = "SUPER + P",
    kbFileExplorer             = "SUPER + E",

    kbSession                  = "CTRL + ALT + Delete",
    kbShowSidebar              = "SUPER + N",
    kbClearNotifs              = "CTRL + ALT + C",
    kbShowPanels               = "SUPER + K", -- unused: SUPER + K is bound to focus up
    kbLock                     = "SUPER + SHIFT + ALT + L",
    kbRestoreLock              = "SUPER + ALT + L",
}
