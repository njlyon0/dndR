# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-mod_calc.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::mod_calc(score = "aaa"),
                         regexp = "'score' must be defined as a numeric vector")
  testthat::expect_error(dndR::mod_calc(score = NULL),
                         regexp = "'score' must be defined as a numeric vector")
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
  testthat::expect_equal(class(dndR::mod_calc(score = 10)), "character")
  testthat::expect_equal(dndR::mod_calc(score = c(1, 8, 9, 10, 11, 20, 30)),
                         c("-5", "-1", "-1", "+0", "+0", "+5", "+10"))
})
