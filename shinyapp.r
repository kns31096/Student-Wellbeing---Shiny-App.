library(shiny)
library(tidyverse)

# Load dashboard data

project_folder <- "C:/Users/kristina_solen/Documents/Student_WellBeing_Shiny"

weekly_means <- read.csv(
  file.path(project_folder, "weekly_means.csv"),
  check.names = FALSE
)

correlation_matrix <- read.csv(
  file.path(project_folder, "correlation_matrix.csv"),
  row.names = 1,
  check.names = FALSE
)

pca_data <- read.csv(
  file.path(project_folder, "pca_data.csv")
)

pca_loadings <- read.csv(
  file.path(project_folder, "pca_loadings.csv")
)


# User Interface
ui <- fluidPage(
  
  tags$head(
    tags$style(HTML("
      
      body {
        background-color: #F5F3EC;
        color: #34443B;
        font-family: 'Segoe UI', sans-serif;
        font-size: 15px;
      }

      .container-fluid {
        padding: 30px 45px;
      }

      h1, h2, h3, h4 {
        color: #34443B;
        font-weight: 600;
      }

      h1 {
        font-size: 32px;
      }

      h3 {
        margin-top: 22px;
        margin-bottom: 14px;
      }

      p {
        line-height: 1.7;
        color: #59645A;
      }

      .nav-tabs {
        border-bottom: 2px solid #D9DFD3;
        margin-top: 25px;
      }

      .nav-tabs > li > a {
        color: #596A59;
        font-weight: 600;
        border: none;
        border-radius: 8px 8px 0 0;
        padding: 12px 20px;
      }

      .nav-tabs > li > a:hover {
        background-color: #E8EBE2;
        border: none;
      }

      .nav-tabs > li.active > a,
      .nav-tabs > li.active > a:hover,
      .nav-tabs > li.active > a:focus {
        background-color: #879782;
        color: white;
        border: none;
      }

      .well {
        background-color: #FFFFFF;
        border: 1px solid #E2E5DC;
        border-radius: 12px;
        box-shadow: 0 3px 10px rgba(52, 68, 59, 0.05);
        padding: 22px;
      }

      hr {
        border-top: 1px solid #D9DFD3;
        margin-top: 28px;
        margin-bottom: 28px;
      }

      .tab-content {
        padding-top: 20px;
      }

    "))
  ),
  
  titlePanel("Understanding Student Wellbeing"),
  
  h3("An Interactive Exploration of Student Wellbeing"),
  
  p("Explore student wellbeing, emotional health,
    learning readiness, and perceived adult support."),
  
  tabsetPanel(
    
    # OVERVIEW TAB
    tabPanel(
      "Overview",
      
      h3("Student Wellbeing at a Glance"),
      
      fluidRow(
        column(3, wellPanel(
          h3("236"),
          p("Student-Week Responses")
        )),
        column(3, wellPanel(
          h3("57"),
          p("Unique Students")
        )),
        column(3, wellPanel(
          h3("5"),
          p("Weeks Observed")
        )),
        column(3, wellPanel(
          h3("6"),
          p("Wellbeing Indicators")
        ))
      ),
      
      hr(),
      
      h3("About This Project"),
      
      p("This project examines student-reported wellbeing among
        8th-grade students over a five-week observation period.
        Using weekly check-in surveys, the project explores how
        students perceive their emotional wellbeing, stress levels,
        learning readiness, focus, and support within the school
        environment."),
      
      p("The goal is to better understand patterns in student
        wellbeing and explore how different aspects of students'
        experiences relate to one another. This interactive
        dashboard provides a way to examine these patterns and
        communicate findings that may help inform conversations
        about student support and school climate."),
      
      hr(),
      
      h3("Data Source & Collection"),
      
      p("The data came from weekly student wellbeing check-in
        surveys administered to 8th-grade students."),
      
      tags$ul(
        tags$li(tags$strong("Population: "), "8th-grade students"),
        tags$li(tags$strong("Collection Period: "),
                "October 23 – November 20, 2026"),
        tags$li(tags$strong("Data Source: "),
                "Weekly student self-report surveys"),
        tags$li(tags$strong("Measurement: "),
                "Six wellbeing indicators measured on a five-point Likert scale"),
        tags$li(tags$strong("Analysis Sample: "),
                "236 student-week responses from 57 unique students")
      ),
      
      p("Responses were analyzed in aggregate. The number of
        participating students varied across the five survey weeks."),
      
      hr(),
      
      h3("Key Findings"),
      
      tags$ul(
        tags$li(
          tags$strong("Calmness increased over time: "),
          "Average reported calmness rose from 3.33 during the
          first week to 3.58 during the final week."
        ),
        tags$li(
          tags$strong("Learning indicators were connected: "),
          "Learning readiness and ability to focus showed a
          positive relationship."
        ),
        tags$li(
          tags$strong("Support and help-seeking were connected: "),
          "Perceived adult support showed a strong positive
          relationship with comfort asking for help."
        ),
        tags$li(
          tags$strong("A common wellbeing dimension emerged: "),
          "The first principal component explained 69.88% of
          the total variation across the six wellbeing indicators."
        )
      ),
      
      hr(),
      
      h4("Explore the Dashboard"),
      
      p("Use the tabs above to explore weekly wellbeing trends,
        relationships among indicators, and principal component
        analysis. Each section provides a different perspective
        on the student wellbeing data.")
    ),
    
    
    # WELLBEING TRENDS TAB
    tabPanel(
      "Wellbeing Trends",
      
      h3("Weekly Student Participation"),
      
      p("The number of students submitting a weekly check-in
        varied throughout the observation period. The graph
        below shows the number of unique student responses
        collected each week."),
      
      plotOutput("weekly_participation", height = "350px"),
      
      hr(),
      
      h3("Wellbeing Across Five Weeks"),
      
      p("This section examines how student-reported wellbeing
        changed across the five-week observation period. The
        line graph displays the average response for each of
        the six wellbeing indicators."),
      
      plotOutput("wellbeing_trends", height = "450px"),
      
      hr(),
      
      h3("Understanding the Trends"),
      
      h4("What Did We Observe?"),
      
      tags$ul(
        tags$li(
          tags$strong("Calmness: "),
          "Average reported calmness increased from 3.33
          during the first week to 3.58 during the final week."
        ),
        tags$li(
          tags$strong("Adult Support: "),
          "Students generally reported increasing perceptions
          of support from adults at school."
        ),
        tags$li(
          tags$strong("Comfort Asking for Help: "),
          "Average comfort asking for help increased overall
          across the observation period."
        ),
        tags$li(
          tags$strong("Learning Readiness and Focus: "),
          "Both indicators remained relatively stable across
          the five weeks."
        ),
        tags$li(
          tags$strong("Lower Stress: "),
          "Responses fluctuated throughout the observation
          period rather than following a consistent trend."
        )
      ),
      
      hr(),
      
      h3("How to Read the Data"),
      
      p("Each indicator was measured using a five-point
        Likert scale, with responses ranging from 1 to 5.
        Higher averages represent more favorable responses
        for the indicators displayed."),
      
      p("The stress question was reverse-coded before
        analysis. Therefore, a higher Lower Stress score
        represents lower reported stress."),
      
      p("Weekly averages represent the students who
        participated during each respective week. Because
        participation varied, these trends should be
        interpreted as overall weekly patterns rather
        than evidence of individual student improvement.")
    ),
    
    # RELATIONSHIPS TAB
    tabPanel(
      "Relationships",
      
      h3("Relationships Among Wellbeing Indicators"),
      
      p("This section explores how different dimensions of student
        wellbeing are connected. Correlation analysis helps identify
        whether students who report higher scores on one indicator
        also tend to report higher scores on another."),
      
      plotOutput("correlation_heatmap", height = "600px"),
      
      p("The heatmap displays Pearson correlation coefficients.
        Values closer to 1 indicate stronger positive relationships,
        while values closer to 0 indicate weaker relationships."),
      
      hr(),
      
      h3("Strongest Relationships"),
      
      p("Several wellbeing indicators demonstrated strong positive
        relationships across the student-week observations."),
      
      tags$ul(
        tags$li(
          tags$strong("Calmness and Help-Seeking (r = 0.77): "),
          "Students reporting greater calmness also tended to report
          greater comfort asking for help."
        ),
        tags$li(
          tags$strong("Adult Support and Help-Seeking (r = 0.77): "),
          "Students who perceived greater support from adults also
          tended to feel more comfortable asking for help."
        ),
        tags$li(
          tags$strong("Calmness and Focus (r = 0.76): "),
          "Higher reported calmness was associated with greater
          ability to focus."
        ),
        tags$li(
          tags$strong("Learning Readiness and Help-Seeking (r = 0.74): "),
          "Students reporting greater readiness to learn also tended
          to report greater comfort asking for help."
        )
      ),
      
      hr(),
      
      h3("Looking Within Individual Students"),
      
      p("Because students completed check-ins across multiple weeks,
        repeated-measures correlation was also used to examine how
        wellbeing indicators moved together within individual
        students over time."),
      
      p("Unlike the overall Pearson correlations, this approach
        focuses on within-student relationships across repeated
        observations."),
      
      tableOutput("rmcorr_table"),
      
      p("The five strongest within-student relationships are shown
        above. All 15 tested relationships were positive and
        remained statistically significant after Benjamini-Hochberg
        adjustment."),
      
      hr(),
      
      h3("Key Takeaways"),
      
      p("The findings suggest that student wellbeing indicators
        are interconnected rather than operating independently.
        Calmness, perceived adult support, and comfort asking for
        help were particularly connected in the overall analysis."),
      
      p("The repeated-measures results also show that learning
        readiness, focus, stress, and help-seeking tend to move
        together within individual students over time."),
      
      p("These findings identify associations, not cause-and-effect
        relationships. They do not establish that one wellbeing
        indicator directly causes a change in another.")
    ),
    
    
    # PCA TAB
    tabPanel(
      "PCA",
      
      h3("Principal Component Analysis"),
      
      p("Principal Component Analysis (PCA) is a statistical
        technique used to identify patterns among related
        variables and summarize information into a smaller
        number of components."),
      
      p("In this project, PCA was used to explore whether the
        six student wellbeing indicators shared broader
        underlying patterns."),
      
      hr(),
      
      h3("Variance Explained"),
      
      p("The scree plot displays the proportion of total
        variation explained by each principal component."),
      
      plotOutput("pca_scree", height = "400px"),
      
      h4("What Does This Tell Us?"),
      
      tags$ul(
        tags$li(
          tags$strong("PC1 (69.88%): "),
          "The first component accounts for the largest
          proportion of variation across the six indicators."
        ),
        tags$li(
          tags$strong("PC2 (11.74%): "),
          "The second component explains additional variation
          beyond the first component."
        ),
        tags$li(
          tags$strong("Combined: "),
          "The first two components explain 81.62% of the
          total variation in the data."
        )
      ),
      
      hr(),
      
      h3("Understanding the Component Loadings"),
      
      p("The loading plot illustrates how strongly each
        wellbeing indicator contributes to the first two
        principal components."),
      
      plotOutput("pca_loadings_plot", height = "450px"),
      
      h4("Interpreting the Components"),
      
      tags$ul(
        tags$li(
          tags$strong("PC1: "),
          "All six wellbeing indicators have positive loadings,
          suggesting that PC1 represents a broad shared
          wellbeing dimension."
        ),
        tags$li(
          tags$strong("PC2: "),
          "The reverse-coded stress indicator has a strong
          negative loading (-0.907), making it the primary
          indicator distinguishing the second component."
        )
      ),
      
      hr(),
      
      h3("Key Takeaways"),
      
      p("The PCA results suggest that the six wellbeing
        indicators share a substantial amount of common
        variation. Rather than behaving as completely
        independent measures, the indicators appear to
        reflect an overarching dimension of student wellbeing."),
      
      p("The second component captures a different pattern,
        driven primarily by the reverse-coded stress indicator."),
      
      hr(),
      
      h3("Limitations"),
      
      p("PCA is an exploratory technique and does not establish
        cause-and-effect relationships. The analysis uses
        five-point Likert-scale responses collected repeatedly
        from students, so the results should be interpreted
        with consideration of the measurement scale and
        repeated observations.")
    ),
    
  )
)

# Server
server <- function(input, output, session) {
  
  # Weekly wellbeing trends
  output$wellbeing_trends <- renderPlot({
    
    weekly_long <- weekly_means %>%
      pivot_longer(
        cols = -date,
        names_to = "Indicator",
        values_to = "Average"
      ) %>%
      mutate(
        date = as.Date(date),
        Indicator = recode(
          Indicator,
          "I felt calm this week." = "Calmness",
          "stress_reversed" = "Lower Stress",
          "I felt ready to learn this week." = "Learning Readiness",
          "I was able to focus this week." = "Focus",
          "I felt supported by adults at school this week." = "Adult Support",
          "I felt comfortable asking for help at school this week." = "Help-Seeking"
        )
      )
    
    ggplot(
      weekly_long,
      aes(x = date, y = Average, color = Indicator, group = Indicator)
    ) +
      geom_line(linewidth = 1.1) +
      geom_point(size = 2.8) +
      scale_y_continuous(
        limits = c(1, 5),
        breaks = 1:5
      ) +
      scale_x_date(
        date_labels = "%b %d",
        breaks = sort(unique(weekly_long$date))
      ) +
      labs(
        title = "Student Wellbeing Across Five Weeks",
        subtitle = "Average weekly responses across six wellbeing indicators",
        x = "Survey Week",
        y = "Average Response (1–5)",
        color = "Wellbeing Indicator"
      ) +
      theme_minimal(base_size = 13) +
      theme(
        legend.position = "bottom",
        legend.title = element_text(face = "bold"),
        plot.title = element_text(face = "bold"),
        axis.text.x = element_text(angle = 0)
      )
  })
  
  
  # Correlation heatmap
  output$correlation_heatmap <- renderPlot({
    
    correlation_long <- as.data.frame(
      as.table(as.matrix(correlation_matrix))
    ) %>%
      mutate(
        Var1 = recode(
          as.character(Var1),
          "I felt calm this week." = "Calmness",
          "stress_reversed" = "Lower Stress",
          "I felt ready to learn this week." = "Learning Readiness",
          "I was able to focus this week." = "Focus",
          "I felt supported by adults at school this week." = "Adult Support",
          "I felt comfortable asking for help at school this week." = "Help-Seeking"
        ),
        Var2 = recode(
          as.character(Var2),
          "I felt calm this week." = "Calmness",
          "stress_reversed" = "Lower Stress",
          "I felt ready to learn this week." = "Learning Readiness",
          "I was able to focus this week." = "Focus",
          "I felt supported by adults at school this week." = "Adult Support",
          "I felt comfortable asking for help at school this week." = "Help-Seeking"
        )
      )
    
    indicator_order <- c(
      "Calmness",
      "Lower Stress",
      "Learning Readiness",
      "Focus",
      "Adult Support",
      "Help-Seeking"
    )
    
    correlation_long$Var1 <- factor(
      correlation_long$Var1,
      levels = indicator_order
    )
    
    correlation_long$Var2 <- factor(
      correlation_long$Var2,
      levels = indicator_order
    )
    
    ggplot(
      correlation_long,
      aes(x = Var1, y = Var2, fill = Freq)
    ) +
      geom_tile(color = "white") +
      geom_text(aes(label = round(Freq, 2)), size = 4) +
      scale_fill_gradient2(
        low = "steelblue",
        mid = "white",
        high = "firebrick",
        midpoint = 0,
        limits = c(-1, 1)
      ) +
      labs(
        title = "Relationships Among Wellbeing Indicators",
        subtitle = "Pearson correlation coefficients",
        x = NULL,
        y = NULL,
        fill = "Correlation"
      ) +
      theme_minimal(base_size = 12) +
      theme(
        axis.text.x = element_text(
          angle = 35,
          hjust = 1
        ),
        axis.text.y = element_text(size = 10),
        plot.title = element_text(face = "bold")
      )
  })
  
  
  # Repeated-measures correlation results
  output$rmcorr_table <- renderTable({
    
    rmcorr_results <- data.frame(
      Relationship = c(
        "Learning Readiness & Focus",
        "Lower Stress & Help-Seeking",
        "Focus & Help-Seeking",
        "Adult Support & Help-Seeking",
        "Learning Readiness & Help-Seeking"
      ),
      Correlation = c(
        0.516,
        0.497,
        0.485,
        0.457,
        0.443
      )
    )
    
    rmcorr_results %>%
      mutate(
        Correlation = round(Correlation, 3)
      )
    
  },
  striped = TRUE,
  bordered = TRUE,
  spacing = "m",
  align = "l"
  )
  
  # PCA Loading Plot
  output$pca_loadings_plot <- renderPlot({
    
    loading_data <- pca_loadings
    
    loading_data$Indicator <- c(
      "Calmness",
      "Lower Stress",
      "Learning Readiness",
      "Focus",
      "Adult Support",
      "Comfort Asking for Help"
    )
    
    ggplot(
      loading_data,
      aes(x = PC1, y = PC2, label = Indicator)
    ) +
      geom_hline(yintercept = 0, linetype = "dashed") +
      geom_vline(xintercept = 0, linetype = "dashed") +
      geom_point(size = 3, color = "steelblue") +
      geom_text(vjust = -0.8, size = 3.5) +
      labs(
        title = "PCA Loading Plot",
        x = "PC1 (69.88%)",
        y = "PC2 (11.74%)"
      ) +
      theme_minimal()
  })
  
  # Overall wellbeing by indicator
  output$overall_wellbeing <- renderPlot({
    
    overall_means <- weekly_means %>%
      pivot_longer(
        cols = -date,
        names_to = "Indicator",
        values_to = "Average"
      ) %>%
      group_by(Indicator) %>%
      summarise(
        Average = mean(Average, na.rm = TRUE),
        .groups = "drop"
      ) %>%
      mutate(
        Indicator = recode(
          Indicator,
          "I felt calm this week." = "Calmness",
          "stress_reversed" = "Lower Stress",
          "I felt ready to learn this week." = "Learning Readiness",
          "I was able to focus this week." = "Focus",
          "I felt supported by adults at school this week." = "Adult Support",
          "I felt comfortable asking for help at school this week." = "Comfort Asking for Help"
        )
      )
    
    ggplot(
      overall_means,
      aes(x = reorder(Indicator, Average), y = Average)
    ) +
      geom_col(fill = "steelblue", width = 0.7) +
      coord_flip() +
      scale_y_continuous(
        limits = c(1, 5),
        breaks = 1:5
      ) +
      labs(
        title = "Average Wellbeing Across Five Weeks",
        x = NULL,
        y = "Average Response"
      ) +
      theme_minimal()
  })
  
  # Weekly student participation
  output$weekly_participation <- renderPlot({
    
    participation_data <- data.frame(
      Week = c("Oct 23", "Oct 30", "Nov 6", "Nov 13", "Nov 20"),
      Students = c(52, 48, 47, 44, 45)
    )
    
    participation_data$Week <- factor(
      participation_data$Week,
      levels = participation_data$Week
    )
    
    ggplot(
      participation_data,
      aes(x = Week, y = Students)
    ) +
      geom_col(fill = "steelblue", width = 0.65) +
      geom_text(
        aes(label = Students),
        vjust = -0.6,
        size = 4
      ) +
      scale_y_continuous(
        limits = c(0, 60),
        breaks = seq(0, 60, 10),
        expand = expansion(mult = c(0, 0.08))
      ) +
      labs(
        title = "Unique Student Responses by Week",
        x = "Survey Week",
        y = "Number of Students"
      ) +
      theme_minimal(base_size = 13) +
      theme(
        plot.title = element_text(face = "bold")
      )
  })
  
  # PCA Scree Plot
  output$pca_scree <- renderPlot({
    
    variance_explained <- c(
      0.6988, 0.1174, 0.0686,
      0.0466, 0.0375, 0.0311
    )
    
    scree_data <- data.frame(
      Component = paste0("PC", 1:6),
      Variance = variance_explained
    )
    
    ggplot(scree_data, aes(x = Component, y = Variance)) +
      geom_col(fill = "steelblue") +
      geom_text(
        aes(label = scales::percent(Variance, accuracy = 0.1)),
        vjust = -0.5
      ) +
      labs(
        title = "PCA Scree Plot",
        x = "Principal Component",
        y = "Variance Explained"
      ) +
      theme_minimal()
  })
}

# Run Application
shinyApp(ui = ui, server = server)
