# Alien Codex Pet v5.2 · 异形桌宠

[English](README.en.md)

让一只小小的生物机械异形陪你写代码、等待任务、移动和休息。Alien Codex Pet 是适用于支持自定义桌宠的 ChatGPT / Codex 桌面客户端的非官方宠物资源包。

<p align="center">
  <img src="previews/animation.gif" width="192" alt="异形桌宠的多种动画状态" />
</p>

## 特性

- 原版 v5.2 异形造型，透明背景，保留全部动画像素。
- V2 图集包含 9 个标准状态、16 个方向姿态，以及独立中立帧。
- macOS 与 Windows 共用同一张图集，各自提供原生安装脚本。
- 可从本地资源安装，无需管理员权限、额外运行时或安装专用插件。
- 安装前检查冲突；显式替换旧版本时自动备份旧文件。

[查看完整动画图集预览](previews/sprite-states.jpg)

## 快速安装

从 [最新 Release](https://github.com/Athena314159/alien-codex-pet/releases/latest) 下载并解压与你系统对应的 ZIP。若首次打开桌宠设置时尚无自定义入口，请在客户端确认宠物功能已经启用。确保已安装支持 **V2 自定义桌宠**的 ChatGPT / Codex 桌面客户端，且账号或工作区允许桌宠。

### macOS

在解压后的目录打开终端，执行：

```sh
sh ./install-macos.sh
```

如果要替换已有的异形安装：

```sh
sh ./install-macos.sh --replace
```

### Windows

在解压后的目录打开 PowerShell，执行：

```powershell
.\install-windows.ps1
```

若 PowerShell 阻止执行从互联网下载的脚本，可检查脚本内容后，仅允许本次进程运行：

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\install-windows.ps1
```

如果要替换已有的异形安装：

```powershell
.\install-windows.ps1 -Replace
```

以上命令使用 Windows 原生 Codex 目录。如果客户端通过 WSL 使用其他 Codex home，请确认客户端实际读取的宠物目录。

### 在客户端启用

1. 打开 ChatGPT / Codex 桌面客户端的 **设置 → 宠物**。
2. 刷新宠物列表，或完全退出并重启客户端。
3. 选择 **Alien Codex Pet v5.2**。
4. 使用客户端的显示桌宠功能或输入 `/pet`。

如果系统启用了减少动态效果，客户端可能仅显示静态画面。

## 手动安装

将仓库中的整个 `alien-codex-pet/` 资源文件夹复制到 Codex home 的 `pets/` 下面。

| 系统 | 默认目的地 |
| --- | --- |
| macOS | `~/.codex/pets/alien-codex-pet/` |
| Windows | `%USERPROFILE%\.codex\pets\alien-codex-pet\` |

若你的环境设置了 `CODEX_HOME`，请使用该实际目录下的 `pets/`。最终结构为：

```text
pets/
└── alien-codex-pet/
    ├── pet.json
    └── spritesheet.png
```

也可以复制下面的桌宠安装深链接到支持该协议的浏览器地址栏，打开客户端安装流程。该方式使用公开仓库的 V2 原始图集。

```text
codex://pets/install?name=Alien%20Codex%20Pet%20v5.2&imageUrl=https%3A%2F%2Fraw.githubusercontent.com%2FAthena314159%2Falien-codex-pet%2Fmain%2Falien-codex-pet%2Fspritesheet.png&spriteVersionNumber=2
```

## 更新与移除

- 同一文件重复安装会直接提示已存在。
- 使用替换参数更新时，旧安装保存在 Codex home 的 `pet-backups/` 下，方便手动恢复。
- 移除前，在客户端切换到其他宠物，再退出客户端。将 `pets/alien-codex-pet/` 目录移走即可移除本地资源。
- 如果客户端已经为本地资源建立了云端宠物，云端记录需要通过客户端自己的宠物管理界面处理。

## 兼容性与排障

| 项目 | 状态 |
| --- | --- |
| macOS 桌面客户端 | 原始 V2 宠物及本地离线入口已在 Mac 上验证显示 |
| macOS 安装脚本 | 本地临时 Codex home 安装测试通过 |
| Windows 桌面客户端 | 使用同一 V2 格式与官方 Windows Codex home 路径，实际 Windows 桌面显示待验证 |
| Windows PowerShell 安装脚本 | PowerShell 7.5.4 跨平台运行测试通过，附 Windows CI 实机安装检查 |
| 不支持 V2 的旧版本 | 需要升级至支持 V2 图集的桌面客户端 |

若宠物未显示，请确认下载的是 V2 资源、实际读取目录正确、客户端允许自定义宠物，并尝试刷新或重启。

部分桌面客户端可能会将本地宠物迁移到云端。网络或同步异常时，缩略图可能反复加载或暂时消失。此故障属于客户端的资源加载或状态同步行为，单独的图集无法控制。仓库安装脚本仅复制宠物资源并备份旧安装。私有数据库修复、账户绑定及云端选择状态均由各客户端自行管理。

## 图集规范

| 参数 | 值 |
| --- | --- |
| 版本 | V2 |
| 编码 | 透明 PNG（RGBA） |
| 尺寸 | 1536 × 2288 px |
| 网格 | 8 列 × 11 行 |
| 单帧 | 192 × 208 px |
| 动画 | 73 个必需帧 + 1 个中立帧 |
| 本地 ID | `alien-codex-pet` |

有关客户端桌宠及安装协议，请参阅 [ChatGPT Pets 官方说明](https://learn.chatgpt.com/docs/pets)、[宠物安装深链接](https://learn.chatgpt.com/docs/app/commands#pets) 和 [Windows 客户端目录说明](https://learn.chatgpt.com/docs/windows/windows-app)。

## 许可证

[MIT](LICENSE) 适用于本仓库维护者有权授权的原创代码、文档和图像内容。此为独立粉丝项目。异形及相关第三方影视角色、名称和标识所涉及的权利归相应权利人所有。本项目与 OpenAI 或相关影视权利方无官方关联。

欢迎提交 Issue、报告兼容性问题或贡献安装与资源改进。
