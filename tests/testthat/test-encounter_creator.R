# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-encounter_creator.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## Non-numeric max creatures
  testthat::expect_error(dndR::encounter_creator(party_level = 5, party_size = 5,
                                                 ver = "2024", difficulty = "moderate",
                                                 max_creatures = "no max", try = 5),
                         regexp = "'max_creatures' must be defined")
  ## Non positive max creatures
  testthat::expect_error(dndR::encounter_creator(party_level = 5, party_size = 5,
                                                 ver = "2024", difficulty = "moderate",
                                                 max_creatures = -10, try = 5),
                         regexp = "'max_creatures' must be defined")
  ## XP pool too small for any creature
  testthat::expect_error(dndR::encounter_creator(party_level = 1, party_size = 1,
                                                 ver = "2014", difficulty = "easy"),
                         regexp = "XP pool is too small")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::encounter_creator(party_level = 10, party_size = 3,
                                                   ver = "2014", difficulty = "deadly",
                                                   try = "xxx"),
                           regexp = "'try' must be provided as a single number")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  out_names <- c("creature_xp", "creature_count", "encounter_xp_pool", "encounter_xp_cost")

  ## 2014 version
  my_battle <- dndR::encounter_creator(party_level = 10, party_size = 4,
                                       ver = "2014", difficulty = "hard", try = 2)
  testthat::expect_equal(class(my_battle), c("tbl_df", "tbl", "data.frame"))
  testthat::expect_equal(names(my_battle), out_names)
  testthat::expect_true(all(my_battle$encounter_xp_cost <= my_battle$encounter_xp_pool))
  testthat::expect_equal(unique(my_battle$encounter_xp_pool),
                         dndR::xp_pool(party_level = 10, party_size = 4,
                                       ver = "2014", difficulty = "hard"))

  ## 2024 version
  my_battle <- dndR::encounter_creator(party_level = 5, party_size = 4,
                                       ver = "2024", difficulty = "moderate")
  testthat::expect_equal(names(my_battle), out_names)
  testthat::expect_gte(nrow(my_battle), 1)
  testthat::expect_true(all(my_battle$encounter_xp_cost <= my_battle$encounter_xp_pool))

  ## Maximum number of creatures
  my_battle <- dndR::encounter_creator(party_level = 5, party_size = 4,
                                       ver = "2024", difficulty = "moderate",
                                       max_creatures = 3)
  testthat::expect_lte(sum(my_battle$creature_count), 3)
})
