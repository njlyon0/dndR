# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-party_diagram.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::party_diagram(by = "nothing"),
                         regexp = "'by' must be 'player' or 'ability'")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  ## Malformed logical
  party_list <- list(Vax = list(STR = "10", DEX = "13", CON = "14",
                                INT = "15", WIS = "16", CHA = "12"),
                     Beldra = list(STR = "20", DEX = "15", CON = "10",
                                   INT = "10", WIS = "11", CHA = "12"),
                     Rook = list(STR = "10", DEX = "10", CON = "18",
                                 INT = "9", WIS = "11", CHA = "16"))
  testthat::expect_warning(dndR::party_diagram(by = "player", pc_stats = party_list, quiet = "false"),
                           regexp = "'quiet' must be logical")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  party_list <- list(Vax = list(STR = "10", DEX = "13", CON = "14",
                                INT = "15", WIS = "16", CHA = "12"),
                     Beldra = list(STR = "20", DEX = "15", CON = "10",
                                   INT = "10", WIS = "11", CHA = "12"),
                     Rook = list(STR = "10", DEX = "10", CON = "18",
                                 INT = "9", WIS = "11", CHA = "16"))
  party_plot <- dndR::party_diagram(by = "player", pc_stats = party_list, quiet = TRUE)
  testthat::expect_true(ggplot2::is_ggplot(party_plot))
  testthat::expect_equal(sort(unique(party_plot$data$player)), c("Beldra", "Rook", "Vax"))

  ## Diagram by ability
  ability_plot <- dndR::party_diagram(by = "ability", pc_stats = party_list, quiet = TRUE)
  testthat::expect_true(ggplot2::is_ggplot(ability_plot))
})

# Interactive entry testing
testthat::test_that("Interactive entry works as desired", {
  # Replace the prompts with a fixed set of answers
  answers <- c("Vax", "10", "13", "14", "15", "16", "12", "yes",
               "", "9", "9", "9", "9", "9", "9", "no")
  k <- 0
  testthat::local_mocked_bindings(readline = function(prompt = ""){
    k <<- k + 1
    return(answers[k]) }, .package = "base")

  # Build the diagram from the answers
  printed <- utils::capture.output(
    party_plot <- suppressMessages(dndR::party_diagram(by = "player", pc_stats = NULL, quiet = TRUE)))
  testthat::expect_true(ggplot2::is_ggplot(party_plot))
  testthat::expect_equal(unique(party_plot$data$player), c("Vax", "PC 2"))
  testthat::expect_equal(k, 16)

  # A score that is not a number is an error
  answers <- c("Vax", "ten")
  k <- 0
  testthat::expect_error(suppressMessages(dndR::party_diagram(pc_stats = NULL)),
                         regexp = "Ability score must only contain numbers")

  # A blank score is an error
  answers <- c("Vax", "")
  k <- 0
  testthat::expect_error(suppressMessages(dndR::party_diagram(pc_stats = NULL)),
                         regexp = "Ability score must only contain numbers")
})
