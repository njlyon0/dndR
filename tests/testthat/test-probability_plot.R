# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-probability_plot.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::probability_plot(dice = "2d20", roll_num = "yyy"),
                         regexp = "'roll_num' must be provided")
  testthat::expect_error(dndR::probability_plot(dice = "2d8", roll_num = 0),
                         regexp = "'roll_num' must be provided")
  testthat::expect_error(dndR::probability_plot(dice = "2d8", roll_num = -3),
                         regexp = "'roll_num' must be provided")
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
  my_plot <- dndR::probability_plot(dice = "2d8", roll_num = 10)
  testthat::expect_true(ggplot2::is_ggplot(my_plot))

  # Dice are rolled exactly 'roll_num' times
  testthat::expect_equal(sum(my_plot$data$ct), 10)
  testthat::expect_equal(sum(dndR::probability_plot(dice = "2d20", roll_num = 7)$data$ct), 7)

  # Dice that are not in the palette make no warnings
  testthat::expect_no_warning(ggplot2::ggplot_build(dndR::probability_plot(dice = "2d7", roll_num = 5)))
})
