make_study_map <- function(
    sample_data,
    output_file = NULL,
    gulf_label_text = "Gulf of America",
    sample_color = "grey20",
    sample_size = 0.25,
    sample_alpha = 0.2,
    inlet_size = 0.4
) {
  
  #---------------------------------------------
  # Convert to sf if necessary
  #---------------------------------------------
  
  if (!inherits(sample_data, "sf")) {
    
    sample_data <- st_as_sf(
      sample_data,
      coords = c("longitude", "latitude"),
      crs = 4326,
      remove = FALSE
    )
    
  }
  
  sample_data <- st_transform(
    sample_data,
    st_crs(Texas_All)
  )
  
  #---------------------------------------------
  # Gulf Label
  #---------------------------------------------
  
  gulf_label <- st_as_sf(
    data.frame(
      label = gulf_label_text,
      x = -95.8,
      y = 27.6
    ),
    coords = c("x", "y"),
    crs = 4326
  )
  
  gulf_label <- st_transform(
    gulf_label,
    st_crs(Texas_All)
  )
  
  #---------------------------------------------
  # Build Map
  #---------------------------------------------
  
  study_map <-
    
    tm_shape(
      statesp020,
      bbox = bb
    ) +
    tm_polygons(
      fill = "grey90",
      border.col = "grey70"
    ) +
    
    tm_shape(
      Mexico,
      bbox = bb
    ) +
    tm_polygons(
      fill = "grey90",
      border.col = "grey70"
    ) +
    
    tm_shape(Texas_All) +
    tm_polygons(
      col = "lightblue",
      border.col = "gray40"
    ) +
    
    tm_shape(sample_data) +
    tm_dots(
      size = sample_size,
      alpha = sample_alpha,
      col = sample_color
    ) +
    
    tm_shape(inlets) +
    tm_symbols(
      col = "Type",
      shape = 8,
      size = inlet_size,
      col.legend = tm_legend(
        title = ""
      )
    ) +
    
    tm_compass(
      position = tm_pos_in(
        "left",
        "top"
      ),
      type = "arrow"
    ) +
    
    tm_scalebar(
      position = tm_pos_in(
        "center",
        "bottom"
      )
    ) +
    
    tm_layout(
      frame = TRUE,
      legend.outside = FALSE,
      legend.position = tm_pos_in(
        "right",
        "bottom"
      ),
      legend.title.size = 1,
      legend.text.size = 0.8,
      outer.margins = c(
        0.02,
        0.02,
        0.02,
        0.02
      )
    ) +
    
    tm_graticules(
      labels.size = 0.8,
      col = "grey50",
      lwd = 0.25,
      n.x = 8,
      n.y = 8,
      lines = FALSE
    ) +
    
    tm_shape(gulf_label) +
    tm_text(
      text = "label",
      col = "black",
      fontface = "italic",
      size = 1.2
    )
  
  #---------------------------------------------
  # Save (optional)
  #---------------------------------------------
  
  if (!is.null(output_file)) {
    
    tmap_save(
      study_map,
      output_file,
      width = 8,
      height = 8,
      units = "in",
      dpi = 600
    )
    
  }
  
  return(study_map)
  
}
