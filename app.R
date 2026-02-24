# app.R
# March Madness Men v1 (Baseline Elo) - Shiny MVP (safe version)

library(shiny)

# ---------- Helpers ----------
safe_read_csv <- function(path) {
  if (!file.exists(path)) return(NULL)
  tryCatch(
    read.csv(path, stringsAsFactors = FALSE),
    error = function(e) NULL
  )
}

safe_read_text <- function(path) {
  if (!file.exists(path)) return(NULL)
  tryCatch(
    paste(readLines(path, warn = FALSE), collapse = "\n"),
    error = function(e) NULL
  )
}

# ---------- File paths ----------
team_path <- "outputs/team_elo_final.csv"
pred_path <- "outputs/game_predictions_holdout.csv"
summary_path <- "outputs/summary.txt"

# ---------- Read data ----------
team_elo <- safe_read_csv(team_path)
preds <- safe_read_csv(pred_path)
summary_txt <- safe_read_text(summary_path)

# ---------- UI ----------
ui <- fluidPage(
  titlePanel("March Madness Men v1 (Baseline Elo)"),
  
  fluidRow(
    column(
      width = 6,
      h3("Current Evaluation"),
      tags$ul(
        tags$li("Seasons used: 2022-2025"),
        tags$li("Holdout season: 2025"),
        tags$li("Holdout games: 5641"),
        tags$li("Mean logloss: 0.5767")
      )
    ),
    column(
      width = 6,
      h3("File Check"),
      tags$ul(
        tags$li(paste("outputs folder exists:", dir.exists("outputs"))),
        tags$li(paste("team file exists:", file.exists(team_path))),
        tags$li(paste("pred file exists:", file.exists(pred_path))),
        tags$li(paste("summary file exists:", file.exists(summary_path)))
      )
    )
  ),
  
  hr(),
  
  tabsetPanel(
    tabPanel(
      "Team Elo",
      br(),
      textInput("team_search", "Search team name (optional):", value = ""),
      if (is.null(team_elo)) {
        tags$p(style = "color:red;", "Could not load outputs/team_elo_final.csv")
      } else {
        tagList(
          tags$p(paste("Rows:", nrow(team_elo), "Cols:", ncol(team_elo))),
          tableOutput("team_table")
        )
      }
    ),
    
    tabPanel(
      "Holdout Predictions",
      br(),
      textInput("pred_search", "Search text (optional):", value = ""),
      if (is.null(preds)) {
        tags$p(style = "color:red;", "Could not load outputs/game_predictions_holdout.csv")
      } else {
        tagList(
          tags$p(paste("Rows:", nrow(preds), "Cols:", ncol(preds))),
          tableOutput("preds_table")
        )
      }
    ),
    
    tabPanel(
      "Outputs Folder Files",
      br(),
      tableOutput("files_table")
    ),
    
    tabPanel(
      "Summary.txt Preview",
      br(),
      if (is.null(summary_txt)) {
        tags$p(style = "color:red;", "Could not load outputs/summary.txt (optional)")
      } else {
        tags$pre(style = "white-space: pre-wrap;", summary_txt)
      }
    )
  )
)

# ---------- Server ----------
server <- function(input, output, session) {
  
  output$team_table <- renderTable({
    req(team_elo)
    df <- team_elo
    
    if (nzchar(trimws(input$team_search)) && ("TeamName" %in% names(df))) {
      key <- tolower(trimws(input$team_search))
      df <- df[grepl(key, tolower(as.character(df$TeamName)), fixed = TRUE), , drop = FALSE]
    }
    
    head(df, 30)
  }, striped = TRUE, bordered = TRUE, rownames = FALSE)
  
  output$preds_table <- renderTable({
    req(preds)
    df <- preds
    
    if (nzchar(trimws(input$pred_search))) {
      key <- tolower(trimws(input$pred_search))
      char_like <- vapply(df, function(x) is.character(x) || is.factor(x), logical(1))
      
      if (any(char_like)) {
        sub_df <- df[, char_like, drop = FALSE]
        keep <- apply(sub_df, 1, function(x) {
          grepl(key, paste(tolower(as.character(x)), collapse = " "), fixed = TRUE)
        })
        df <- df[keep, , drop = FALSE]
      }
    }
    
    head(df, 30)
  }, striped = TRUE, bordered = TRUE, rownames = FALSE)
  
  output$files_table <- renderTable({
    if (!dir.exists("outputs")) {
      return(data.frame(message = "outputs/ folder not found", stringsAsFactors = FALSE))
    }
    
    files <- list.files("outputs", full.names = FALSE)
    
    if (length(files) == 0) {
      return(data.frame(message = "outputs/ folder is empty", stringsAsFactors = FALSE))
    }
    
    info <- file.info(file.path("outputs", files))
    
    data.frame(
      file = files,
      size_bytes = info$size,
      modified = as.character(info$mtime),
      stringsAsFactors = FALSE
    )
  }, striped = TRUE, bordered = TRUE, rownames = FALSE)
}

# ---------- Run ----------
shinyApp(ui = ui, server = server)