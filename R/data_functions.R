read_data_surveys <- function() {
  
  BS <- read.csv(
    "data/raw/TPWD bag seine cpue flounder.csv"
  )
  
  GN <- read.csv(
    "data/raw/TPWDgillnetcpueflounder.csv"
  )
  
  TR <- read.csv(
    "data/raw/TPWD trawl water depth.csv"
  )
  
  list(
    seine = BS,
    gillnet = GN,
    trawl = TR
  )
  
}