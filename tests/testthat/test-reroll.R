# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-reroll.R"))

# NO INPUT TESTS CURRENTLY NEEDED
## `reroll` is only used inside of `roll` so it is not possible for it receive improper inputs

# # Error testing
# testthat::test_that("Errors work as desired", {
#   All inputs received from/tested in `roll`
# })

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
  new_values <- dndR::reroll(dice_faces = 1, first_result = c(1, 1, 5, 3, 6))
  testthat::expect_equal(class(new_values), "numeric")
  testthat::expect_equal(length(new_values), 5)
  testthat::expect_equal(new_values[1:3], c(5, 3, 6))
  testthat::expect_true(all(new_values %in% 1:6))

  # Results without 1s do not change
  testthat::expect_equal(dndR::reroll(dice_faces = 6, first_result = c(2, 3)), c(2, 3))
})
