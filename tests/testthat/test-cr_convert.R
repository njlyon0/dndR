# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-cr_convert.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::cr_convert(cr = NULL), regexp = "'cr' must be one of")
  testthat::expect_error(dndR::cr_convert(cr = c(10, 15)), regexp = "'cr' must be one of")
  testthat::expect_error(dndR::cr_convert(cr = 0.75), regexp = "'cr' must be one of")
})

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in function
# })

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  testthat::expect_equal(class(dndR::cr_convert(cr = 12)), "numeric")

  # CRs less than 1 use the DMG values
  testthat::expect_equal(dndR::cr_convert(cr = 0), 0)
  testthat::expect_equal(dndR::cr_convert(cr = "1/8"), 25)
  testthat::expect_equal(dndR::cr_convert(cr = 0.125), 25)
  testthat::expect_equal(dndR::cr_convert(cr = "1/4"), 50)
  testthat::expect_equal(dndR::cr_convert(cr = 0.25), 50)
  testthat::expect_equal(dndR::cr_convert(cr = "1/2"), 100)
  testthat::expect_equal(dndR::cr_convert(cr = 0.5), 100)

  # CRs of 1 or more use the formulas
  testthat::expect_equal(dndR::cr_convert(cr = 1), 200)
  testthat::expect_equal(dndR::cr_convert(cr = 5), 1690)
  testthat::expect_equal(dndR::cr_convert(cr = 20), 23490)
  testthat::expect_equal(dndR::cr_convert(cr = 21), 33000)
  testthat::expect_equal(dndR::cr_convert(cr = 30), 156429)
})
