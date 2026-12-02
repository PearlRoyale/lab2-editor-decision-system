@echo off
chcp 65001 > nul
set correct=0
set points=0
set total=3

echo ========================================================
echo   МОДУЛЬ 2: ИНСПЕКЦИЯ КОДА ПЛАГИНОВ РЕДАКТОРА
echo ========================================================
echo.

echo Фрагмент 1 (чтение файла настроек редактора):
echo 10: def load_config(path):
echo 11:     cfg = open(path, "r")
echo 12:     return cfg.read()
echo.
echo Какой дефект здесь скрыт?
echo 1. Мёртвое присваивание
echo 2. Утечка ресурса (файл открыт, но не закрыт)
echo 3. Магическое число
choice /c 123 /n
if errorlevel 2 if not errorlevel 3 (
    echo Верно! Файл не закрывается. +10 очков.
    set /a correct+=1
    set /a points+=10
) else (
    echo Неверно. Правильный ответ: 2. -5 очков.
    set /a points-=5
)
echo.

echo Фрагмент 2 (настройка автосохранения):
echo 20: def set_autosave(lines):
echo 21:     if lines ^> 500:
echo 22:         save_interval = 30
echo 23:     return True
echo.
echo Какой дефект здесь скрыт?
echo 1. Магические числа (500 и 30 без констант)
echo 2. Неинициализированная переменная
echo 3. Утечка ресурса
choice /c 123 /n
if errorlevel 1 if not errorlevel 2 (
    echo Верно! Числа 500 и 30 нужно вынести в константы. +10 очков.
    set /a correct+=1
    set /a points+=10
) else (
    echo Неверно. Правильный ответ: 1. -5 очков.
    set /a points-=5
)
echo.

echo Фрагмент 3 (подсчёт символов в документе):
echo 30: def count_chars(text):
echo 31:     total = len(text)
echo 32:     temp = 0
echo 33:     return total
echo.
echo Какой дефект здесь скрыт?
echo 1. Отсутствие обработки ошибок
echo 2. Мёртвое присваивание (переменная temp не используется)
echo 3. Бесконечный цикл
choice /c 123 /n
if errorlevel 2 if not errorlevel 3 (
    echo Верно! Переменная temp нигде не используется. +10 очков.
    set /a correct+=1
    set /a points+=10
) else (
    echo Неверно. Правильный ответ: 2. -5 очков.
    set /a points-=5
)
echo.

echo === Итоговый отчёт ревьюера ===
echo Просмотрено фрагментов: %total%
echo Правильных ответов: %correct% из %total%
echo Набрано очков: %points%
set /a percentage=correct*100/total
echo Точность ревью: %percentage%%%

if %percentage% geq 80 (
    set res_mod2=Senior Reviewer
) else if %percentage% geq 50 (
    set res_mod2=Middle Reviewer
) else (
    set res_mod2=Junior Reviewer
)

echo Уровень ревьюера: %res_mod2%
echo.
pause
