@echo off
rem Compile un fichier Python .pyw en executable Windows avec PyInstaller

setlocal

cd /d "%~dp0"

set /p "SCRIPT=Nom du fichier .pyw : "

if not exist "%SCRIPT%" (
    echo.
    echo Erreur : "%SCRIPT%" est introuvable dans ce dossier.
    pause
    exit /b 1
)

for %%F in ("%SCRIPT%") do set "NOM=%%~nF"

echo.
echo Verification de PyInstaller...

python -c "import PyInstaller" >nul 2>&1

if errorlevel 1 (
    echo PyInstaller n'est pas installe.
    echo Installation de PyInstaller...
    python -m pip install pyinstaller

    if errorlevel 1 (
        echo.
        echo Erreur pendant l'installation de PyInstaller.
        pause
        exit /b 1
    )
) else (
    echo PyInstaller est deja installe.
)

echo.
echo Version de PyInstaller utilisee :
python -c "import PyInstaller; print(PyInstaller.__version__)"

echo.
echo Compilation de "%SCRIPT%"...

if exist "icone.ico" (
    python -m PyInstaller --noconfirm --clean --noconsole --onefile ^
        --distpath "." ^
        --icon="icone.ico" ^
        --name "%NOM%" ^
        "%SCRIPT%"
) else (
    python -m PyInstaller --noconfirm --clean --noconsole --onefile ^
        --distpath "." ^
        --name "%NOM%" ^
        "%SCRIPT%"
)

if errorlevel 1 (
    echo.
    echo La compilation a echoue.
    pause
    exit /b 1
)

if exist "build" rmdir /s /q "build"
if exist "%NOM%.spec" del /q "%NOM%.spec"

echo.
echo Termine !
echo "%NOM%.exe" est pret dans :
echo %CD%

pause