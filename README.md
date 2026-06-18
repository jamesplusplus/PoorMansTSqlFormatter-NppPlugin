# Poor Man's T-SQL Formatter — Notepad++ 插件

[English](README.en.md)

**版本 1.7.0** — 基于上游 [Poor Man's T-SQL Formatter](http://www.architectshack.com/PoorMansTSqlFormatter.ashx) **1.6.16** 精简而来，**仅保留 Notepad++ 插件**相关代码，目标框架为 **.NET Framework 4.8**。

在 Notepad++ 中格式化 T-SQL 脚本：支持整批/多批脚本、可配置缩进与关键字大小写，并对无法识别的语法做容错处理。

## 项目结构

| 目录 / 文件 | 说明 |
|---|---|
| `PoorMansTSqlFormatterNpp.sln` | 解决方案 |
| `PoorMansTSqlFormatterNppPlugin` | Notepad++ 插件（含 DllExport 原生导出） |
| `PoorMansTSqlFormatterLib` | 格式化核心库 |
| `PoorMansTSqlFormatterLibShared` | 核心库共享源码（由 Lib 内联引用） |
| `PoorMansTSqlFormatterPluginShared` | 插件共享 UI / 设置 |
| `packages/DllExport.1.8.1` | DllExport NuGet 包（构建时注入 native export） |

原仓库中的 SSMS 插件、Visual Studio 扩展、命令行工具、Demo、测试项目等已移除。

## 系统要求

### 运行（部署插件）

- **Notepad++ 64 位**（默认按 x64 构建；32 位 N++ 需改用 x86 构建）
- 无需单独安装 .NET：插件为 .NET Framework 4.8 程序集，由 Notepad++ 加载

### 编译

- Visual Studio 2022 Build Tools（或完整 VS 2022），含：
  - **.NET 桌面生成工具**
  - **.NET Framework 4.8 目标包**
  - **MSVC C++ 生成工具**（DllExport 后处理需要 `lib.exe`）  
    安装项：**“使用 C++ 的桌面开发”**，或至少 **MSVC v143 x64/x86 生成工具**
- 首次还原 NuGet 包需网络（`packages/DllExport.1.8.1` 已包含时可离线构建）

> 使用 `--passive` 安装 C++ 工作负载时，需**以管理员身份**运行 Visual Studio Installer，否则会出现退出码 5007。

## 编译

在仓库根目录执行：

```bat
msbuild PoorMansTSqlFormatterNpp.sln /t:Rebuild /p:Configuration=Release /p:Platform=x64
```

**64 位 Notepad++（推荐）输出：**

```
PoorMansTSqlFormatterNppPlugin\bin\x64\Release\PoorMansTSqlFormatterNppPlugin.dll
```

**32 位 Notepad++：**

```bat
msbuild PoorMansTSqlFormatterNpp.sln /t:Rebuild /p:Configuration=Release /p:Platform=x86
```

输出路径：`PoorMansTSqlFormatterNppPlugin\bin\x86\Release\PoorMansTSqlFormatterNppPlugin.dll`

更多细节见 [BUILDING.txt](BUILDING.txt)。

## 安装插件

1. 在 Notepad++ 安装目录下创建文件夹：

   ```
   Notepad++\plugins\PoorMansTSqlFormatterNppPlugin\
   ```

2. 将对应位数的 `PoorMansTSqlFormatterNppPlugin.dll` 复制到该文件夹（**不要**放在 `plugins` 根目录；N++ 按子文件夹加载插件）。

3. 重启 Notepad++。

插件菜单中可使用格式化相关命令；首次使用可在插件设置中调整缩进、关键字大小写等选项。

## 主要依赖

| 组件 | 用途 |
|---|---|
| [DllExport 1.8.1](https://github.com/3F/DllExport) | 将 .NET 方法导出为 N++ 所需的 C 调用约定函数（`isUnicode`、`setInfo` 等） |
| Notepad++ C# 插件模板 | 基于 Robert Giesecke / UFO 等工作 |

.NET 4.8 下已移除原项目对 **LinqBridge** 的依赖。

## 许可证与致谢

本程序及库在 **GNU Affero GPL v3** 下发布：  
<http://www.gnu.org/licenses/agpl.txt>

原作者：**Tao Klerks**  
原项目主页：<http://www.architectshack.com/PoorMansTSqlFormatter.ashx>

本精简版在保留 AGPL 许可的前提下，仅用于 Notepad++ 插件的维护与构建。完整功能说明、已知限制及贡献者名单见上游项目文档与 GitHub Issues。

如有问题，可参考上游项目或本地 [BUILDING.txt](BUILDING.txt) 中的构建说明。
