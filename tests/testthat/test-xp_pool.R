# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-xp_pool.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## Any input unspecified
  testthat::expect_error(dndR::xp_pool(party_level = NULL, party_size = 2,
                                       ver = "2014", difficulty = 'medium'),
                         regexp = "'party_level' must be")
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = NULL,
                                       ver = "2014", difficulty = 'medium'),
                         regexp = "'party_size' must be")
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = 2,
                                       ver = "2014", difficulty = NULL),
                         regexp = "'difficulty' must be provided")
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = 2,
                                       ver = NULL, difficulty = 'medium'),
                         regexp = "'ver' must be")
  ## Party information non-numeric
  testthat::expect_error(dndR::xp_pool(party_level = "x", party_size = 2,
                                       ver = "2014", difficulty = 'medium'),
                         regexp = "'party_level' must be")
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = "x",
                                       ver = "2014", difficulty = 'medium'),
                         regexp = "'party_size' must be")
  ## Too many party levels
  testthat::expect_error(dndR::xp_pool(party_level = 1:10, party_size = 2,
                                       ver = "2014", difficulty = 'medium'),
                         regexp = "'party_level' must be")
  ## Party level less than 1
  testthat::expect_error(dndR::xp_pool(party_level = 0, party_size = 4,
                                       ver = "2014", difficulty = 'easy'),
                         regexp = "1 or greater")
  ## Unsupported difficulty
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = 2,
                                       ver = "2014", difficulty = 'super easy'),
                         regexp = "For the 2014 version")
  testthat::expect_error(dndR::xp_pool(party_level = 3, party_size = 4,
                                       ver = "2024", difficulty = 'deadly'),
                         regexp = "For the 2024 version")
})

# # Warning testing
# testthat::test_that("Warnings work as desired", {
#   # No warnings in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  ## Integer party level
  available_xp <- dndR::xp_pool(party_level = 5, party_size = 5,
                                ver = "2014", difficulty = 'medium')
  testthat::expect_equal(class(available_xp), "numeric")
  testthat::expect_equal(available_xp, 2500)

  ## Non-integer party level
  available_xp <- dndR::xp_pool(party_level = 3.6, party_size = 5,
                                ver = "2024", difficulty = 'moderate')
  testthat::expect_equal(class(available_xp), "numeric")
  testthat::expect_equal(available_xp, 1125)

  ## Difficulty is not case sensitive
  testthat::expect_equal(dndR::xp_pool(party_level = 1, party_size = 1,
                                       ver = "2014", difficulty = 'EASY'), 25)
})
