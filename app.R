# ------------------------------------------------
# Load Libraries
# ------------------------------------------------
library(dplyr)
library(leaflet)
library(leaflet.extras)
library(leaflet.extras2)
library(leaflegend)
library(leafpop)
library(leafsync)
library(geojsonsf)
library(stringr)
library(shiny)
library(htmlwidgets)
library(sf)
library(shinymanager)
library(config)
library(shinyWidgets)
library(mapview)
library(RColorBrewer)
library(terra)
library(raster)
library(ggplot2)
library(tidyr)
library(lubridate)
library(DT)
library(argonR)
library(argonDash)
library(waiter)
library(purrr)
library(bslib)
library(shinyjs)

source("global.R")

# -----------------------------------------------
# UI
# -----------------------------------------------

ui <- argonDashPage(
  title = "Busoga Project",
  sidebar = argonDashSidebar(
    size = "md",background = "default",
    vertical = FALSE,skin = "light",
    id="my_sidebar",
    brand_logo = "Busoga Project logo.png"
  ),
  body = argonDashBody(
    
    useWaiter(),
    
    useShinyjs(),
    
    waiterShowOnLoad(html = tags$div(
      tags$h1("Busoga Project Dashboard",style="color:white; font-size: 3.2rem !important;  font-weight: bold !important;")
      ,spin_flower(),tags$div("Loading...")),color = "#172b4d"),
    autoWaiter(html =spin_loaders(39,color = "#172b4d"),fadeout = TRUE,color = "white" ),
    
    tags$head(
      tags$style(HTML("
        /* custom CSS to align tabs horizontally */
        .flex-column {
    flex-direction: row !important;
                    }              
                      "))
    ),
    
    tags$head(
      tags$style(HTML("
        .watermark {
          position: fixed;
        top: 0px;
        transform: translateY(-100%);
        transform: translateX(-5%);
        opacity: 0.4; /* Transparency */
        z-index: -1; 
        pointer-events: none; /* Let clicks pass through */
        white-space: nowrap;
        }
        .content {
        padding-top: 30px; /* Adjust based on watermark height */
      }
      "))
    ),
    div(class = "watermark", img(src = "watermark9.jpg")),
      
                   tags$br(), # Inserts a line break
                   tags$br(), # Inserts a line break
                   
                   argonCard(width = 12,shadow = TRUE,status = 'default', background_color = 'default',
                             
                             argonCard(width = 12,shadow = TRUE,status = 'default', background_color = 'Light',
                                       argonRow(
                                         argonColumn(width = 12,
                                                     tags$head(tags$style(".btn-default {
    width: 49%; display: inline-block; margin-top: 5px; }")),
                                                     
                                                     tags$div(
                                                       
                                                       div(
                                                         
                                                         actionButton("births30", label = "Birth Counts - Last 30 Days", style = "color: #5970FF; background-color: white;", class = "beveled-button", icon = icon("map"), width = "100%"),
                                                         actionButton("pregnancies30", label = "Pregnancy Counts - Last 30 Days", style = "color: #5970FF; background-color: white;", class = "beveled-button", icon = icon("map"), width = "100%"),
                                                         actionButton("submissions30", label = "Submission Counts - Last 30 Days", style = "color: #5970FF; background-color: white;", class = "beveled-button", icon = icon("map"), width = "100%"),
                                                         actionButton("mm30", label = "Spinal Defect Counts - Last 30 Days", style = "color: #5970FF; background-color: white;", class = "beveled-button", icon = icon("map"), width = "100%")
                                                         
                                                         
                                                       )
                                                     )
                                                     
                                         )
                                       )
                             ),
                             
                             #************ births ***************# 
                             
                             shinyjs::hidden(div(id = "map1_30", 
                                                 
                                                 tagList(
                                                   
                                                   
                                                   argonRow(
                                                     argonColumn(width = 12,
                                                                 tags$head(tags$style(".btn-default {
    width: 49%; display: inline-block; margin-top: 5px; }")),
                                                                 
                                                                 tags$div(
                                                                   style = "text-align: center; border: 1px solid white; padding: 10px; border-radius: 5px;",
                                                                   h4("Birth Counts - Last 30 Days", style = "color: white; font-size: 24px;"),
                                                                   div(
                                                                     leafletOutput("bths30", height = 700)
                                                                   )
                                                                   
                                                                   
                                                                 )
                                                                 
                                                     )
                                                   )
                                                   
                                                   
                                                   
                                                 )
                                                 
                             )),
                             
                             #************ submissions ***************# 
                             
                             shinyjs::hidden(div(id = "map2_30", 
                                                 
                                                 tagList(
                                                   
                                                   
                                                   argonRow(
                                                     argonColumn(width = 12,
                                                                 tags$head(tags$style(".btn-default {
    width: 49%; display: inline-block; margin-top: 5px; }")),
                                                                 
                                                                 tags$div(
                                                                   style = "text-align: center; border: 1px solid white; padding: 10px; border-radius: 5px;",
                                                                   h4("Submission Counts - Last 30 Days", style = "color: white; font-size: 24px;"),
                                                                   div(
                                                                     leafletOutput("submissions30", height = 700)
                                                                   )
                                                                   
                                                                   
                                                                 )
                                                                 
                                                     )
                                                   )
                                                   
                                                   
                                                   
                                                 )
                                                 
                             )),
                             
                             #************ pregnancies ***************# 
                             
                             shinyjs::hidden(div(id = "map3_30", 
                                                 
                                                 tagList(
                                                   
                                                   
                                                   argonRow(
                                                     argonColumn(width = 12,
                                                                 tags$head(tags$style(".btn-default {
    width: 49%; display: inline-block; margin-top: 5px; }")),
                                                                 
                                                                 tags$div(
                                                                   style = "text-align: center; border: 1px solid white; padding: 10px; border-radius: 5px;",
                                                                   h4("Pregnancy Counts - Last 30 Days", style = "color: white; font-size: 24px;"),
                                                                   div(
                                                                     leafletOutput("pregnancies30", height = 700)
                                                                   )
                                                                   
                                                                   
                                                                 )
                                                                 
                                                     )
                                                   )
                                                   
                                                   
                                                   
                                                 )
                                                 
                             )),
                             
                             #************ mm ***************# 
                             
                             shinyjs::hidden(div(id = "map7_30", 
                                                 
                                                 tagList(
                                                   
                                                   
                                                   argonRow(
                                                     argonColumn(width = 12,
                                                                 tags$head(tags$style(".btn-default {
    width: 49%; display: inline-block; margin-top: 5px; }")),
                                                                 
                                                                 tags$div(
                                                                   style = "text-align: center; border: 1px solid white; padding: 10px; border-radius: 5px;",
                                                                   h4("Spinal Defect Counts - Last 30 Days", style = "color: white; font-size: 24px;"),
                                                                   div(
                                                                     leafletOutput("mm30", height = 700)
                                                                   )
                                                                   
                                                                   
                                                                 )
                                                                 
                                                     )
                                                   )
                                                   
                                                   
                                                   
                                                 )
                                                 
                             ))
                             
                             
                             
                             
                             
                   ),
                   
                   tags$br(),
                   tags$br(), # Inserts a line break
                   tags$br() # Inserts a line break
    
  )
  
)


ui <- secure_app(# customizations for login page
  tags_top = tags$div(
    h1("Welcome", style = "text-align:center; color:#2c3e50;"),
  ),
  
  theme = bs_theme(
    version = 5,
    bootswatch = "flatly",
    base_font = font_google("Poppins")
  ),ui)   

# ------------------------------------------------
# Server
# ------------------------------------------------

server <- function(input, output, session) {
  
  # Load credentials list
  conf <- config::get("credentials", file = "config.yml")
  # Convert list of lists -> data.frame
  credentials <- do.call(rbind, lapply(conf, as.data.frame, stringsAsFactors = FALSE))
  
  # check_credentials returns a function to authenticate users
  res_auth <- secure_server(
    check_credentials = check_credentials(credentials)
  )
  #hide the loading page 
  waiter_hide()
  
  source("./Data/getODKnew_live.R")
  
  source("./Data/newdata30.R")
  source("./Data/prepMaps30.R")
  
  action_performed <- reactiveVal(FALSE) # use reactive values to avoid loading scripts more than once
  
  #************ map1_30 ***************# 
  
  observeEvent(input$births30, { # define what happens when you press this button
    
    # Change color of action buttons
    runjs('document.getElementById("births30").style.backgroundColor = "#5970FF";')
    runjs('document.getElementById("births30").style.color = "white";')
    runjs('document.getElementById("submissions30").style.backgroundColor = "white";')
    runjs('document.getElementById("submissions30").style.color = "#5970FF";')
    runjs('document.getElementById("pregnancies30").style.backgroundColor = "white";')
    runjs('document.getElementById("pregnancies30").style.color = "#5970FF";')
    runjs('document.getElementById("mm30").style.backgroundColor = "white";')
    runjs('document.getElementById("mm30").style.color = "#5970FF";')
    
    # hide other maps
    shinyjs::hide("map2_30") 
    shinyjs::hide("map3_30")
    shinyjs::hide("map7_30")
    
    shinyjs::show("map1_30") # show maps
    
    # only load scripts once
    if (!action_performed()) { 
      source("./modules/births30.R")
      
      output$bths30 <- renderLeaflet({
        
        bths30
        
      })
      
    }
    
    
    
  })
  
  #************ map2_30 ***************# 
  
  observeEvent(input$submissions30, { # define what happens when you press this button
    
    # Change color of action buttons
    runjs('document.getElementById("submissions30").style.backgroundColor = "#5970FF";')
    runjs('document.getElementById("submissions30").style.color = "white";')
    runjs('document.getElementById("births30").style.backgroundColor = "white";')
    runjs('document.getElementById("births30").style.color = "#5970FF";')
    runjs('document.getElementById("pregnancies30").style.backgroundColor = "white";')
    runjs('document.getElementById("pregnancies30").style.color = "#5970FF";')
    runjs('document.getElementById("mm30").style.backgroundColor = "white";')
    runjs('document.getElementById("mm30").style.color = "#5970FF";')
    
    # hide other maps
    shinyjs::hide("map1_30") 
    shinyjs::hide("map3_30")
    shinyjs::hide("map7_30")
    
    shinyjs::show("map2_30") # show maps
    
    # only load scripts once
    if (!action_performed()) { 
      source("./modules/submissions30.R")
      
      output$submissions30 <- renderLeaflet({
        
        submissions30
        
      })
    }
    
    
    
  })
  
  #************ map3_30 ***************# 
  
  observeEvent(input$pregnancies30, { # define what happens when you press this button
    
    # Change color of action buttons
    runjs('document.getElementById("pregnancies30").style.backgroundColor = "#5970FF";')
    runjs('document.getElementById("pregnancies30").style.color = "white";')
    runjs('document.getElementById("submissions30").style.backgroundColor = "white";')
    runjs('document.getElementById("submissions30").style.color = "#5970FF";')
    runjs('document.getElementById("births30").style.backgroundColor = "white";')
    runjs('document.getElementById("births30").style.color = "#5970FF";')
    runjs('document.getElementById("mm30").style.backgroundColor = "white";')
    runjs('document.getElementById("mm30").style.color = "#5970FF";')
    
    # hide other maps
    shinyjs::hide("map2_30") 
    shinyjs::hide("map1_30")
    shinyjs::hide("map7_30")
    
    shinyjs::show("map3_30") # show maps
    
    # only load scripts once
    if (!action_performed()) { 
      source("./modules/pregnancies30.R")
      output$pregnancies30 <- renderLeaflet({
        
        pregnancies30
        
      })
    }
    
    
    
  })
  
  #************ map7_30 ***************# 
  
  observeEvent(input$mm30, { # define what happens when you press this button
    
    # Change color of action buttons
    runjs('document.getElementById("mm30").style.backgroundColor = "#5970FF";')
    runjs('document.getElementById("mm30").style.color = "white";')
    runjs('document.getElementById("submissions30").style.backgroundColor = "white";')
    runjs('document.getElementById("submissions30").style.color = "#5970FF";')
    runjs('document.getElementById("pregnancies30").style.backgroundColor = "white";')
    runjs('document.getElementById("pregnancies30").style.color = "#5970FF";')
    runjs('document.getElementById("births30").style.backgroundColor = "white";')
    runjs('document.getElementById("births30").style.color = "#5970FF";')
    
    # hide other maps
    shinyjs::hide("map2_30") 
    shinyjs::hide("map3_30")
    shinyjs::hide("map1_30")
    
    shinyjs::show("map7_30") # show maps
    
    # only load scripts once
    if (!action_performed()) { 
      source("./modules/mm30.R")
      output$mm30 <- renderLeaflet({
        
        mm30
        
      })
    }
    
    
    
  })
  
  
}

# ------------------------------------------------
# Run App
# ------------------------------------------------
shinyApp(ui, server)

