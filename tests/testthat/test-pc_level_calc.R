# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-pc_level_calc.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::pc_level_calc(player_xp = NULL),
                         regexp = "'player_xp' must be specified")
  testthat::expect_error(dndR::pc_level_calc(player_xp = "xxx"),
                         regexp = "'player_xp' must be specified")
  testthat::expect_error(dndR::pc_level_calc(player_xp = c(4000, 250)),
                         regexp = "'player_xp' must be specified")
  testthat::expect_error(dndR::pc_level_calc(player_xp = -5),
                         regexp = "0 or greater")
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
  my_level <- dndR::pc_level_calc(player_xp = 3600)
  testthat::expect_equal(class(my_level), "data.frame")
  testthat::expect_equal(my_level$player_level, 4)
  testthat::expect_equal(my_level$xp_threshold, 2700)
  testthat::expect_equal(my_level$proficiency, "+2")

  # Lowest and highest levels
  testthat::expect_equal(dndR::pc_level_calc(player_xp = 0)$player_level, 1)
  testthat::expect_equal(dndR::pc_level_calc(player_xp = 355000)$player_level, 20)
})
