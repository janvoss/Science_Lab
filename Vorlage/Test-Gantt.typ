// Importiere das gantty-Paket aus dem offiziellen Universe
#import "@preview/gantty:0.5.1": gantt-chart, task, milestone

#set page(
  paper: "a4",
  flipped: true, // Querformat ist ideal für Gantt-Charts
  margin: (x: 1.5cm, y: 1.5cm)
)

#set text(font: "Liberation Sans", size: 10pt, lang: "de")

= Zeitplan für die Seminararbeit (Abgabe: 23.12.2026)

#v(1cm)

// Erstellung des Gantt-Charts mit echten Datumsangaben
#gantt-chart(
  start-date: datetime(year: 2026, month: 10, day: 15),
  end-date: datetime(year: 2026, month: 12, day: 25),
  grid-step: "w", // Wöchentliches Raster für optimalen Überblick
  show-weekdays: false,
)[
  // Phase 1: Vorbereitung & Orientierung
  #task(
    "Themenfindung & erste Literaturrecherche",
    datetime(year: 2026, month: 10, day: 15),
    datetime(year: 2026, month: 10, day: 31),
    style: (fill: rgb("#4A90E2"))
  )
  #task(
    "Gliederung erstellen & Exposee schreiben",
    datetime(year: 2026, month: 11, day: 1),
    datetime(year: 2026, month: 11, day: 10),
    style: (fill: rgb("#4A90E2"))
  )
  #milestone(
    "Gliederung steht",
    datetime(year: 2026, month: 11, day: 10)
  )

  // Phase 2: Hauptarbeitsphase
  #task(
    "Intensive Literaturarbeit & Notizen",
    datetime(year: 2026, month: 11, day: 11),
    datetime(year: 2026, month: 11, day: 25),
    style: (fill: rgb("#F5A623"))
  )
  #task(
    "Rohfassung schreiben (Hauptteil)",
    datetime(year: 2026, month: 11, day: 26),
    datetime(year: 2026, month: 12, day: 10),
    style: (fill: rgb("#F5A623"))
  )
  #task(
    "Einleitung & Schluss formulieren",
    datetime(year: 2026, month: 12, day: 11),
    datetime(year: 2026, month: 12, day: 15),
    style: (fill: rgb("#F5A623"))
  )

  // Phase 3: Finale Bearbeitung
  #task(
    "Korrekturlesen & Formatierung prüfen",
    datetime(year: 2026, month: 12, day: 16),
    datetime(year: 2026, month: 12, day: 21),
    style: (fill: rgb("#7ED321"))
  )
  #task(
    "Puffer für unvorhergesehene Verzögerungen",
    datetime(year: 2026, month: 12, day: 21),
    datetime(year: 2026, month: 12, day: 22),
    style: (fill: rgb("#D0021B"))
  )

  // Meilenstein: Abgabe
  #milestone(
    "ABGABE SEMINARARBEIT",
    datetime(year: 2026, month: 12, day: 23)
  )
]
