-- Projekt: Analiza odejść klientów bankowych (Bank Customer Churn)
-- Źródło danych: Kaggle (Churn_Modelling.csv), tabela: churn_db
-- Uwaga: wiersz nagłówkowy z nazwami kolumn wpadł jako rekord, więc filtrujemy po c14 IN ('0', '1', 0, 1)

-- 1. Podgląd struktury i pierwszych wierszy tabeli
SELECT *
FROM churn_db
LIMIT 3;

-- 2. Ogólna skala odejść i utracone saldo
SELECT
    COUNT(*) AS wszyscy_klienci,
    SUM(CAST(c14 AS REAL)) AS utraceni_klienci,
    ROUND(AVG(CAST(c14 AS REAL)) * 100, 2) AS procent_odejsc,
    ROUND(SUM(CASE WHEN CAST(c14 AS REAL) = 1 THEN CAST(c9 AS REAL) ELSE 0 END), 2) AS utracone_saldo
FROM churn_db
WHERE c14 IN ('0', '1', 0, 1);

-- 3. Odejścia według krajów (c5 = Geography)
SELECT
    c5 AS kraj,
    COUNT(*) AS liczba_klientow,
    SUM(CAST(c14 AS REAL)) AS odejscia,
    ROUND(AVG(CAST(c14 AS REAL)) * 100, 2) AS procent_odejsc
FROM churn_db
WHERE c14 IN ('0', '1', 0, 1)
GROUP BY c5
ORDER BY procent_odejsc DESC;

-- 4. Odejścia według grup wiekowych (c7 = Age)
SELECT
    CASE
        WHEN CAST(c7 AS REAL) < 30 THEN 'Ponizej 30'
        WHEN CAST(c7 AS REAL) BETWEEN 30 AND 45 THEN '30-45 lat'
        WHEN CAST(c7 AS REAL) BETWEEN 46 AND 60 THEN '46-60 lat'
        ELSE 'Powyej 60'
    END AS grupa_wiekowa,
    COUNT(*) AS liczba_klientow,
    SUM(CAST(c14 AS REAL)) AS odejscia,
    ROUND(AVG(CAST(c14 AS REAL)) * 100, 2) AS procent_odejsc
FROM churn_db
WHERE c14 IN ('0', '1', 0, 1)
GROUP BY grupa_wiekowa
ORDER BY procent_odejsc DESC;

-- 5. Odejścia według liczby produktów (c10) i aktywności klienta (c12)
SELECT
    c10 AS liczba_produktow,
    c12 AS aktywny_klient,
    COUNT(*) AS liczba_klientow,
    SUM(CAST(c14 AS REAL)) AS odejscia,
    ROUND(AVG(CAST(c14 AS REAL)) * 100, 2) AS procent_odejsc
FROM churn_db
WHERE c14 IN ('0', '1', 0, 1)
GROUP BY c10, c12
ORDER BY c10, c12;