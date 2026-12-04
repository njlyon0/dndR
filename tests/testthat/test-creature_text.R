# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-creature_text.R"))

# # Error testing
# testthat::test_that("Errors work as desired", {
#   # No errors in this function
# })

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::creature_text(name = "fake creature that doesn't exist"),
                           regexp = "found matching that name")
  testthat::expect_warning(dndR::creature_text(name = "goblin", ver = "2024"),
                           regexp = "2014 edition")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  ## Single creature
  my_creature <- dndR::creature_text(name = "goblin")
  testthat::expect_equal(class(my_creature), "data.frame")
  testthat::expect_equal(names(my_creature), "Goblin")
  ## Multiple creatures
  my_creature <- dndR::creature_text(name = c("hunter shark", "vampire spawn"))
  testthat::expect_equal(class(my_creature), "data.frame")
  testthat::expect_equal(ncol(my_creature), 2)
})
