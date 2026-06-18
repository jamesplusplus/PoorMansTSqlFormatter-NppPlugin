# Poor Man's T-SQL Formatter — Notepad++ Plugin

[中文说明](README.md)

**Version 1.7.0** — A trimmed fork of upstream [Poor Man's T-SQL Formatter](http://www.architectshack.com/PoorMansTSqlFormatter.ashx) **1.6.16**, containing **only the Notepad++ plugin** and targeting **.NET Framework 4.8**.

Format T-SQL scripts inside Notepad++: supports full batches and multi-batch scripts, configurable indentation and keyword casing, and tolerant handling of unrecognized syntax.

## Project layout

| Path | Description |
|---|---|
| `PoorMansTSqlFormatterNpp.sln` | Solution file |
| `PoorMansTSqlFormatterNppPlugin` | Notepad++ plugin (DllExport native exports) |
| `PoorMansTSqlFormatterLib` | Formatting core library |
| `PoorMansTSqlFormatterLibShared` | Shared library sources (compiled inline by Lib) |
| `PoorMansTSqlFormatterPluginShared` | Shared plugin UI / settings |
| `packages/DllExport.1.8.1` | DllExport NuGet package (injects native exports at build time) |

Removed from the upstream repo: SSMS add-in, Visual Studio extension, command-line tool, demo app, test projects, and related tooling.

## Requirements

### Runtime (deploying the plugin)

- **64-bit Notepad++** (default build is x64; use an x86 build for 32-bit Notepad++)
- No separate .NET install required: the plugin is a .NET Framework 4.8 assembly loaded by Notepad++

### Build

- Visual Studio 2022 Build Tools (or full VS 2022) with:
  - **.NET desktop build tools**
  - **.NET Framework 4.8 targeting pack**
  - **MSVC C++ build tools** (DllExport post-processing requires `lib.exe`)  
    Install **Desktop development with C++**, or at minimum **MSVC v143 x64/x86 build tools**
- Network access for first-time NuGet restore (offline builds work if `packages/DllExport.1.8.1` is already present)

> When installing the C++ workload with `--passive`, run Visual Studio Installer **as Administrator**; otherwise you may get exit code 5007.

## Build

From the repository root:

```bat
msbuild PoorMansTSqlFormatterNpp.sln /t:Rebuild /p:Configuration=Release /p:Platform=x64
```

**Output for 64-bit Notepad++ (recommended):**

```
PoorMansTSqlFormatterNppPlugin\bin\x64\Release\PoorMansTSqlFormatterNppPlugin.dll
```

**For 32-bit Notepad++:**

```bat
msbuild PoorMansTSqlFormatterNpp.sln /t:Rebuild /p:Configuration=Release /p:Platform=x86
```

Output: `PoorMansTSqlFormatterNppPlugin\bin\x86\Release\PoorMansTSqlFormatterNppPlugin.dll`

See [BUILDING.txt](BUILDING.txt) for additional build notes.

## Install the plugin

1. Create a folder under your Notepad++ install directory:

   ```
   Notepad++\plugins\PoorMansTSqlFormatterNppPlugin\
   ```

2. Copy the matching-bitness `PoorMansTSqlFormatterNppPlugin.dll` into that folder (**not** directly under `plugins`; Notepad++ loads one plugin per subfolder).

3. Restart Notepad++.

Use the plugin menu for formatting commands. On first use, open the plugin settings to adjust indentation, keyword casing, and other options.

## Key dependencies

| Component | Purpose |
|---|---|
| [DllExport 1.8.1](https://github.com/3F/DllExport) | Exports .NET methods as cdecl functions required by Notepad++ (`isUnicode`, `setInfo`, etc.) |
| Notepad++ C# plugin template | Based on work by Robert Giesecke, UFO, and others |

The **LinqBridge** dependency from the original project has been removed for .NET 4.8.

## License and credits

This program and library are released under the **GNU Affero GPL v3**:  
<http://www.gnu.org/licenses/agpl.txt>

Original author: **Tao Klerks**  
Upstream homepage: <http://www.architectshack.com/PoorMansTSqlFormatter.ashx>

This trimmed tree is maintained for building and shipping the Notepad++ plugin under the same AGPL license. For full feature documentation, known limitations, and contributor lists, see the upstream project and its GitHub issues.

For build troubleshooting, see [BUILDING.txt](BUILDING.txt) or the upstream project.
