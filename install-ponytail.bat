@echo off
chcp 65001 >nul
echo ============================================
echo   Ponytail - 一键安装到 CodeBuddy 项目
echo   让 AI 像最懒的资深开发者一样思考
echo ============================================
echo.

set "PROJECT_DIR=%~1"
if "%PROJECT_DIR%"=="" set "PROJECT_DIR=%CD%"

echo 目标项目: %PROJECT_DIR%
echo.

:: 创建目录
if not exist "%PROJECT_DIR%\.codebuddy\rules" mkdir "%PROJECT_DIR%\.codebuddy\rules"
if not exist "%PROJECT_DIR%\.codebuddy\commands" mkdir "%PROJECT_DIR%\.codebuddy\commands"

:: 下载核心规则文件
echo [1/8] 下载 ponytail 核心规则...
curl -fsSL -o "%PROJECT_DIR%\.codebuddy\rules\ponytail.mdc" "https://raw.githubusercontent.com/DietrichGebert/ponytail/main/AGENTS.md" 2>nul
if %errorlevel% neq 0 (
    echo 警告: 无法从 GitHub 下载，使用本地副本
    copy /Y "%~dp0\.codebuddy\rules\ponytail.mdc" "%PROJECT_DIR%\.codebuddy\rules\ponytail.mdc" 2>nul
)

:: 复制命令文件（从脚本所在目录）
echo [2/8] 安装 /ponytail 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail.md" >nul 2>&1

echo [3/8] 安装 /ponytail-review 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail-review.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail-review.md" >nul 2>&1

echo [4/8] 安装 /ponytail-audit 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail-audit.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail-audit.md" >nul 2>&1

echo [5/8] 安装 /ponytail-debt 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail-debt.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail-debt.md" >nul 2>&1

echo [6/8] 安装 /ponytail-gain 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail-gain.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail-gain.md" >nul 2>&1

echo [7/8] 安装 /ponytail-help 命令...
copy /Y "%~dp0\.codebuddy\commands\ponytail-help.md" "%PROJECT_DIR%\.codebuddy\commands\ponytail-help.md" >nul 2>&1

echo [8/8] 安装 CODEBUDDY.md 和 AGENTS.md...
copy /Y "%~dp0\CODEBUDDY.md" "%PROJECT_DIR%\CODEBUDDY.md" >nul 2>&1
copy /Y "%~dp0\AGENTS.md" "%PROJECT_DIR%\AGENTS.md" >nul 2>&1

echo.
echo ============================================
echo   安装完成！
echo.
echo   可用命令:
echo     /ponytail-help     查看帮助
echo     /ponytail-review   审查过度工程化
echo     /ponytail-audit    全仓库审计
echo     /ponytail-debt     技术债务收集
echo     /ponytail-gain     效果面板
echo ============================================
echo.
echo   提示: 规则在新对话中生效，请重新打开对话
echo.
pause
