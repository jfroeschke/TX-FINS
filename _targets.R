#========================================================
# TX-FINS Pipeline Definition
#
# This file is the central workflow manager for TX-FINS.
#
# The purpose of _targets.R is NOT to contain the actual
# analysis code. Instead, it defines the major workflow
# components, their dependencies, and the order in which
# they are executed.
#
# Think of this file as a map of the system:
#
#   Data
#      ↓
#   Processing
#      ↓
#   Models
#      ↓
#   Predictions
#      ↓
#   Figures
#      ↓
#   Applications
#
# All substantial code should live in the R/ directory
# as reusable functions.
#
# Goal:
# To be able to open this file after
# six months (or six years) and immediately understand:
#
#   1. What the workflow does
#   2. How components depend on one another
#   3. What parts need to be rerun when something changes
#
# Design Principles:
# - Reproducible
# - Modular
# - Open source
# - Species-agnostic
# - Model-agnostic
# - Documentation-friendly
#
# TX-FINS
# Texas Fisheries Information and Nowcasting System
#
# Data -> Information -> Understanding -> Decisions
#========================================================

library(targets)

source("R/map_functions.R")
source("R/data_functions.R")
list(
  
  tar_target(
    project_name,
    "TX-FINS"
  ),
  tar_target(
    survey_data,
    read_data_surveys()
  ),
  tar_target(
    today,
    Sys.Date()
  )
  
)

#--------------------------------------------------------
# Pipeline Definition
#
# Targets should represent major products of the workflow,
# not individual lines of code.
#
# Good:
#   fisheries_data
#   environmental_grids
#   habitat_model
#   predictions
#   maps
#
# Bad:
#   temp1
#   temp2
#   temp3
#
# The goal is clarity, not complexity.
#--------------------------------------------------------