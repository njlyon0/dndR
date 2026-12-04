# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-spell_list.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## ritual is neither NULL nor logical
  testthat::expect_error(dndR::spell_list(ritual = "false"),
                         regexp = "argument must be")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::spell_list(name = "fake spell that doesn't exist"),
                           regexp = "No spells match these criteria")
  testthat::expect_warning(dndR::spell_list(name = "chill touch", ver = "2024"),
                           regexp = "2014 edition")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  spell_set <- dndR::spell_list(name = "chill touch")
  testthat::expect_equal(class(spell_set), "data.frame")
  testthat::expect_false(any(c("description", "higher_levels") %in% names(spell_set)))

  # Filter by class
  class_set <- dndR::spell_list(class = "wizard")
  testthat::expect_true(all(grepl(pattern = "wizard", x = class_set$pc_class, ignore.case = TRUE)))

  # Filter by level
  level_set <- dndR::spell_list(level = 1)
  testthat::expect_true(all(level_set$spell_level == "level 1"))
  testthat::expect_gt(nrow(dndR::spell_list(level = c(1, 2))), nrow(level_set))

  # Filter by school
  school_set <- dndR::spell_list(school = "evocation")
  testthat::expect_true(all(grepl(pattern = "evocation", x = school_set$spell_school, ignore.case = TRUE)))

  # Filter by ritual
  ritual_set <- dndR::spell_list(ritual = TRUE)
  testthat::expect_true(all(ritual_set$ritual_cast == TRUE))

  # Filter by casting time
  action_set <- dndR::spell_list(cast_time = "action")
  testthat::expect_false(any(grepl(pattern = "reaction|bonus action", x = action_set$casting_time,
                                   ignore.case = TRUE)))
  reaction_set <- dndR::spell_list(cast_time = "reaction")
  testthat::expect_true(all(grepl(pattern = "reaction", x = reaction_set$casting_time,
                                  ignore.case = TRUE)))
})
