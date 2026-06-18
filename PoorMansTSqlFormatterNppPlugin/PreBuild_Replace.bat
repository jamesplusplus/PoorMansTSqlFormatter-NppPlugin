@echo off
REM Inject ISqlSettings into generated settings class (replaces legacy fart.exe step)
set "TARGET=%~2Properties\Settings.Designer.cs"
if not exist "%TARGET%" exit /b 0
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
  "$p='%TARGET%'; $c=[IO.File]::ReadAllText($p); $n=$c.Replace('global::System.Configuration.ApplicationSettingsBase {','global::System.Configuration.ApplicationSettingsBase, PoorMansTSqlFormatterPluginShared.ISqlSettings {'); if ($c -ne $n) { [IO.File]::WriteAllText($p,$n) }"
exit /b 0
