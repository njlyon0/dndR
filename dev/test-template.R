# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-<SCRIPT NAME>.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error()
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning()
})

# Message testing
testthat::test_that("Messages work as desired", {
  testthat::expect_message()
})

# Output testing
testthat::test_that("Outputs are as expected", {
  testthat::expect_equal()
})
