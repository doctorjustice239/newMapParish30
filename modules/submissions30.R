submissions30 <- leaflet() %>% 
  addProviderTiles(providers$CartoDB.DarkMatter) %>%
  
  addLayersControl(overlayGroups = "Subcounty and Parish Boundaries", 
                   position = "topleft", options = layersControlOptions(collapsed = TRUE)) %>%
  addScaleBar(options = list(imperial = FALSE), position = "topright") %>%
  addMapPane(name = "data", zIndex = 410) %>% 
  addMapPane(name = "borders", zIndex = 420) %>%
  addMapPane(name = "borders2", zIndex = 430) %>%
  #hideGroup("Population Weighted Village Centroids") %>%
  htmlwidgets::onRender("
    function(el, x) {
      var initialLegend = 'New form recorded births' // Set the initial legend to be displayed by layerId
      var myMap = this;
      for (var legend in myMap.controls._controlsById) {
        var el = myMap.controls.get(legend.toString())._container;
        if(legend.toString() === initialLegend) {
          el.style.display = 'block';
        } else {
          el.style.display = 'none';
        };
      };
    myMap.on('baselayerchange',
      function (layer) {
        for (var legend in myMap.controls._controlsById) {
          var el = myMap.controls.get(legend.toString())._container;
          if(legend.toString() === layer.name) {
            el.style.display = 'block';
          } else {
            el.style.display = 'none';
          };
        };
      });
    }") %>%
  addMiniMap(width = 150, height = 150) %>%
  
  #addLegend(position = "topright",
  #colors = c("darkgreen","gray","black"),
  #labels = c("Forest reserve", "Zero recorded births", "Discrepancy in village name"),
  #title = "No data entry",
  #opacity = 1) %>%
  
  addLegend(data = data_combined_30,
            position = "topright",
            pal = pal_submissions30,
            values = ~submissions,
            title = paste0("Submission Counts - Last 30 Days: ", sum(data_combined_30$submissions)),
            opacity = 1) %>%

  #addPolygons(data = data_combined_30_dis_forests, options = leafletOptions(pane = "data"), fillOpacity = 1, weight = 1.5, stroke = TRUE, fillColor = "darkgreen", color = "gray", popup = paste
  #("Subcounty Name:", data_combined_30_dis_forests$Subcounty, "<br>",
  #"Parish Name:", data_combined_30_dis_forests$Parish, "<br>",
  #"Village Name:", data_combined_30_dis_forests$Village),
  # highlightOptions = highlightOptions(
  #weight = 6,
  #color = "red", 
  #fillOpacity = 0.5, 
  #bringToFront = TRUE),
  #label = paste("Parish:", data_combined_30_dis_forests$Parish, "(Click for Village Details)")) %>%
  
  #addPolygons(data = data_combined_30_dis_mismatches, options = leafletOptions(pane = "data"), fillOpacity = 1, weight = 1.5, stroke = TRUE, fillColor = "black", color = "gray", popup = paste
  #("Subcounty Name:", data_combined_30_dis_mismatches$Subcounty, "<br>",
  #"Parish Name:", data_combined_30_dis_mismatches$Parish, "<br>",
  #"Village Name:", data_combined_30_dis_mismatches$Village),
  # highlightOptions = highlightOptions(
  # weight = 6,
  #color = "red", 
  #fillOpacity = 0.5, 
  #bringToFront = TRUE),
  #label = paste("Parish:", data_combined_30_dis_mismatches$Parish, "(Click for Village Details)")) %>%
  
  #addPolygons(data = data_combined_30_dis_zeroes, options = leafletOptions(pane = "data"), fillOpacity = 1, weight = 1.5, stroke = TRUE, fillColor = "gray", color = "gray", popup = paste
  #("Subcounty Name:", data_combined_30_dis_zeroes$Subcounty, "<br>",
  #"Parish Name:", data_combined_30_dis_zeroes$Parish, "<br>",
  #"Village Name:", data_combined_30_dis_zeroes$Village),
  #highlightOptions = highlightOptions(
  #weight = 6,
  #color = "red", 
  #fillOpacity = 0.5, 
  #bringToFront = TRUE),
  #label = paste("Parish:", data_combined_30_dis_zeroes$Parish, "(Click for Village Details)")) %>%
  
  addPolygons(data = data_combined_30, options = leafletOptions(pane = "data"), fillOpacity = 1, weight = 1.5, stroke = TRUE, fillColor = pal_submissions30(data_combined_30$submissions), color = "gray", popup = paste
              ("Subcounty Name:", data_combined_30$Subcounty, "<br>",
                "Parish Name:", data_combined_30$Parish, "<br>",
                #"Village Name:", data_combined_30$Village, "<br>",
                "New form submissions:", data_combined_30$submissions),
              highlightOptions = highlightOptions(
                weight = 6,
                color = "red", 
                fillOpacity = 0.5, 
                bringToFront = TRUE),
              label = paste("Parish:", data_combined_30$Parish, "(Click for Parish Details)")) %>%
 
  #addCircleMarkers(data = circles_1, group = "Population Weighted Village Centroids", color = "blue", label = ~as.character(village), options = leafletOptions(pane = "borders2"), popup = paste
  #("Village:", circles_1$village, "<br>",
  #  "Parish:", circles_1$parish, "<br>", 
  #"Subcounty:", circles_1$subcounty)) %>%
  
  setView( lng = 33.22921, lat = 0.5724458, zoom = 11)

submissions30 <- borders(submissions30)
