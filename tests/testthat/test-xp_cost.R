# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-xp_cost.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## Any input unspecified
  testthat::expect_error(dndR::xp_cost(monster_xp = NULL, monster_count = 3, party_size = 2, ver = "2014"),
                         regexp = "'monster_xp' must be")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = NULL, party_size = 2, ver = "2014"),
                         regexp = "'monster_count' must be")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = 3, party_size = NULL, ver = "2014"),
                         regexp = "'party_size' must be")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = 3, party_size = 2, ver = NULL),
                         regexp = "'ver' must be")
  ## Any input not numeric
  testthat::expect_error(dndR::xp_cost(monster_xp = "xxx", monster_count = 3, party_size = 2, ver = "2014"),
                         regexp = "'monster_xp' must be")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = "xxx", party_size = 2, ver = "2014"),
                         regexp = "'monster_count' must be")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = 3, party_size = "xxx", ver = "2014"),
                         regexp = "'party_size' must be")
  ## Monster count not a positive whole number
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = 0, party_size = 4, ver = "2014"),
                         regexp = "positive whole number")
  testthat::expect_error(dndR::xp_cost(monster_xp = 100, monster_count = 2.5, party_size = 4, ver = "2014"),
                         regexp = "positive whole number")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  ## Too many creatures
  testthat::expect_warning(dndR::xp_cost(monster_xp = 10000, monster_count = 32, party_size = 7, ver = "2014"),
                           regexp = "up to 16 monsters")
  ## 2024 version of 5e
  testthat::expect_warning(dndR::xp_cost(monster_xp = 650, monster_count = 2, party_size = 5, ver = "2024"),
                           regexp = "does not modify monster XP")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  spent_xp <- dndR::xp_cost(monster_xp = 650, monster_count = 2, party_size = 5, ver = "2014")
  testthat::expect_equal(class(spent_xp), "numeric")

  # Multipliers from the DMG table
  testthat::expect_equal(dndR::xp_cost(monster_xp = 100, monster_count = 1, party_size = 4, ver = "2014"), 100)
  testthat::expect_equal(dndR::xp_cost(monster_xp = 100, monster_count = 3, party_size = 2, ver = "2014"), 250)
  testthat::expect_equal(dndR::xp_cost(monster_xp = 100, monster_count = 7, party_size = 6, ver = "2014"), 200)
  testthat::expect_equal(dndR::xp_cost(monster_xp = 100, monster_count = 16, party_size = 4, ver = "2014"), 500)

  # More than 16 monsters uses the multiplier for 16
  testthat::expect_equal(suppressWarnings(dndR::xp_cost(monster_xp = 100, monster_count = 32, party_size = 4, ver = "2014")),
                         dndR::xp_cost(monster_xp = 100, monster_count = 16, party_size = 4, ver = "2014"))

  # 2024 version returns the monster XP
  testthat::expect_equal(suppressWarnings(dndR::xp_cost(monster_xp = 650, monster_count = 2, party_size = 5, ver = "2024")), 650)
})
