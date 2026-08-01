# Ponytail for CodeBuddy

将 [Ponytail](https://github.com/DietrichGebert/ponytail) 集成到腾讯云 CodeBuddy IDE，让你的 AI 编程助手像团队里最懒的资深开发者一样思考。

> 最好的代码是你从未写过的代码。— Ponytail

## 效果数据

| 指标 | 预期效果 |
|------|----------|
| 代码行数 | **-54%**（最高可达 -94%） |
| Token 消耗 | **-22%** |
| 成本 | **-20%** |
| 时间 | **-27%** |
| 安全性 | **100%** 保留 |

## 快速开始

### 方式一：通过 IDE 界面（推荐，跨设备同步）

1. 打开 CodeBuddy IDE → **设置 → Rules**
2. 点击 **创建规则 → 用户规则**
3. 名称填写 `ponytail`，类型选择 `Always`
4. 将 `.codebuddy/rules/ponytail.mdc` 的内容粘贴进去
5. 保存，**新对话**中自动生效

### 方式二：一键安装脚本

```bash
# 安装到当前目录
install-ponytail.bat

# 安装到指定项目
install-ponytail.bat D:\my-project
```

### 方式三：手动复制

```bash
# 复制规则文件
copy .codebuddy\rules\ponytail.mdc 你的项目\.codebuddy\rules\

# 复制命令文件
xcopy .codebuddy\commands\ 你的项目\.codebuddy\commands\ /E

# 复制项目入口文件
copy CODEBUDDY.md 你的项目\
copy AGENTS.md 你的项目\
```

## 核心原理：阶梯决策法

AI 在写代码之前，从第一级开始逐级检查，停在第一个可行的方案：

| 优先级 | 判断逻辑 |
|--------|----------|
| 1 | 这个功能真的需要存在吗？→ 不需要就跳过（YAGNI） |
| 2 | 代码库里已经有了？→ 复用，别重写 |
| 3 | 标准库能做到？→ 用它 |
| 4 | 原生平台功能？→ 用它 |
| 5 | 已安装的依赖？→ 用它 |
| 6 | 一行代码搞定？→ 就一行 |
| 7 | 实在不行：写最少能工作的代码 |

**"懒惰"意味着高效，而非粗心。** 安全性、输入验证、错误处理永远不能偷懒。

## 可用命令

| 命令 | 功能 |
|------|------|
| `/ponytail [lite\|full\|ultra\|off]` | 设置精简强度级别 |
| `/ponytail-review` | 审查当前 diff 中的过度工程化代码 |
| `/ponytail-audit` | 审计整个仓库的过度工程化问题 |
| `/ponytail-debt` | 收集技术债务 |
| `/ponytail-gain` | 展示节省效果面板 |
| `/ponytail-help` | 命令快速参考 |

## 文件说明

```
ponytail-codebuddy/
├── .codebuddy/
│   ├── rules/
│   │   └── ponytail.mdc        # 核心规则文件（alwaysApply）
│   └── commands/
│       ├── ponytail.md          # /ponytail 命令
│       ├── ponytail-review.md   # /ponytail-review 命令
│       ├── ponytail-audit.md    # /ponytail-audit 命令
│       ├── ponytail-debt.md     # /ponytail-debt 命令
│       ├── ponytail-gain.md     # /ponytail-gain 命令
│       └── ponytail-help.md     # /ponytail-help 命令
├── CODEBUDDY.md                # CodeBuddy 项目入口
├── AGENTS.md                   # 通用 Agent 兼容
├── install-ponytail.bat        # Windows 一键安装脚本
├── .gitignore
└── README.md
```

## 感谢

- [Ponytail](https://github.com/DietrichGebert/ponytail) - 原始项目，MIT 协议
- [CodeBuddy](https://www.codebuddy.ai) - 腾讯云 AI 代码编辑器
