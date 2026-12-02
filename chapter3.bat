@echo off
chcp 65001 > nul
echo ========================================================
echo   МОДУЛЬ 3: СРАВНИТЕЛЬНЫЙ АНАЛИЗ РЕДАКТОРОВ (МЕТОД WSM)
echo ========================================================
echo.

:input_weights
echo Назначьте веса критериям (сумма должна быть равна 100):
set /p w1="Вес критерия 1 (Скорость работы): "
set /p w2="Вес критерия 2 (Наличие плагинов): "
set /p w3="Вес критерия 3 (Стоимость лицензии): "

set /a total_weight=w1+w2+w3
if %total_weight% neq 100 (
    echo Ошибка: сумма весов равна %total_weight%, а должна быть 100!
    echo.
    goto input_weights
)
echo.

echo Оцените редакторы по шкале от 1 до 5:
echo --- Sublime Text ---
set /p s_1="Sublime Text — Скорость работы (1-5): "
set /p s_2="Sublime Text — Наличие плагинов (1-5): "
set /p s_3="Sublime Text — Стоимость лицензии (1-5): "
echo.

echo --- Atom ---
set /p a_1="Atom — Скорость работы (1-5): "
set /p a_2="Atom — Наличие плагинов (1-5): "
set /p a_3="Atom — Стоимость лицензии (1-5): "
echo.

echo --- Notepad++ ---
set /p n_1="Notepad++ — Скорость работы (1-5): "
set /p n_2="Notepad++ — Наличие плагинов (1-5): "
set /p n_3="Notepad++ — Стоимость лицензии (1-5): "
echo.

set /a score_s=s_1*w1+s_2*w2+s_3*w3
set /a score_a=a_1*w1+a_2*w2+a_3*w3
set /a score_n=n_1*w1+n_2*w2+n_3*w3

echo ================= МАТРИЦА РЕШЕНИЙ (WSM) =================
echo Критерий            ^| Вес ^| Sublime ^| Atom ^| Notepad++
echo ---------------------------------------------------------
echo Скорость работы     ^| %w1%  ^|    %s_1%    ^|   %a_1%  ^|     %n_1%
echo Наличие плагинов    ^| %w2%  ^|    %s_2%    ^|   %a_2%  ^|     %n_2%
echo Стоимость лицензии  ^| %w3%  ^|    %s_3%    ^|   %a_3%  ^|     %n_3%
echo ---------------------------------------------------------
echo ИТОГО (баллы S)     ^| 100 ^|   %score_s%   ^|  %score_a%  ^|    %score_n%
echo =========================================================
echo.

set res_mod3=Notepad++ (%score_n% баллов)
if %score_s% geq %score_a% if %score_s% geq %score_n% set res_mod3=Sublime Text (%score_s% баллов)
if %score_a% gtr %score_s% if %score_a% geq %score_n% set res_mod3=Atom (%score_a% баллов)

echo Победитель сравнительного анализа: %res_mod3%
echo.
pause
