
# ------------------------------------------------
# Load  source files
# ------------------------------------------------
source("utils.R")

# Load credentials list
conf <- config::get("credentials", file = "config.yml")
# Convert list of lists -> data.frame
credentials <- do.call(rbind, lapply(conf, as.data.frame, stringsAsFactors = FALSE))

# ------------------------------------------------
# Source Data Prep
# ------------------------------------------------

source("./Data/getODKnew.R")
source("./Data/Borders.R")

# ------------------------------------------------
# Source Modules
# ------------------------------------------------

#source("./modules/New_Births.R")
#source("./modules/New_Births_EO.R")
#source("./modules/New_Births_LO.R")
