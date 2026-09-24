#====================================================
# TX-FINS Project Scaffold
#====================================================

dirs <- c(
  "R",
  "app",
  "app/modules",
  "data",
  "data/raw",
  "data/processed",
  "data/external",
  "docs",
  "outputs",
  "outputs/maps",
  "outputs/figures",
  "outputs/tables",
  "reports",
  "website",
  "website/species",
  "website/case_studies",
  "website/methods"
)

for(d in dirs){
  dir.create(d,
             recursive = TRUE,
             showWarnings = FALSE)
}