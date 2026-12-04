# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-ability_scores.R"))

# `ability_singular` Tests ----

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::ability_singular(method = "5d4"),
                         regexp = "'method' not recognized")
})

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in this function
# })

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  testthat::expect_equal(class(dndR::ability_singular()), "numeric")
  testthat::expect_equal(class(dndR::ability_singular(method = "3d6")), "numeric")
  testthat::expect_equal(class(dndR::ability_singular(method = "4d6")), "numeric")
  testthat::expect_equal(class(dndR::ability_singular(method = "d20")), "numeric")
  testthat::expect_equal(class(dndR::ability_singular(method = "1d20")), "numeric")

  # Number of dice rolled
  testthat::expect_equal(length(dndR::ability_singular(method = "4d6")), 4)
  testthat::expect_equal(length(dndR::ability_singular(method = "3d6")), 3)
  testthat::expect_equal(length(dndR::ability_singular(method = "d20")), 1)
  testthat::expect_equal(length(dndR::ability_singular(method = "1d20")), 1)

  # Range of dice values
  testthat::expect_true(all(dndR::ability_singular(method = "4d6") %in% 1:6))
  testthat::expect_true(all(dndR::ability_singular(method = "d20") %in% 1:20))
})

# `ability_scores` Tests ----

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::ability_scores(method = "5d4", quiet = TRUE),
                         regexp = "'method' not recognized")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  ## Malformed logical
  testthat::expect_warning(dndR::ability_scores(method = "4d6", quiet = "true"),
                           regexp = "'quiet' must be a logical")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   ## Risky to test this because message is dependent on random output
#   testthat::expect_message(dndR::ability_scores(method = "1d20", quiet = FALSE))
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  my_stats <- dndR::ability_scores(method = "4d6", quiet = TRUE)
  testthat::expect_equal(class(my_stats), "data.frame")
  testthat::expect_equal(dim(my_stats), c(6, 2))
  testthat::expect_equal(names(my_stats), c("ability", "score"))
  testthat::expect_true(all(my_stats$score %in% 3:18))

  # One d20 for each ability
  d20_stats <- dndR::ability_scores(method = "d20", quiet = TRUE)
  testthat::expect_equal(nrow(d20_stats), 6)
  testthat::expect_true(all(d20_stats$score %in% 1:20))
})
