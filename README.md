# JLC-CLI-Skill

用一次 `doctor` 检查嘉立创 EDA 专业版或 EasyEDA Pro 的 CLI 连接和版本。无需打开工程，检查不会创建或修改设计。

## 安装到 Codex

1. 安装并打开支持 CLI 的专业版桌面客户端。
2. 解压后将含有 `SKILL.md` 的 `jlc-cli-skill` 文件夹放入用户主目录下的 `.agents/skills/`。从 GitHub 下载源码时可将仓库根目录改名为 `jlc-cli-skill`。
3. 在新会话输入「用 $jlc-cli-skill 检查嘉立创 EDA 的 CLI 连接」。

## 在 Windows 单独检查

在技能目录打开 PowerShell，运行以下命令。

```powershell
& ./scripts/check.ps1
```

脚本优先使用运行中的客户端，其次搜索 PATH。若同时安装多个版本，可用 `-EdaPath` 指定目标程序，例如 `& ./scripts/check.ps1 -EdaPath 'D:\EDA\lceda-pro.exe'`。

成功时显示已连接且版本匹配。若失败，请确认客户端已启动，并使用同一安装目录下的程序重试。检查仅覆盖 CLI 通信，不验证具体工程的读写权限。

若 Windows PowerShell 禁止运行脚本，可直接执行以下命令。将示例路径换成实际安装路径，无需更改执行策略。

```powershell
& 'D:\EDA\lceda-pro.exe' doctor | Out-String
```

确认退出码 `$LASTEXITCODE` 为 0，返回的 `ok`、`value.connected`、`value.versionMatch` 均为 `true`。若返回 `value.resultChannel` 为 `false`，结果通道仍不可用。
