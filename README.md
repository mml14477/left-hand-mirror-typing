# 左手镜像打字 · Left-Hand Mirror Typing

只用左手，也能打完整键盘。按住空格，左手按键变成右半边键盘的镜像；松开空格，左手还是原来的左手。

为中文拼音打字优化：点按空格选词、Ctrl+空格切输入法 都不受影响。

> **致谢与出处**：镜像打字这个方法不是我发明的。它叫 **Half-QWERTY**，由 **Edgar Matias、I. Scott MacKenzie 与 William Buxton** 于 1993 年在人机交互会议 INTERCHI '93 上提出（论文《Half-QWERTY: A One-handed Keyboard Facilitating Skill Transfer From QWERTY》），1996 年又有详细研究发表。我只是把这个方法改成了适合中文拼音打字的版本：处理了点按空格选词、Ctrl+空格切输入法、空格+Caps 回车这些中文输入场景的问题，并写成 AutoHotkey 脚本分享出来。方法的功劳归原作者。

## 适合谁

- 右手要拿鼠标，左手打字的人
- 右手受伤或不方便，暂时只能用左手的人
- 想单手打字、解放右手的人

## 怎么用

1. 安装 [AutoHotkey v2](https://www.autohotkey.com/)（免费）
2. 下载 `mirror-typing.ahk`
3. 双击运行
4. 打开记事本试试：按住空格+B 打出 n，按住空格+E 打出 i
## 键位对照

按住空格时，左手按键输出镜像字符：

| 左手按 | 输出 | 左手按 | 输出 |
|---|---|---|---|
| 1 | 0 | Q | P |
| 2 | 9 | W | O |
| 3 | 8 | E | I |
| 4 | 7 | R | U |
| 5 | 6 | T | Y |
| A | ; | Z | / |
| S | L | X | . |
| D | K | C | , |
| F | J | V | M |
| G | H | B | N |


- **点按空格**：还是普通空格，拼音选词不受影响
- **Ctrl+空格**：放行，切换中英文输入法照常
- **空格+Tab**：退格
- **空格+Caps**：回车
- **单独点 Caps**：切换大小写，不受影响
- **Ctrl+Alt+空格**：暂停 / 启动

## 原理

这是 Half-QWERTY 镜像打字法（Matias、MacKenzie 与 Buxton，1993）的中文拼音适配版。左手手指不用学新位置，原来右手打的键，镜像到左手对应的手指上，拼音肌肉记忆直接复用。

## 开机自启

按 Win+R，输入 `shell:startup` 回车，把 `mirror-typing.ahk` 的快捷方式放进打开的文件夹。

## 反馈

用着有问题或有想法，欢迎提 Issue。也欢迎分享你的使用场景。

## 支持作者

如果这个小工具帮到了你，可以请作者喝杯奶茶 🧋
（打赏链接待补充）

## 许可

MIT License，可自由使用、修改、分享。
