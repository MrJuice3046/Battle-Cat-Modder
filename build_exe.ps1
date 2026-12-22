# Builds the release: release\BattleCatsModder.exe, one file, nothing beside it.
# Open build: the code is not obfuscated. Nothing from tools\, work\, output\ or
# any game file is included: only the app code, the preset and data files, and the
# game-file library's data files.
$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$py = ".\.venv\Scripts\python.exe"

# 1. Refuse to package if any source file does not compile or the tests fail.
#    PyInstaller silently leaves out a module it cannot compile.
& $py -m compileall -q modmaker run_modmaker.py
if ($LASTEXITCODE -ne 0) { throw "A source file does not compile. Not packaging." }
& $py -m pytest modmaker\tests -q -p no:cacheprovider
if ($LASTEXITCODE -ne 0) { throw "Unit tests failed. Not packaging." }

# 2. Package. Developer commands (verify_all, signer_check, cli) are left out; the
#    hidden --selftest switch stays because it is how a finished .exe is checked.
$lib = "$PSScriptRoot\vendor\tbcml\src\tbcml"
& $py -m PyInstaller --noconfirm --clean --onefile --windowed `
    --name BattleCatsModder `
    --version-file "$PSScriptRoot\packaging\version_info.txt" `
    --distpath dist --workpath build\pyi --specpath build `
    --add-data "$PSScriptRoot\modmaker\presets;modmaker\presets" `
    --add-data "$PSScriptRoot\modmaker\data\tested_versions.json;modmaker\data" `
    --add-data "$PSScriptRoot\modmaker\data\signer_record.json;modmaker\data" `
    --add-data "$lib\files;engine_files" `
    --collect-submodules modmaker `
    --hidden-import modmaker.selftest `
    --collect-submodules tbcml `
    --collect-all customtkinter `
    --collect-data cloudscraper `
    --exclude-module pytest `
    --exclude-module modmaker.tests `
    --exclude-module modmaker.verify_all `
    --exclude-module modmaker.signer_check `
    --exclude-module modmaker.cli `
    --disable-windowed-traceback `
    run_modmaker.py
if ($LASTEXITCODE -ne 0) { throw "PyInstaller failed" }

# 3. Check the result: every app module is inside, and nothing that must not be.
$warn = "build\pyi\BattleCatsModder\warn-BattleCatsModder.txt"
$invalid = Select-String -Path $warn -Pattern '^invalid module named (modmaker|tbcml)' -ErrorAction SilentlyContinue
if ($invalid) { throw "PyInstaller could not compile: $($invalid.Line -join '; ')" }
$listing = & $py -m PyInstaller.utils.cliutils.archive_viewer -l -r dist\BattleCatsModder.exe 2>&1
$inside = $listing | ForEach-Object { if ($_ -match "'([^']+)'\s*$") { $matches[1] } }
$devOnly = 'modmaker.verify_all', 'modmaker.signer_check', 'modmaker.cli'
$need = & $py -c "import pkgutil, modmaker; print('\n'.join(m.name for m in pkgutil.walk_packages(modmaker.__path__, 'modmaker.') if '.tests' not in m.name))"
$need = $need | Where-Object { $_ -and ($devOnly -notcontains $_) }
$missing = $need | Where-Object { $inside -notcontains $_ }
if ($missing) { throw "Modules missing from the .exe: $($missing -join ', ')" }
foreach ($m in 'tbcml', 'tbcml.io.apk', 'tbcml.game_data.pack', 'tbcml.mods.loader') {
    if ($inside -notcontains $m) { throw "Game-file library module missing from the .exe: $m" }
}
$leaked = $inside | Where-Object { $devOnly -contains $_ -or $_ -match '^modmaker\.tests' }
if ($leaked) { throw "Developer modules ended up in the .exe: $($leaked -join ', ')" }
$forbidden = $inside | Where-Object { $_ -notmatch '^(tbcml|modmaker)\.[a-z_.]+$' -and $_ -match '\.(apk|xapk|apks|pack|keystore)$|android-sdk|apksigner|zipalign|aapt|adb\.exe|InstallPack' }
if ($forbidden) { throw "Forbidden content in the .exe: $($forbidden -join ', ')" }

# 4. Release folder: the .exe and nothing else.
New-Item -ItemType Directory -Force release | Out-Null
Get-ChildItem release -Force | Remove-Item -Recurse -Force
Copy-Item dist\BattleCatsModder.exe release\BattleCatsModder.exe
"Checked: $($need.Count) app modules are inside; no developer modules, game files or Android SDK tools."
Get-Item release\BattleCatsModder.exe | Select-Object FullName, @{n='MB';e={[math]::Round($_.Length/1MB,1)}}
