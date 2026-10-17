# hyprland-dotfiles

[English](README.md) | **简体中文**

个人 Hyprland 配置（[caelestia](https://github.com/caelestia-dots/caelestia) 风格，Lua 写法）。
入口是 `hyprland.lua`，其余按功能拆在 `hyprland/` 目录下，可调参数集中在 `variables.lua`。

改完执行 `hyprctl reload` 生效。

![screenshot](assets/screenshot.png)

## 依赖

- 支持 Lua 配置的 Hyprland（本配置在 0.56 上开发）
- [caelestia](https://github.com/caelestia-dots/caelestia) —— 启动器、侧边栏、会话菜单、剪贴板 / emoji 选择器、
  截图 / 录屏、亮度、媒体键和特殊工作区开关，都是它的 shell 和 `caelestia` CLI 提供的
- 键位里用到的应用：`kitty`、`zen-beta`、`neovide`、`nautilus`、`pavucontrol`
- 辅助工具：`fuzzel`、`hyprpicker`、`cliphist`、`ydotool`、`wpctl`（wireplumber）、`fcitx5`、`trash-empty`
- 外观相关：`JetBrains Mono NF`（groupbar 字体）、`Bibata-Modern-Classic` 光标、`QT_QPA_PLATFORMTHEME=qtengine`

## 安装

本仓库只包含 `~/.config/hypr` 这一部分；shell 的配置（`hypr-vars.lua`、`hypr-user.lua`、`shell.json`、
`monitors/`）在 `~/.config/caelestia` 下，由 caelestia 自己提供。

```sh
git clone https://github.com/mopht/hyprland-dotfiles.git ~/.config/hypr
```

如果 `~/.config/hypr` 已经存在，就先 clone 到别处再把文件拷过去。然后把默认值改成适合你机器的，再重载：

1. `variables.lua` —— 应用、间隙、模糊、键位组合（也可以在 `~/.config/caelestia/hypr-vars.lua` 里覆盖单个键）
2. `hyprland.lua` —— `hl.monitor`（输出名 / 模式 / 缩放）
3. `hyprland/execs.lua` —— 开机要执行的命令
4. `hyprctl reload`

## 目录结构

```
~/.config/hypr/
├── hyprland.lua          # 入口：路径、用户变量、模块加载、显示器
├── variables.lua         # 所有可调参数（间隙 / 模糊 / 圆角 / 按键 …）
├── hyprland/
│   ├── env.lua           # 环境变量
│   ├── general.lua       # 布局、间隙、边框（当前是 scrolling 布局）
│   ├── input.lua         # 键盘、触摸板
│   ├── misc.lua          # 杂项
│   ├── animations.lua    # 动画曲线与时长
│   ├── decoration.lua    # 模糊 / 阴影 / 圆角
│   ├── group.lua         # 窗口组（groupbar）配色
│   ├── rules.lua         # 窗口 / 工作区 / 图层规则
│   ├── gestures.lua      # 触摸板手势
│   ├── execs.lua         # 开机命令 + 窗口尺寸监听
│   └── keybinds.lua      # 所有按键绑定
├── scheme/
│   ├── current.lua       # 当前配色（缺失时回退到 default.lua）
│   └── default.lua       # 默认配色
└── utils/
    ├── functions.lua     # 工具函数：工作区跳转、窗口缩放、特殊工作区 toggle
    └── json.lua          # rxi/json.lua

~/.config/caelestia/
├── hypr-vars.lua         # 覆盖 variables.lua 里的同名项（自己的改动写这儿）
├── hypr-user.lua         # 任意 Lua 覆盖，最后加载，能覆盖一切
├── shell.json            # caelestia shell 设置
└── monitors/<输出名>/     # 按显示器保存的 shell 布局
```

## 改哪里

| 想改什么 | 改哪里 |
| --- | --- |
| 间隙 / 透明度 / 圆角 / 模糊 / 阴影 / 光标 | `variables.lua` 或 `caelestia/hypr-vars.lua` |
| 按键功能 | `hyprland/keybinds.lua` |
| 按键组合 | `variables.lua` 里的 `kb*` 项 |
| 动画 | `hyprland/animations.lua` |
| 显示器分辨率 / 刷新率 | `hyprland.lua` 里的 `hl.monitor` |
| 开机启动项 | `hyprland/execs.lua` |
| 窗口规则（浮动、特殊工作区、圆角…） | `hyprland/rules.lua` |
| 配色 | `scheme/current.lua` |

加载顺序：`hyprland.lua` → `hyprland/*.lua`（`keybinds` 最后加载，后面的绑定会覆盖前面的）→ `caelestia/hypr-user.lua`。

## 快捷键

### 应用

| 按键 | 功能 |
| --- | --- |
| `SUPER + SUPER_L` | 启动器（caelestia） |
| `SUPER + Q` | 终端（kitty） |
| `SUPER + W` | 浏览器（zen-beta） |
| `SUPER + E` | 文件管理器（nautilus） |
| `SUPER + P` | 编辑器（neovide），见「说明」 |
| `CTRL + ALT + V` | 音量控制（pavucontrol） |
| `SUPER + V` / `SUPER + ALT + V` | 剪贴板 / 剪贴板（删除模式） |
| `SUPER + Period` | emoji 选择器 |
| `CTRL + SHIFT + ALT + V` | 直接键入剪贴板第一条 |
| `CTRL + ALT + Delete` | 会话菜单（caelestia session） |
| `SUPER + N` | 侧边栏 |
| `SUPER + K` | ~~面板 caelestia:showall~~（已让给方向聚焦，见「说明」） |

### 窗口

| 按键 | 功能 |
| --- | --- |
| `SUPER + H/J/K/L`、`SUPER + 方向键` | 方向聚焦 |
| `SUPER + SHIFT + 方向键` | 方向移动窗口 |
| `SUPER + -` / `SUPER + =` | 横向缩小 / 放大窗口 |
| `SUPER + SHIFT + -` / `SUPER + SHIFT + =` | 纵向缩小 / 放大窗口 |
| `SUPER + ALT + 方向键` | 同上，方向键版本 |
| `SUPER + Z` / `SUPER + 左键拖动` | 鼠标拖动窗口 |
| `SUPER + X` / `SUPER + 右键拖动` | 鼠标缩放窗口 |
| `SUPER + D` | 全屏 |
| `SUPER + F` | 最大化（带边框全屏） |
| `SUPER + ALT + Space` | 切换浮动 |
| `SUPER + C` | 关闭窗口 |
| `SUPER + ALT + Backslash` | 画中画（浮到右下角并固定） |
| `CTRL + SUPER + Backslash` | 窗口居中 |
| `CTRL + SUPER + ALT + Backslash` | 缩放到屏幕 55% × 70% |

### 布局（scrolling / dwindle）

| 按键 | 功能 |
| --- | --- |
| `SUPER + SHIFT + H/J/K/L` | scrolling 布局下调整窗口位置：H/L 与左右相邻列交换，K/J 相对前一列 / 后一列移动（dwindle 下不生效） |
| `SUPER + Backslash` | scrolling / dwindle 布局切换 |

HJKL 走的是布局消息：`hl.dsp.layout("swapcol l")` / `hl.dsp.layout("swapcol r")`，以及
`hl.dsp.layout("consume_or_expel prev")` / `hl.dsp.layout("consume_or_expel next")`。
布局切换用 `hl.config({ general = { layout = ... } })`，切换后会弹一个 `notify-send` 提示显示新的布局名；
`hyprland/general.lua` 里默认是 `scrolling`，而且切换只在运行时有效，`hyprctl reload` 后会回到 scrolling。

### 工作区

| 按键 | 功能 |
| --- | --- |
| `SUPER + 1..9,0` | 切换到工作区 1..10 |
| `SUPER + ALT + 1..9,0` | 把窗口移到工作区 1..10 |
| `CTRL + SUPER + 1..9,0` | 跳到第 N 组工作区的同一行 |
| `CTRL + SUPER + ALT + 1..9,0` | 把窗口移到第 N 组工作区 |
| `CTRL + SUPER + Left` / `Right` | 上 / 下一个工作区 |
| `SUPER + PageUp/PageDown`、`SUPER + 滚轮` | 上 / 下一个工作区 |
| `SUPER + ALT + PageUp/PageDown`、`SUPER + ALT + 滚轮` | 把窗口移到上 / 下个工作区 |
| `CTRL + SUPER + SHIFT + Left` / `Right` | 把窗口移到上 / 下个工作区 |

### 窗口组

| 按键 | 功能 |
| --- | --- |
| `ALT + TAB` | 组内下一个窗口 |
| `SHIFT + ALT + TAB` | 组内上一个窗口 |
| `CTRL + ALT + TAB` / `CTRL + SHIFT + ALT + TAB` | 下一个 / 上一个组 |
| `SUPER + ,` | 切换（创建 / 取消）组 |
| `SUPER + U` | 把窗口移出组 |
| `SUPER + SHIFT + ,` | 锁定当前组 |

### 特殊工作区

| 按键 | 功能 |
| --- | --- |
| `SUPER + S` | 切换 `special` |
| `CTRL + SHIFT + Escape` | 系统监视器（btop） |
| `SUPER + M` | 音乐（spotify 等） |
| `SUPER + B` | 通讯（discord / whatsapp） |
| `SUPER + R` | 待办（Todoist） |
| `CTRL + SUPER + SHIFT + Up` / `SUPER + ALT + S` | 把窗口移到 `special` |
| `CTRL + SUPER + SHIFT + Down` | 把窗口移回普通工作区 |

### 媒体 / 音量 / 亮度

| 按键 | 功能 |
| --- | --- |
| `XF86AudioPlay` / `XF86AudioPause` / `CTRL + SUPER + Space` | 播放 / 暂停 |
| `XF86AudioNext` / `CTRL + SUPER + =` | 下一曲 |
| `XF86AudioPrev` / `CTRL + SUPER + -` | 上一曲 |
| `XF86AudioStop` | 停止 |
| `XF86AudioRaiseVolume` / `XF86AudioLowerVolume` | 音量 ±2 |
| `XF86AudioMute` / `SUPER + SHIFT + M` | 静音 |
| `XF86AudioMicMute` | 麦克风静音 |
| `XF86MonBrightnessUp` / `XF86MonBrightnessDown` | 亮度 |

### 截图 / 录屏 / 系统

| 按键 | 功能 |
| --- | --- |
| `Print` | 截图（caelestia screenshot） |
| `SUPER + SHIFT + S` / `SUPER + SHIFT + ALT + S` | 冻结截图 / 截图 |
| `SUPER + ALT + R` / `CTRL + ALT + R` / `SUPER + SHIFT + ALT + R` | 录屏（选区 / 全屏 / 重录） |
| `SUPER + SHIFT + C` | 取色（hyprpicker） |
| `SUPER + SHIFT + ALT + L` | 锁屏 |
| `SUPER + ALT + L` | 重启 shell 并锁屏 |
| `SUPER + CTRL + L` | 睡眠 |
| `CTRL + ALT + C` | 清除通知 |
| `CTRL + SUPER + SHIFT + R` / `CTRL + SUPER + ALT + R` | 结束 / 重启 caelestia shell |
| `SUPER + ALT + F12` | 测试通知 |

### 触摸板手势

| 手势 | 功能 |
| --- | --- |
| 四指左右滑动 | 切换工作区 |
| 三指上滑 | 显示 `special` 工作区 |
| 三指下滑 | 切换特殊工作区（`caelestia toggle specialws`） |
| 四指下滑 | 睡眠 |

## 说明

- `SUPER + P` 是编辑器（`neovide`），窗口 pin 没有绑定；想要的话加一行
  `hl.bind("SUPER + ALT + P", hl.dsp.window.pin())`。
- `SUPER + K` 是「向上聚焦」（vim 风格），所以 caelestia 的 `showall` 面板没有绑定——那行绑定在
  `keybinds.lua` 里注释掉了，`variables.lua` 里还留着 `kbShowPanels`。
- 锁屏是 `SUPER + SHIFT + ALT + L`，睡眠是 `SUPER + CTRL + L`。
- 相对缩放（`SUPER + -`、`SUPER + =` 等）走 `utils/functions.lua`，尺寸在按键时才计算，不是配置加载时。
- 布局切换只在运行时有效：重载后会回到 `hyprland/general.lua` 里设置的 `scrolling`。
- `~/.config/caelestia/hypr-user.lua` 由 `hyprland.lua` 最后 require，可以覆盖任何东西。

## 致谢

- [caelestia](https://github.com/caelestia-dots/caelestia) —— 这份配置是从它的 Hyprland 配置改出来的，
  而且大部分键位最终都是跟它的 shell（`caelestia` / quickshell）打交道。
- [rxi/json.lua](https://github.com/rxi/json.lua) —— 以 `utils/json.lua` 的形式内置（MIT）。
- `scheme/` 由 caelestia 根据当前壁纸生成。
