here::i_am(
  "Code/render_report.R"
)

rmarkdown::render(
  input = here::here("Report.Rmd"),
  output_file = "Report.html",
  output_dir = here::here("report")
)
