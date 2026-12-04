# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-monster_creator.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::monster_creator(party_level = NULL, party_size = NULL),
                         regexp = "'party_level' must be defined")
  testthat::expect_error(dndR::monster_creator(party_level = 6, party_size = NULL),
                         regexp = "'party_size' must be defined")
  testthat::expect_error(dndR::monster_creator(party_level = NULL, party_size = 4),
                         regexp = "'party_level' must be defined")
  testthat::expect_error(dndR::monster_creator(party_level = "six", party_size = 4),
                         regexp = "'party_level' must be defined")
  testthat::expect_error(dndR::monster_creator(party_level = 6, party_size = "four"),
                         regexp = "'party_size' must be defined")
  ## Party level not a positive whole number
  testthat::expect_error(dndR::monster_creator(party_level = 3.5, party_size = 4),
                         regexp = "positive whole number")
  testthat::expect_error(dndR::monster_creator(party_level = 0, party_size = 4),
                         regexp = "positive whole number")
  ## Challenge rating greater than 30
  testthat::expect_error(dndR::monster_creator(party_level = 26, party_size = 6),
                         regexp = "'party_level' is too high")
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
  my_monster <- dndR::monster_creator(party_level = 4, party_size = 4)
  testthat::expect_equal(class(my_monster), "data.frame")
  testthat::expect_equal(dim(my_monster), c(15, 2))
  testthat::expect_equal(names(my_monster), c("statistic", "value"))
  testthat::expect_equal(my_monster$statistic,
                         c("Hit_Points", "Armor_Class", "Prof_Bonus", "Attack_Bonus",
                           "Save_DC", "Prof_Saving_Throws", "Immune_to", "Resistant_to",
                           "Vulnerable_to", "STR", "DEX", "CON", "INT", "WIS", "CHA"))

  ## Highest supported challenge rating
  testthat::expect_equal(dim(dndR::monster_creator(party_level = 25, party_size = 6)), c(15, 2))
})
