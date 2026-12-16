defineModule(sim, list(
  name = "reportFigures",
  description = paste("After a run, arranges the figures other modules saved on report pages:",
                      "a figure saved at several times gets a row, one column per time;",
                      "figures saved once share pages. See ?SpaDES.core::reportFigures"),
  keywords = c("report", "figures", "post-simulation"),
  timeunit = "year",
  authors = person("Eliot J B", "McIntire", role = c("aut", "cre")),
  version = list(reportFigures = "0.1.2"),
  reqdPkgs = list("PredictiveEcology/SpaDES.core@development (>= 3.3.0.9007)", "png"),
  parameters = bindrows(
    defineParameter("figures", "character", NA, NA, NA,
                    paste("Patterns for the figures to include, in this order.",
                          "NA: every figure, in the order they were saved")),
    defineParameter("rowLabels", c("logical", "character"), TRUE, NA, NA,
                    paste("Labels for the time-series rows. TRUE: the figure names; FALSE: none;",
                          "a named vector renames rows, e.g. c(Biomass = 'Aboveground biomass')")),
    defineParameter("ncol", "integer", 3L, 1L, NA, "Columns on pages of figures saved once"),
    defineParameter("nrow", "integer", 4L, 1L, NA, "Rows per page"),
    defineParameter("panelSize", "numeric", 4, 0, NA, "Width and height of each panel, in inches"),
    defineParameter("overwrite", "logical", TRUE, NA, NA,
                    "Remove report pages from an earlier run in the same folder first; FALSE: stop instead")
  ),
  inputObjects = bindrows(),
  outputObjects = bindrows()
))

doEvent.reportFigures <- function(sim, eventTime, eventType) {
  switch(eventType,
    init = {
      # after every other module has saved its last figures
      sim <- scheduleEvent(sim, end(sim), "reportFigures", "report", .last() + 1)
    },
    report = {
      sim <- SpaDES.core::reportFigures(
        sim, figures = if (anyNA(Par$figures)) NULL else Par$figures, rowLabels = Par$rowLabels,
        ncol = Par$ncol, nrow = Par$nrow, panelSize = Par$panelSize, overwrite = Par$overwrite)
    }
  )
  invisible(sim)
}
