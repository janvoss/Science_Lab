---
title: "Ein Gantt-Chart"
format: 
  html:
    code-fold: true
---



::: {.cell}

```{.r .cell-code}
library(ggplot2)
library(dplyr)


# 1. Eingabe der Projektdaten
projektdaten <- tribble(
  ~Task,                       ~Anfang,       ~Ende,         ~Status,
  "Themenfindung",            "2026-10-26",  "2026-11-08",  "verzögert",
  "Arbeitsaufteilung",        "2026-10-26",  "2026-11-08",  "im Plan",
  "Literaturrecherche",       "2026-11-09",  "2026-11-17",  "zu spät",
  "Literaturauswertung", "2026-11-18",  "2026-11-29",  "im Plan",
  "Rohfassung (Hauptteil)",    "2026-11-30",  "2026-12-10",  "im Plan",
  "Einleitung & Schluss",      "2026-12-11",  "2026-12-15",  "nicht begonnen",
  "Korrektur & Formatierung",  "2026-12-16",  "2026-12-20",  "im Plan",
  "Pufferzeit",                "2026-12-21",  "2026-12-22",  "im Plan",
  "ABGABE",                    "2026-12-23",  "2026-12-23",  "nicht begonnen"
)

# Datentypen konvertieren
gantt_data <- projektdaten %>%
  mutate(
    Anfang = as.Date(Anfang),
    Ende = as.Date(Ende),
    Task = factor(Task, levels = rev(Task))
  )

# 2. Diagramm mit "Today"-Linie erstellen
ggplot(gantt_data, aes(x = Anfang, xend = Ende, y = Task, yend = Task, color = Status)) +
  geom_segment(lwd = 8, alpha = 0.8) +
  # Vertikale Linie für den aktuellen Tag (Sys.Date())
  geom_vline(
    xintercept = Sys.Date(), 
    color = "darkred", 
    linetype = "dashed", 
    lwd = 1
  ) +
  # Textbeschriftung für die "Heute"-Linie
  annotate(
    "text", 
    x = Sys.Date() + 0.5, # Leicht nach rechts versetzt, damit es lesbar ist
    y = 1.5,              # Höhe der Beschriftung im Diagramm
    label = "Heute", 
    color = "darkred", 
    fontface = "italic",
    hjust = 0
  ) +
  
  scale_color_manual(values = c(
    "im Plan"         = "green",
    "verzögert"       = "yellow",
    "zu spät"         = "red",
    "nicht begonnen"  = "grey",
    "Meilenstein"  = "#4A4A4A"
  )) +
  labs(
    title = "Zeitplan für die Seminararbeit",
    subtitle = "Abgabefrist: 23. Dezember 2026",
    x = "Datum", y = NULL, color = "Status"
  ) +
  scale_x_date(date_breaks = "1 week", date_labels = "%d.%m.") +
  theme_minimal(base_size = 12) +
  theme(
    panel.grid.minor = element_blank(),
    axis.text.y = element_text(face = "bold"),
    axis.text.x = element_text(angle = 45, hjust = 1),
    legend.position = "bottom"
  )
```

::: {.cell-output-display}
![Ein Ganntt-Chart](Gantt_files/figure-html/unnamed-chunk-1-1.png){width=672}
:::
:::




