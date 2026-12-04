# Analiza odejść klientów bankowych (Customer Churn)

Projekt analityczny badający zjawisko rezygnacji klientów (churn) na zbiorze **10 000 klientów banku**. Zakres obejmuje weryfikację metryk w SQL na pliku `Churn_Modelling.csv` oraz budowę dashboardu w **Looker Studio** prezentującego główne wskaźniki i segmenty podwyższonego ryzyka.

## Dashboard (Looker Studio)

* **Interaktywny raport:** [Otwórz dashboard w Looker Studio](https://datastudio.google.com/s/h3eHLHfOrGU))

![Dashboard — Analiza odejść klientów bankowych](dashboard.jpeg)

## Najważniejsze wnioski

* **Ogólny poziom odejść:** z **10 000** klientów odeszło **20,37%**, co oznacza utracone saldo na poziomie **185 588 094,63**.
* **Różnice geograficzne:** najwyższy odsetek odejść odnotowano w **Niemczech (32,44%)**, podczas gdy w **Hiszpanii (16,67%)** oraz **we Francji (16,15%)** wskaźnik ten jest niemal dwukrotnie niższy.
* **Liczba posiadanych produktów:** najniższy odsetek odejść występuje u klientów z **2 produktami (7,58%)**. Przy **1 produkcie** wynosi on **27,71%**, a przy **3 produktach (82,71%)** oraz **4 produktach (100%)** rezygnacje gwałtownie rosną.

## Struktura repozytorium

* `churn_analysis.sql` — zapytania SQL wyliczające metryki ogólne, utracone saldo oraz rozbicie odejść m.in. według kraju i liczby produktów.
* `Churn_Modelling.csv` — wejściowy zbiór 10 000 rekordów klientów bankowych.
* `dashboard.jpeg` — zrzut ekranu gotowego dashboardu z Looker Studio.
* `README.md` — podsumowanie projektu i kluczowych wyników.

## Wykorzystane narzędzia

* **SQL** — agregacje, wyliczanie odsetka odejść i sumy salda klientów, którzy odeszli.
* **Looker Studio** — karty KPI, wykresy słupkowe, pola wyliczane i wizualizacja wyników.
