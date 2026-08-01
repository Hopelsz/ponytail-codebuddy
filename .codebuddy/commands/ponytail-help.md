---
description: "Ponytail 命令快速参考"
---

# /ponytail-help — Ponytail 命令参考

Ponytail 让你的 AI 代理像最懒的资深开发者一样思考。最好的代码是从未写过的代码。

## 可用命令

| 命令 | 功能 |
|------|------|
| `/ponytail [lite\|full\|ultra\|off]` | 设置精简强度级别 |
| `/ponytail-review` | 审查当前 diff 中的过度工程化代码 |
| `/ponytail-audit` | 审计整个仓库的过度工程化问题 |
| `/ponytail-debt` | 收集技术债务，记录简化快捷方式 |
| `/ponytail-gain` | 展示基准测试的节省效果面板 |
| `/ponytail-help` | 显示此帮助信息 |

## 核心原则

在编写任何代码之前，从第一级开始逐级检查，停在第一个可行的方案：

1. 这个功能真的需要存在吗？（YAGNI）
2. 代码库里已经存在了吗？（复用）
3. 标准库能做到吗？（标准库）
4. 原生平台功能能覆盖吗？（原生）
5. 已安装的依赖能解决吗？（已有依赖）
6. 能一行搞定吗？（一行）
7. 实在不行才写：最少可工作的代码

**记住：** "懒惰"意味着高效，而非粗心。安全性、输入验证、错误处理永远不能偷懒。

更多信息：https://github.com/DietrichGebert/ponytail
