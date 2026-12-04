# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-reference_functions.R"))

# # Error testing
# testthat::test_that("Errors work as desired", {
#   # No errors in these functions
# })

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in these functions
# })

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in these functions
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  ref_vecs <- list("dnd_classes" = dndR::dnd_classes(),
                   "dnd_races" = dndR::dnd_races(),
                   "dnd_damage_types" = dndR::dnd_damage_types(),
                   "first_names_fem" = dndR::first_names_fem(),
                   "first_names_masc" = dndR::first_names_masc(),
                   "surnames" = dndR::surnames())
  for(ref in names(ref_vecs)){
    testthat::expect_type(ref_vecs[[ref]], "character")
    testthat::expect_gte(length(ref_vecs[[ref]]), 1)
    testthat::expect_false(any(is.na(ref_vecs[[ref]])))
  }

  # Classes and races have no duplicates
  testthat::expect_false(any(duplicated(dndR::dnd_classes())))
  testthat::expect_false(any(duplicated(dndR::dnd_races())))
  testthat::expect_equal(length(dndR::dnd_classes()), 13)
  testthat::expect_equal(length(dndR::dnd_races()), 27)
})
