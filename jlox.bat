@echo off
set BUILD_DIR=build

if "%1"=="build" goto build
if "%1"=="clean" goto clean
if "%1"=="test" goto test
if "%1"=="test-all" goto test-all
if "%1"=="test-folder" goto test-folder
if "%1"=="" goto run
goto run

:build
echo Building jlox...
if exist %BUILD_DIR% rmdir /s /q %BUILD_DIR%
mkdir %BUILD_DIR%\java
echo Generating AST...
javac -d %BUILD_DIR%\java java\com\craftinginterpreters\tool\GenerateAst.java
java -cp %BUILD_DIR%\java com.craftinginterpreters.tool.GenerateAst java\com\craftinginterpreters\lox
echo Compiling jlox...
javac -d %BUILD_DIR%\java java\com\craftinginterpreters\lox\*.java
echo Done!
goto end

:run
if not exist %BUILD_DIR%\java (
    echo jlox not built. Building first...
    call :build
)
java -cp %BUILD_DIR%\java com.craftinginterpreters.lox.Lox %*
goto end

:test
if not exist %BUILD_DIR%\java (
    echo jlox not built. Building first...
    call :build
)
if "%2"=="" (
    echo Usage: jlox test ^<test_file.lox^>
    echo Example: jlox test test\empty_file.lox
    goto end
)
java -cp %BUILD_DIR%\java com.craftinginterpreters.lox.Lox %2
goto end

:test-all
if not exist %BUILD_DIR%\java (
    echo jlox not built. Building first...
    call :build
)
echo Running all tests...
powershell -ExecutionPolicy Bypass -Command "& '%CD%\run_tests.ps1' -All"
goto end

:test-folder
if not exist %BUILD_DIR%\java (
    echo jlox not built. Building first...
    call :build
)
if "%2"=="" (
    echo Usage: jlox test-folder ^<folder_name^>
    goto end
)
powershell -ExecutionPolicy Bypass -Command "& '%CD%\run_tests.ps1' -Folder '%2'"
goto end

:clean
if exist %BUILD_DIR% rmdir /s /q %BUILD_DIR%
if exist com rmdir /s /q com
echo Cleaned
goto end

:end