---
description: "设置 Ponytail 精简强度级别（lite/full/ultra/off），无参数则查看当前级别"
argument-hint: "[lite|full|ultra|off]"
---

当前 Ponytail 模式为 always apply 的 full 模式。如果你传入参数：

- **lite**: 仅应用核心阶梯决策法（7级梯子），不强制测试要求。只检查：1)需要存在？2)已存在？3)标准库？4)原生功能？5)已有依赖？6)一行？7)最小代码。
- **full** (默认): 应用完整阶梯决策法 + 所有规则 + 测试要求。
- **ultra**: full 模式 + 极端精简，任何超过 50 行的文件都要重新审视是否可以拆分或简化。
- **off**: 暂时关闭 Ponytail 规则，回到标准 AI 模式。

请根据用户传入的参数给出对应的模式切换确认，并说明当前处于什么模式。
