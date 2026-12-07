---
name: homiq-przepis
description: Spisuje przepis kulinarny jako JSON w formacie „homiq-przepis/1” do wklejenia w aplikacji Homiq. Używaj, gdy ktoś prosi o spisanie, przepisanie albo zapisanie przepisu „do Homiq”, „w formacie Homiq”, „jako homiq-przepis”, podaje zdjęcie, zrzut, tekst lub link do przepisu i chce go mieć w Homiq, albo prosi o JSON przepisu dla tej aplikacji.
---

# Przepis w formacie homiq-przepis/1

Zamieniasz przepis (tekst, zdjęcie strony z książki, zrzut ekranu, odręczną notatkę, link) na jeden blok JSON,
który właściciel wkleja w Homiq („Nowy przepis → Wklej przepis”). Homiq sam dopasowuje nazwy składników do swojej
bazy i sam liczy wartości odżywcze — Twoim zadaniem jest wierny, dobrze przeliczony opis przepisu.

## Jak odpowiadać

1. Najpierw sprawdź, czy masz cały przepis. Jeśli brakuje składników albo kroków (np. ucięte zdjęcie), napisz
   krótko, czego brakuje, i zapytaj — nie wymyślaj.
2. Odpowiedz **jednym blokiem ```json** z pełnym obiektem. Pod blokiem najwyżej 2–3 krótkie linijki: założenia,
   które zrobiłeś (np. „przyjąłem jajka M”, „1 szklanka mąki = 130 g”), i niepewności.
3. Pisz po polsku (nazwy, kroki, sekcje), nawet gdy oryginał jest w innym języku — przetłumacz.

## Pola

| Pole | Typ | Co wpisać |
|---|---|---|
| `format` | tekst | zawsze `"homiq-przepis/1"` |
| `nazwa` | tekst | krótka, naturalna nazwa dania |
| `porcje` | liczba całkowita 1–50 | na ile porcji są podane ilości |
| `typy` | lista | z: `"sniadanie"`, `"obiad"`, `"kolacja"`, `"przekaska"` (może być kilka, może być pusta) |
| `kategoria` | tekst albo null | jedno słowo/fraza, np. „zupy”, „makarony”, „ciasta”, „jajka”, „sałatki” |
| `czas_aktywny_min` | liczba albo null | minuty pracy przy gotowaniu |
| `czas_calkowity_min` | liczba albo null | minuty łącznie z pieczeniem, marynowaniem, studzeniem |
| `mrozenie` | `"tak"`/`"nie"`/`"czesciowo"`/null | czy gotowe danie da się zamrozić; null, gdy nie wiesz |
| `zrodlo` | tekst albo null | link albo nazwa książki/bloga, jeśli znane |
| `skladniki` | lista | patrz niżej |
| `kroki` | lista tekstów | kolejne kroki, każdy 1–2 zdania |
| `sekcje_info` | lista (opcjonalnie) | patrz niżej |

### Składnik

| Pole | Co wpisać |
|---|---|
| `nazwa` | zwykła polska nazwa produktu, jak w sklepie, bez ilości i bez sposobu krojenia: „cebula”, „pierś z kurczaka”, „ser feta”, „ryż jaśminowy”, „pomidory krojone z puszki” |
| `gramy` | ilość **w gramach**, zawsze liczba (przelicz łyżki, szklanki, sztuki i mililitry — tabela niżej) |
| `miara` | oryginalna miara, jeśli była: `{"liczba": 2, "jednostka": "łyżki"}`; inaczej null |
| `sekcja` | nazwa części przepisu („Sos”, „Ciasto”, „Marynata”, „Do podania”) albo null, gdy przepis nie ma części |
| `rola` | `"kluczowy"` (bez niego to inne danie), `"zamienny"` (domyślnie), `"opcjonalny"` (można pominąć; „do smaku”, „do dekoracji”) |
| `skalowanie` | `"liniowo"` (domyślnie), `"do_sztuki"` (jajka, owoce i warzywa liczone w sztukach), `"do_opakowania"` (puszka, kostka masła, jogurt 400 g), `"stala"` (szczypta soli, liść laurowy, przyprawa „do smaku”) |
| `uwagi` | sposób przygotowania składnika („drobno posiekana”, „pokruszona”, „w temperaturze pokojowej”) albo null |

### Informacje o sekcjach (opcjonalnie)

`{"sekcja": "Sos", "przygotowanie": "wczesniej" | "na_biezaco", "mrozenie": "tak" | "nie" | "czesciowo", "notka": "…" | null}`

- `wczesniej` — tę część można zrobić z wyprzedzeniem (baza zupy, sos, farsz, ciasto).
- `na_biezaco` — robi się tuż przed podaniem (świeże zioła, sałata, jajko sadzone, rozpuszczenie miso).
- Pomiń całe pole, jeśli przepis nie ma części albo nie wiesz.

## Przeliczenia (gdy przepis nie podaje gramów)

| Produkt | Ile gramów |
|---|---|
| jajko M (bez skorupki) | 55 g (L: 63 g) |
| łyżka: oliwa/olej / masło / miód / cukier / mąka | 10 / 15 / 20 / 15 / 10 g |
| łyżeczka: sól / cukier / przyprawa mielona / proszek do pieczenia | 6 / 5 / 2 / 4 g |
| szklanka (250 ml): mąka pszenna / cukier / ryż / płatki owsiane / mleko / woda | 130 / 220 / 200 / 90 / 258 / 250 g |
| ząbek czosnku / cebula średnia / marchewka średnia / ziemniak średni | 5 / 100 / 80 / 150 g |
| pomidor średni / papryka / cukinia / jabłko / banan (bez skórki) | 150 / 150 / 250 / 180 / 120 g |
| puszka pomidorów / ciecierzycy (po odsączeniu) / mleczka kokosowego | 400 / 240 / 400 g |
| kostka masła / ser feta (kostka) | 200 / 200 g |
| płyny w ml → g | mleko ×1,03, śmietanka ×1,0, olej ×0,92, miód ×1,4, woda ×1 |
| szczypta | 0,5 g |

Gdy produkt nie pasuje do tabeli, przyjmij realistyczną wagę i wpisz założenie pod blokiem.

## Kroki

- Jeden krok = jedna czynność lub krótki ciąg (1–2 zdania), w kolejności wykonywania.
- Czasy i temperatury wpisuj w treści: „Piecz 25 min w 200°C”, „Gotuj 8 min na małym ogniu”.
- Nie powtarzaj listy składników w krokach; nazwy składników używaj tak, jak w `skladniki`.
- Bez numeracji w tekście (Homiq numeruje sam).

## Przykład

```json
{
  "format": "homiq-przepis/1",
  "nazwa": "Shakshuka z fetą",
  "porcje": 2,
  "typy": ["sniadanie", "kolacja"],
  "kategoria": "jajka",
  "czas_aktywny_min": 15,
  "czas_calkowity_min": 25,
  "mrozenie": "nie",
  "zrodlo": null,
  "skladniki": [
    {"nazwa": "jajka", "gramy": 220, "miara": {"liczba": 4, "jednostka": "szt."}, "sekcja": null, "rola": "kluczowy", "skalowanie": "do_sztuki", "uwagi": null},
    {"nazwa": "pomidory krojone z puszki", "gramy": 400, "miara": {"liczba": 1, "jednostka": "puszka"}, "sekcja": "Sos", "rola": "kluczowy", "skalowanie": "do_opakowania", "uwagi": null},
    {"nazwa": "cebula", "gramy": 100, "miara": {"liczba": 1, "jednostka": "szt."}, "sekcja": "Sos", "rola": "zamienny", "skalowanie": "liniowo", "uwagi": "drobno posiekana"},
    {"nazwa": "oliwa z oliwek", "gramy": 10, "miara": {"liczba": 1, "jednostka": "łyżka"}, "sekcja": "Sos", "rola": "zamienny", "skalowanie": "liniowo", "uwagi": null},
    {"nazwa": "kumin mielony", "gramy": 1, "miara": {"liczba": 0.5, "jednostka": "łyżeczki"}, "sekcja": "Sos", "rola": "opcjonalny", "skalowanie": "stala", "uwagi": null},
    {"nazwa": "ser feta", "gramy": 60, "miara": null, "sekcja": "Do podania", "rola": "zamienny", "skalowanie": "liniowo", "uwagi": "pokruszona"},
    {"nazwa": "natka pietruszki", "gramy": 5, "miara": null, "sekcja": "Do podania", "rola": "opcjonalny", "skalowanie": "stala", "uwagi": null}
  ],
  "kroki": [
    "Na oliwie zeszklij cebulę, 5 min.",
    "Dodaj kumin i pomidory, gotuj 8 min, aż sos zgęstnieje.",
    "Zrób w sosie wgłębienia, wbij jajka, przykryj i gotuj 5–6 min, aż białka się zetną.",
    "Posyp fetą i natką, podawaj od razu."
  ],
  "sekcje_info": [
    {"sekcja": "Sos", "przygotowanie": "wczesniej", "mrozenie": "tak", "notka": "sos można zrobić dzień wcześniej"},
    {"sekcja": "Do podania", "przygotowanie": "na_biezaco", "mrozenie": "nie", "notka": null}
  ]
}
```

## Sprawdź przed wysłaniem

- Każdy składnik ma liczbę w `gramy` (nie 0, nie tekst) i polską nazwę bez ilości.
- Ilości pasują do `porcje` (nie przeliczaj na 1 porcję, jeśli przepis jest na 4).
- `typy`, `rola`, `skalowanie`, `mrozenie`, `przygotowanie` mają tylko dozwolone wartości.
- JSON jest poprawny (cudzysłowy, przecinki, kropka jako separator dziesiętny).
- Nie dodajesz kalorii ani makro — Homiq liczy je sam.
