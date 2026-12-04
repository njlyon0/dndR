# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-roll.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::roll(dice = 20),
                         regexp = "'dice' must be specified as a character")
  ## Dice strings that do not match '<count>d<faces>'
  for(bad_dice in c("1d20+5", "d", "0d6", "2D6", "1d", "abc")){
    testthat::expect_error(dndR::roll(dice = bad_dice),
                           regexp = "'dice' must be specified as a character")
  }
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::roll(dice = "1d20", show_dice = "true", re_roll = FALSE),
                           regexp = "'show_dice' must be a logical")
  testthat::expect_warning(dndR::roll(dice = "1d20", show_dice = FALSE, re_roll = "true"),
                           regexp = "'re_roll' must be a logical")
})

# Message testing
testthat::test_that("Messages work as desired", {
  testthat::expect_message(dndR::roll(dice = "d20"),
                           regexp = "Number of dice unspecified")
  testthat::expect_message(dndR::roll(dice = "3d6", show_dice = TRUE),
                           regexp = "Individual rolls")
})

# Output testing
testthat::test_that("Outputs are as expected", {
  ## Rolling 2 d20s should return a dataframe
  value <- suppressMessages(dndR::roll(dice = "2d20", show_dice = FALSE, re_roll = FALSE))
  testthat::expect_equal(class(value), "data.frame")
  testthat::expect_equal(names(value), c("roll_1", "roll_2"))
  testthat::expect_true(all(unlist(value) %in% 1:20))

  ## All other dice types should return a single number
  value <- dndR::roll(dice = "2d4", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  testthat::expect_true(value %in% 2:8)
  value <- dndR::roll(dice = "3d6", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  testthat::expect_true(value %in% 3:18)
  value <- dndR::roll(dice = "4d8", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  testthat::expect_true(value %in% 4:32)
  value <- dndR::roll(dice = "5d10", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  value <- dndR::roll(dice = "6d12", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  value <- dndR::roll(dice = "1d20", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")
  testthat::expect_true(value %in% 1:20)
  value <- dndR::roll(dice = "3d20", show_dice = FALSE, re_roll = FALSE)
  testthat::expect_equal(class(value), "integer")

  ## Re-rolling 1s keeps the total in range
  value <- suppressMessages(dndR::roll(dice = "8d4", re_roll = TRUE))
  testthat::expect_true(value %in% 8:32)

  ## Dice with more than 999 faces are supported
  big_rolls <- purrr::map_int(.x = 1:200, .f = ~ dndR::roll(dice = "1d1000"))
  testthat::expect_gt(max(big_rolls), 100)
})
