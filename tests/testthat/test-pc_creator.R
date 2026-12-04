# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-pc_creator.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  # Other errors tested by helper sub-functions
  testthat::expect_error(dndR::pc_creator(class = "wizard", race = "human",
                                          quiet = TRUE, ver = "3.5"),
                         regexp = "'ver' must be one of")
})

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # All warnings tested by helper sub-functions
# })

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # All messages tested by helper sub-functions
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  ## 2014 version
  my_pc <- dndR::pc_creator(class = "wizard", race = "kalashtar",
                            score_method = "4d6", scores_rolled = FALSE,
                            quiet = TRUE)
  testthat::expect_equal(class(my_pc), "data.frame")
  testthat::expect_equal(names(my_pc), c("ability", "raw_score", "race_modifier",
                                         "score", "roll_modifier"))
  testthat::expect_equal(nrow(my_pc), 6)
  testthat::expect_equal(my_pc$score, my_pc$raw_score + my_pc$race_modifier)
  testthat::expect_equal(my_pc$roll_modifier, dndR::mod_calc(score = my_pc$score))

  ## 2024 version
  my_pc <- dndR::pc_creator(class = "wizard", race = "human", quiet = TRUE, ver = "2024")
  testthat::expect_equal(names(my_pc), c("ability", "score", "roll_modifier"))
  testthat::expect_equal(nrow(my_pc), 6)
})
