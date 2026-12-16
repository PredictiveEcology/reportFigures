# reportFigures

A SpaDES module that runs after the simulation. It arranges the figures that the other modules saved (with `Plots()`) on a few report pages:

- a figure saved at several times, such as a map every 10 years, gets a row, with one column per time;
- figures saved once share pages of `nrow` by `ncol`.

It reads the record of saved figures in `outputs(sim)`, so it works after any modules that save figures with `Plots()`, without knowing their file names. The pages are saved in this module's figure folder and added to `outputs(sim)`.

The work is done by `SpaDES.core::reportFigures()`, which can also be called on a `simList` after a run.

```r
out <- SpaDES.project::setupProject(
  modules = c("PredictiveEcology/Biomass_borealDataPrep@main",
              "PredictiveEcology/Biomass_core@main",
              "PredictiveEcology/reportFigures@main"),
  ...
)
```

## Parameters

| Name | Default | Description |
|---|---|---|
| `figures` | `NA` | Patterns for the figures to include, in this order. `NA`: all |
| `rowLabels` | `TRUE` | Labels for the time-series rows: `TRUE` the figure names, `FALSE` none, or a named vector to rename rows, e.g. `c(Biomass = "Aboveground biomass")` |
| `ncol` | 3 | Columns on pages of figures saved once |
| `nrow` | 4 | Rows per page |
| `panelSize` | 4 | Width and height of each panel, in inches |
| `overwrite` | `TRUE` | Remove report pages from an earlier run in the same folder first; `FALSE` stops instead |
