---
name: jlc-cli-skill
description: 用官方 CLI 检查嘉立创 EDA 专业版或 EasyEDA Pro 桌面客户端是否已连接、版本是否匹配。适用于首次接入、验证连接和排查连接失败。
---

# 验证 CLI 接入

直接检查，无需选择示例或打开工程。只运行连接诊断，不创建、读取或修改设计，不画板，不切换模式，不关闭用户窗口。

- Windows 下在本技能目录运行 `& ./scripts/check.ps1`。用户已指定程序路径时加 `-EdaPath '完整路径'`。找不到程序时先定位本机安装位置，仍找不到才询问用户。
- 其他系统或脚本不可用时，用对应的 `lceda-pro` 或 `easyeda-pro` 可执行文件运行 `doctor`。检查退出码为 0、JSON 中 `ok`、`value.connected` 和 `value.versionMatch` 均为布尔值 true，且 `value.resultChannel` 未明确为 false。空输出或缺少必要字段均不能确认成功。

成功后只回复一句连接结果，随即结束。失败时仅说明原因和下一步。未连接时打开对应客户端再检查，版本不匹配时改用同一安装目录的程序。仅在诊断命令不受支持时查看本机 `--help`。不要用工程操作验证连接。
