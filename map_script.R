# Load the required libraries for mapping and spatial data manipulation
library(leaflet)
library(sp)
library(sf)

# Load the shapefile and name it 'countries'
countries <- st_read('C:\Users\ASUS\Desktop\ESU25_Distant_Reading-main\R Second Week\Mapping\esu_travels_mp\network_travel\network_travel.shp')

# Read the CSV file containing pizzeria data
data <- read.csv("data/csv/nodes.csv")

map <- leaflet() %>% 
  ## Add the base map layer
  ##addTiles() %>%
  ## Example of a base map using OpenStreetMap tiles
  addProviderTiles(providers$OpenStreetMap)  %>% 

  setView(lng = 60.27444399596726, 
          lat = 27.808314896631217, 
          zoom = 2 ) %>%
  
  addMarkers(data = data,
             lng = ~lng, 
             lat = ~lat,
             group = "Travellers",
             popup = ~paste("<b>", label, "</b><br><br>",
                            "This city or person received/did <b>", weight, "</b> travels")) %>% 
     
  ## Add a polygon layer representing countries with a label
  addPolygons(data = countries, 
              color = "#008000", 
              weight = 1, 
              smoothFactor = 0,
              group = "Network",
              label = ~paste("This is the travel:", countries$Name, "that was repeated for", countries$Travels, "time(s)")) %>%
  
  ## Add a legend to the top right of the map with custom colors and labels
  addLegend("topright", 
            colors = c("transparent"), 
            labels = c("Giovanni Pietro Vitali - giovannipietrovitali@gmail.com"),
            title = "Map of travelers") %>%
  
  addMiniMap("bottomright") %>%
  
  ## Add layer control allowing users to toggle between overlay groups
  addLayersControl(overlayGroups = c("Travellers", 'Network'),
                   options = layersControlOptions(collapsed = TRUE))

map  
