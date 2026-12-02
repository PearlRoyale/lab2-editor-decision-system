@echo off
chcp 65001 > nul
set res_mod1=Не запускался
set res_mod2=Не запускался
set res_mod3=Не запускался

:menu
cls
echo ========================================================
echo   СИСТЕМА МОДЕЛИРОВАНИЯ ПРОЦЕССОВ РАЗРАБОТКИ ПО
echo   Вариант 2: Выбор текстового редактора для команды
echo ========================================================
echo.
echo 1. Модуль выбора технологий (chapter1.bat)
echo 2. Модуль инспекции кода (chapter2.bat)
echo 3. Модуль сравнительного анализа (chapter3.bat)
echo 4. Запустить все модули последовательно
echo 5. Выход
echo.
set /p choice="Ваш выбор (1-5): "

if "%choice%"=="1" call chapter1.bat
if "%choice%"=="2" call chapter2.bat
if "%choice%"=="3" call chapter3.bat
if "%choice%"=="4" goto run_all
if "%choice%"=="5" exit
goto menu

:run_all
call chapter1.bat
call chapter2.bat
call chapter3.bat
cls
echo ========================================================
echo   ИТОГОВЫЙ ОТЧЁТ ИНТЕГРИРОВАННОЙ СИСТЕМЫ
echo ========================================================
echo Модуль 1 (Рекомендация по редактору): %res_mod1%
echo Модуль 2 (Уровень ревьюера): %res_mod2%
echo Модуль 3 (Победитель анализа WSM): %res_mod3%
echo ========================================================

echo ======================================================== > report.txt
echo   ИТОГОВЫЙ ОТЧЁТ ИНТЕГРИРОВАННОЙ СИСТЕМЫ (Вариант 2) >> report.txt
echo ======================================================== >> report.txt
echo Дата и время формирования: %DATE% %TIME% >> report.txt
echo. >> report.txt
echo Модуль 1 (Рекомендация по редактору): %res_mod1% >> report.txt
echo Модуль 2 (Уровень ревьюера): %res_mod2% >> report.txt
echo Модуль 3 (Победитель сравнительного анализа WSM): %res_mod3% >> report.txt
echo ======================================================== >> report.txt

echo.
echo Отчёт успешно сохранён в файл report.txt!
echo.
pause
goto menu
