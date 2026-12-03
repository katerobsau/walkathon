#' Step Counts from the Walktober Challenge
#'
#' Daily step counts during October for teams competing in the
#' Walktober Challenges.
#'
#' @format A data frame with 1488 observations and 5 variables:
#' \describe{
#'   \item{team}{Team name}
#'   \item{name}{Name code of team member}
#'   \item{year}{Year of the challenge}
#'   \item{date}{Date steps were recorded}
#'   \item{steps}{Number of steps recorded on `date`}
#' }
#' @name walktober
NULL

#' Walktober Participants
#'
#' Reference table of staff or student position. Each participant has one row
#' for the year they started the walkathon, and another only if their
#' position changed. A position applies until the next row for that person.
#'
#' @format A data frame with 37 observations and 3 variables:
#' \describe{
#'   \item{name}{Name code of participant}
#'   \item{position}{Staff or Student}
#'   \item{year}{Year the participant started, or their position changed}
#' }
#' @name participants
NULL
