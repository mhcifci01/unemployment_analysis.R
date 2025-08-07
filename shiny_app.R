
library(shiny)
library(tidyverse)
library(ggplot2)

# Sample data
unemployment_data <- tibble::tibble(
  year = rep(2019:2023, each = 2),
  gender = rep(c("Male", "Female"), times = 5),
  unemployment_rate = c(10.1, 13.0, 11.3, 14.7, 9.8, 13.4, 8.9, 12.2, 8.2, 11.5)
)

ui <- fluidPage(
  titlePanel("Unemployment Rate in Turkey by Gender"),
  sidebarLayout(
    sidebarPanel(
      checkboxGroupInput("selected_gender", "Select Gender:",
                         choices = unique(unemployment_data$gender),
                         selected = unique(unemployment_data$gender))
    ),
    mainPanel(
      plotOutput("unemploymentPlot")
    )
  )
)

server <- function(input, output) {
  output$unemploymentPlot <- renderPlot({
    filtered_data <- unemployment_data %>%
      filter(gender %in% input$selected_gender)

    ggplot(filtered_data, aes(x = year, y = unemployment_rate, fill = gender)) +
      geom_bar(stat = "identity", position = "dodge") +
      labs(
        title = "Unemployment Rate in Turkey by Gender (2019–2023)",
        x = "Year",
        y = "Unemployment Rate (%)",
        fill = "Gender"
      ) +
      theme_minimal()
  })
}

shinyApp(ui = ui, server = server)
