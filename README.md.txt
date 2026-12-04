# Analiza odejść klientów bankowych (Bank Customer Churn)

## Cel projektu
Celem analizy było zbadanie skali i przyczyn rezygnacji klientów w zbiorze danych bankowych (`Churn_Modelling.csv`, 10 000 klientów) oraz oszacowanie, jaki kapitał na kontach (saldo) wiąże się z odejściami.

## Narzędzia
* **SQL (SQLite / sqliteonline.com)** — czyszczenie danych (odfiltrowanie wiersza nagłówkowego z danymi), segmentacja i agregacja wskaźników.
* **Wizualizacja** — w przygotowaniu (dashboard podsumowujący główne wskaźniki).

## Kluczowe wnioski z analizy SQL
* **Skala zjawiska:** Odeszło **2 037 z 10 000 klientów (20,37%)**, co odpowiada łącznemu saldu na kontach w wysokości **185 588 094,63**.
* **Różnice między krajami:** Najwyższy odsetek odejść odnotowano w **Niemczech (32,44%**, 814 klientów), podczas gdy w **Hiszpanii (16,67%)** i **Francji (16,15%)** wskaźnik ten był niemal dwukrotnie niższy.
* **Wiek klientów:** Najbardziej zagrożoną grupą jest przedział **46–60 lat (51,12% odejść**, 842 z 1 647 klientów). Dla porównania w najliczniejszej grupie **30–45 lat** odeszło **15,30%** klientów (956 osób).
* **Liczba produktów i aktywność:** Najniższy odsetek odejść występuje u klientów posiadających **2 produkty** (zarówno aktywnych: **5,56%**, jak i nieaktywnych: **9,89%**). Przy **3 produktach** churn gwałtownie rośnie (**75,22%** u aktywnych i **88,24%** u nieaktywnych), a przy **4 produktach** wynosi **100%** (wszyscy klienci z tej grupy odeszli).

## Rekomendacje biznesowe
1. **Działania retencyjne na rynku niemieckim oraz wśród klientów w wieku 46–60 lat** — weryfikacja przyczyn rezygnacji (np. opłat, konkurencyjności ofert, obsługi) w najbardziej narażonych segmentach.
2. **Przegląd oferty produktowej dla klientów z 3–4 produktami** — sprawdzenie, czy kolejne produkty nie wiążą się z niekorzystnymi warunkami lub problemami po sprzedaży, oraz wsparcie aktywizacji klientów z 1 produktem i niską aktywnością.