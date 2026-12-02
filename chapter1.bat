@echo off
chcp 65001 > nul
set score_sublime=0
set score_atom=0
set score_notepadpp=0

echo ========================================================
echo   МОДУЛЬ 1: ВЫБОР ТЕКСТОВОГО РЕДАКТОРА ДЛЯ КОМАНДЫ
echo ========================================================
echo.

echo Вопрос 1: Какой бюджет выделен на лицензии для 8 разработчиков?
echo 1. Нулевой (нужен строго бесплатный редактор)
echo 2. Ограниченный (можем оплатить только самые нужные лицензии)
echo 3. Гибкий (готовы платить за максимальную скорость работы)
choice /c 123 /n
if errorlevel 3 set /a score_sublime+=15
if errorlevel 2 if not errorlevel 3 set /a score_notepadpp+=10
if errorlevel 1 if not errorlevel 2 (
    set /a score_atom+=10
    set /a score_notepadpp+=15
)
echo.

echo Вопрос 2: Насколько важна скорость работы с большими файлами логов?
echo 1. Критически важна (нужен мгновенный отклик)
echo 2. Средняя (работаем с обычными файлами кода)
echo 3. Не важна (главное — визуальные плагины и интерфейс)
choice /c 123 /n
if errorlevel 3 set /a score_atom+=15
if errorlevel 2 if not errorlevel 3 set /a score_notepadpp+=10
if errorlevel 1 if not errorlevel 2 set /a score_sublime+=15
echo.

echo Вопрос 3: На какой ОС работает команда?
echo 1. Только Windows
echo 2. Разные ОС (Windows, Linux, macOS)
choice /c 12 /n
if errorlevel 2 (
    set /a score_sublime+=10
    set /a score_atom+=10
)
if errorlevel 1 if not errorlevel 2 set /a score_notepadpp+=15
echo.

echo === Результат анализа ===
echo Баллы: Sublime Text = %score_sublime%, Atom = %score_atom%, Notepad++ = %score_notepadpp%
echo.

set res_mod1=Notepad++
if %score_sublime% geq %score_atom% if %score_sublime% geq %score_notepadpp% set res_mod1=Sublime Text
if %score_atom% gtr %score_sublime% if %score_atom% geq %score_notepadpp% set res_mod1=Atom

echo Рекомендованный редактор: %res_mod1%
echo.
pause
