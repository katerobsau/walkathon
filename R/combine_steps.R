#' Combine Walktober Step Files into Long Format
#'
#' Reads every CSV file with "steps" in its name from a folder and combines
#' them into one tidy data frame with one row per person per day. Each file
#' needs the columns `Team`, `Name`, `Day 1`, `Day 2`, and so on, and a
#' month abbreviation and year in its file name, as in `steps_Oct_2025.csv`.
#' The month must be written as in `month.abb`, such as `Oct`.
#'
#' @section Cleaning:
#' The files are only read, never changed. These fixes are applied to the
#' returned data:
#' * A byte order mark at the start of a file is removed.
#' * Spaces around team names, person names and step entries are trimmed, so
#'   `"Paw Patrol "` and `"Paw Patrol"` are the same team.
#' * Thousands separators are removed, so `"21,526"` becomes `21526`.
#' * Blank cells and `NA` become missing values.
#' * Any other entry that is not a whole number, such as text
#'   (`"too ashamed to say"`, `"I'm tired of walking"`), an emoticon (`":("`),
#'   a decimal or a negative number, becomes a missing value.
#' * Step counts are stored as integers.
#' * Day columns that do not exist in that month (such as `Day 31` in a
#'   30-day month) are dropped.
#'
#' @param path Folder containing the step files. Defaults to `"data-raw"`,
#'   relative to the package root.
#'
#' @return A data frame with columns `team`, `name`, `year`, `date` and `steps`.
#' @examples
#' \dontrun{
#' walktober <- combine_steps()
#' }
#' @importFrom dplyr bind_rows filter if_else transmute
#' @importFrom readr col_character cols read_csv
#' @importFrom stringr str_c str_detect str_extract str_remove_all str_trim
#' @importFrom tidyr pivot_longer starts_with
#' @export
combine_steps <- function(path = "data-raw") {
  files <- list.files(path, full.names = TRUE)
  files <- files[str_detect(basename(files), "steps")]
  stopifnot("No step files found in `path`" = length(files) > 0)

  bind_rows(lapply(files, read_steps))
}

# Read one wide step file and return it in clean, long format
read_steps <- function(file) {
  file_year <- as.integer(str_extract(basename(file), "\\d+"))
  file_month <- str_extract(basename(file), str_c(month.abb, collapse = "|"))
  month <- match(file_month, month.abb)

  read_csv(file, col_types = cols(.default = col_character())) |>
    pivot_longer(starts_with("Day "), names_to = "day", values_to = "steps") |>
    transmute(
      team = str_trim(Team),
      name = str_trim(Name),
      year = file_year,
      date = str_c(year, month, str_extract(day, "\\d+"), sep = "-"),
      date = as.Date(date, format = "%Y-%m-%d"),
      steps = str_remove_all(str_trim(steps), ","),
      steps = if_else(str_detect(steps, "^\\d+$"), steps, NA),
      steps = as.integer(steps)
    ) |>
    filter(!is.na(date))
}
