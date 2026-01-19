@echo off

:: Fecha o FiveM se estiver aberto
taskkill /f /im FiveM.exe >nul 2>&1

:: Caminho base do FiveM
set FIVEM_APP=%LOCALAPPDATA%\FiveM\FiveM.app

:: APAGA LOGS
if exist "%FIVEM_APP%\logs" (
    rd /s /q "%FIVEM_APP%\logs"
)

:: APAGA CRASHES
if exist "%FIVEM_APP%\crashes" (
    rd /s /q "%FIVEM_APP%\crashes"
)

:: LIMPA DATA (MENOS GAME-STORAGE)
if exist "%FIVEM_APP%\data" (
    for /d %%D in ("%FIVEM_APP%\data\*") do (
        if /I not "%%~nxD"=="game-storage" (
            rd /s /q "%%D"
        )
    )
)

:: Fecha automaticamente
exit
