# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-race_mod.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## Unspecified PC race
  testthat::expect_error(dndR::race_mods(race = NULL),
                         regexp = "Race must be provided as part of the supported set")
  ## Unsupported PC race
  testthat::expect_error(dndR::race_mods(race = "fake pc race"),
                         regexp = "Race must be provided as part of the supported set")
})

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in function
# })

# Message testing
testthat::test_that("Messages work as desired", {
  testthat::expect_message(dndR::race_mods(race = "random"),
                           regexp = "Random race selected")
  testthat::expect_message(dndR::race_mods(race = "plasmoid"),
                           regexp = "Plasmoids get")
})

# Output testing
testthat::test_that("Outputs are as expected", {
  halfling <- dndR::race_mods(race = "stout halfling")
  testthat::expect_equal(class(halfling), "data.frame")
  testthat::expect_equal(dim(halfling), c(6, 2))
  testthat::expect_equal(names(halfling), c("ability", "modifier"))
  testthat::expect_equal(halfling$modifier[halfling$ability == "DEX"], 2)
  testthat::expect_equal(halfling$modifier[halfling$ability == "CON"], 1)
  testthat::expect_equal(sum(halfling$modifier), 3)

  # Humans get +1 to every ability
  testthat::expect_true(all(dndR::race_mods(race = "human")$modifier == 1))

  # Every supported race returns a full block
  for(r in dndR::dnd_races()){
    testthat::expect_equal(nrow(suppressMessages(dndR::race_mods(race = r))), 6)
  }
})
