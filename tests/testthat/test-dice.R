# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-dice.R"))

# # Error testing
# testthat::test_that("Errors work as desired", {
#   # No errors in these functions
# })

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in these functions
# })

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in these functions
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  faces <- c("coin" = 2, "d2" = 2, "d3" = 3, "d4" = 4, "d6" = 6,
             "d8" = 8, "d10" = 10, "d12" = 12, "d20" = 20, "d100" = 100)
  for(die in names(faces)){
    die_fxn <- utils::getFromNamespace(x = die, ns = "dndR")
    rolls <- purrr::map_int(.x = 1:200, .f = ~ die_fxn())
    testthat::expect_true(all(rolls %in% 1:faces[[die]]))
    testthat::expect_length(die_fxn(), 1)
  }
})
