# TX-FINS Workflow

# Texas Fisheries Information and Nowcasting System (TX-FINS)

## Purpose

TX-FINS is a reproducible framework designed to integrate fisheries, environmental, and spatial data to characterize species distributions, estimate standardized abundance, evaluate environmental drivers, and support forecasting and decision-support applications for estuarine-dependent species.

The framework was originally inspired by habitat and abundance modeling work conducted for Southern Flounder in Texas estuaries, but is intended to support multiple species, gears, environmental datasets, and analytical approaches.

---

# Data Philosophy

```text
Data
  ↓
Information
  ↓
Understanding
  ↓
Decisions
```

TX-FINS is designed to transform large and complex fisheries monitoring datasets into interpretable information products that support scientific understanding, management decisions, and future forecasting efforts.

The emphasis is not on model complexity for its own sake, but on producing reproducible, interpretable, and actionable information.

---

# Workflow Overview

```text
Spatial Infrastructure
          ↓

Environmental Surface Generation
          ↓

Distance-to-Inlet Engine
          ↓

Species Dataset Assembly
          ↓

Species Modeling
          ↓

Model Evaluation
          ↓

Prediction Engine
          ↓

Products
          ↓

Delivery
```

---

# Module 1: Spatial Infrastructure

## Purpose

Develop the static spatial framework used throughout TX-FINS.

## Inputs

- Estuary polygons
- State boundaries
- Country boundaries
- Coastline layers
- Inlet locations
- Bathymetry observations
- Gear-specific sampling footprints

## Outputs

- Study area maps
- Prediction grids
- Sampling masks
- Distance-to-inlet base layers

## Example Products

- Figure 1 study maps
- Prediction domains
- Analysis masks
- Shiny application base maps

---

# Module 2: Environmental Surface Generation

## Purpose

Develop continuous spatial surfaces describing environmental conditions throughout Texas estuaries.

Environmental observations from multiple fishery-independent surveys are combined to improve spatial coverage.

### Surveys Included

- Gill Net
- Bag Seine
- Trawl

These surveys sample different habitats:

| Survey | Primary Habitat |
|----------|----------|
| Gill Net | Shoreline |
| Bag Seine | Very Nearshore |
| Trawl | Open Bay / Deeper Water |

Combining all surveys substantially improves interpolation quality relative to any individual survey.

---

## Module 2A: Dynamic Environmental Variables

### Variables

- Temperature
- Salinity
- Dissolved Oxygen
- Turbidity

### Method

Ordinary Kriging

### Temporal Resolution

Month × Year

### Workflow

```text
Raw Observations
       ↓

QA/QC
       ↓

Month-Year Subsetting
       ↓

Ordinary Kriging
       ↓

Spatial Masking
       ↓

Environmental Surfaces
```

### Output

Spatially continuous environmental surfaces generated for every month-year combination.

---

## Module 2B: Static Bathymetry Surface

### Variable

Depth

### Method

Inverse Distance Weighting (IDW)

### Rationale

Depth observations are relatively sparse when separated by year.

To generate a stable and biologically realistic depth surface:

- All years are pooled
- All months are pooled
- A single depth layer is generated

Depth is assumed to be relatively stable through time compared to water-quality variables.

### Output

Single continuous bathymetry surface used throughout modeling and prediction.

---

# Module 3: Distance-to-Inlet Engine

## Purpose

Characterize estuarine connectivity using cost-distance rather than Euclidean distance.

This component represents one of the most unique features of TX-FINS.

Fish movement occurs through water, not across land.

As a result, straight-line distance does not adequately represent spatial accessibility within estuaries.

---

## Inputs

- Inlet locations
- Bay raster grid
- Historical inlet status

---

## Dynamic Inlets

Certain inlets change through time.

Examples include:

- Packery Channel
- Cedar Bayou

Historical opening and closing status is documented month-by-month and year-by-year.

---

## Workflow

```text
Inlet Status
       ↓

Connectivity Scenario
       ↓

Cost Distance Analysis
       ↓

Cost Distance Raster
       ↓

Month-Year Assignment
       ↓

Model Data
Prediction Data
```

---

## Outputs

Distance-to-inlet layers representing historical estuarine connectivity under varying inlet configurations.

Examples include:

- All Inlets Open
- Cedar Bayou Closed
- Packery Channel Closed
- Cedar Bayou + Packery Channel Closed

---

# Module 4: Species Dataset Assembly

## Purpose

Combine fisheries observations with environmental and connectivity variables to produce model-ready datasets.

## Inputs

### Fisheries Data

- Gill Net
- Bag Seine
- Trawl

### Environmental Variables

- Temperature
- Salinity
- Dissolved Oxygen
- Turbidity
- Depth

### Connectivity Variables

- Distance-to-Inlet

### Effort Variables

- Soak Time
- Area Sampled
- Gear-specific measures

---

## Output

Species- and gear-specific modeling datasets.

Examples:

- Southern Flounder (Gill Net)
- Southern Flounder (Bag Seine)
- Blue Crab
- Red Drum

---

# Module 5: Prediction Domains and Masking

## Purpose

Prevent extrapolation outside the sampled domain.

This distinction is important.

### Environmental Interpolation

Uses combined survey coverage from:

```text
Gill Net
+
Bag Seine
+
Trawl
```

to maximize environmental coverage.

### Species Predictions

Predictions are restricted to the sampling domain associated with the gear being modeled.

Example:

Gill-net habitat predictions are restricted to habitats sampled by the gill-net survey.

This is standard practice and reduces biologically unrealistic extrapolation.

---

# Module 6: Species Modeling

## Purpose

Characterize species-environment relationships and estimate standardized abundance.

---

## Current Framework

Delta Generalized Boosted Models (GBM)

### Components

```text
Occurrence Model
       +
Positive Catch Model
       =
Expected Abundance
```

### Primary Outputs

- Occurrence probability
- Conditional abundance
- Standardized abundance index

---

## Future Model Engines

Potential alternatives include:

- XGBoost
- BART

Models should remain replaceable without modifying the larger TX-FINS workflow.

---

# Module 7: Model Evaluation

## Purpose

Interpret model behavior and evaluate performance.

## Products

- Partial Dependence Plots
- Variable Importance Plots
- Validation Metrics
- Model Diagnostics
- Model Comparisons

## Future Applications

- GBM vs XGBoost
- GBM vs BART
- Uncertainty Evaluation

---

# Module 8: Prediction Engine

## Purpose

Generate spatial predictions through time.

---

# Reproducibility

TX-FINS uses:

- Git for version control
- renv for package management
- targets for workflow orchestration

A future analyst should be able to:

1. Clone the repository
2. Run renv::restore()
3. Run tar_make()
4. Recreate all project outputs

without manual recreation of the computing environment.

## Workflow

```text
Fitted Model
      ↓

Prediction Grid
      ↓

Occurrence Prediction
      ↓

Positive Prediction
      ↓

Delta Prediction
```

---

## Outputs

- Monthly Predictions
- Annual Predictions
- Era Predictions
- Scenario Predictions

---

## Future Scenarios

- SST Increase
- Freshwater Inflow Changes
- Climate Conditions
- Connectivity Changes
- Habitat Restoration Scenarios

---

# Module 9: Products

## Purpose

Transform model outputs into information products.

---

## Cartographic Products

- Study Maps
- Monthly Distribution Maps
- Era Maps
- Change Maps
- Scenario Maps

---

## Analytical Products

- Abundance Indices
- Partial Dependence Plots
- Variable Importance Plots
- Trend Analyses

---

## Summary Products

- Reports
- Tables
- Figures
- Dashboards

---

# Module 10: Delivery

## Purpose

Communicate results to scientists, managers, stakeholders, and students.

---

## Outputs

### Technical

- Technical Reports
- Contractor Deliverables
- Publications

### Applications

- Shiny Applications
- Scenario Explorers

### Documentation

- TX-FINS Website
- Methods Documentation

### Educational

- Workflow Examples
- Graduate Student Training
- Case Studies

---

# Design Principles

1. Reproducibility first.
2. Open-source whenever practical.
3. Species should be parameterized.
4. Models should be replaceable.
5. Shiny applications consume outputs rather than fit models.
6. Figures should be generated directly from code.
7. Outputs should prioritize information over data dumps.
8. Documentation should support future analysts and students.
9. Scientific transparency takes precedence over automation.
10. The workflow should reduce effort required to update future analyses.

---

# Long-Term Vision

TX-FINS is intended to evolve into a reusable platform capable of supporting:

- Multiple Species
- Multiple Gears
- Multiple Modeling Engines
- Scenario Evaluation
- Forecasting Applications
- Decision Support
- Scientific Training

The goal is to build a durable system that converts fisheries and environmental data into actionable information while serving as a case study in modern, reproducible fisheries science.