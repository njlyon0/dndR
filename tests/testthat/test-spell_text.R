# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-spell_text.R"))

# # Error testing
# testthat::test_that("Errors work as desired", {
#   # No errors in this function
# })

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::spell_text(name = "fake spell that doesn't exist"),
                           regexp = "No spells found matching that name")
  testthat::expect_warning(dndR::spell_text(name = "chill touch", ver = "2024"),
                           regexp = "2014 edition")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  ## Single spell
  my_spell <- dndR::spell_text(name = "fire bolt")
  testthat::expect_equal(class(my_spell), "data.frame")
  testthat::expect_equal(nrow(my_spell), 1)
  testthat::expect_equal(tolower(my_spell$spell_name), "fire bolt")
  ## Multiple spells
  my_spell <- dndR::spell_text(name = c("mending", "shocking grasp"))
  testthat::expect_equal(class(my_spell), "data.frame")
  testthat::expect_equal(nrow(my_spell), 2)
  testthat::expect_equal(sort(my_spell$spell_name), c("Mending", "Shocking Grasp"))
})
