# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-creature_list.R"))

# # Error testing
# testthat::test_that("Errors work as desired", {
#   # No errors in this function
# })

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::creature_list(name = "fake creature that doesn't exist"),
                           regexp = "No creatures match these criteria")
  testthat::expect_warning(dndR::creature_list(name = "goblin", ver = "2024"),
                           regexp = "2014 edition")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  creature_set <- dndR::creature_list(name = "shark")
  testthat::expect_equal(class(creature_set), "data.frame")
  testthat::expect_true(all(grepl(pattern = "shark", x = creature_set$creature_name, ignore.case = TRUE)))
  testthat::expect_false(any(c("abilities", "actions") %in% names(creature_set)))

  # More names return more creatures
  testthat::expect_gt(nrow(dndR::creature_list(name = c("shark", "goblin"))), nrow(creature_set))

  # Filter by size
  tiny_set <- dndR::creature_list(size = "tiny")
  testthat::expect_true(all(grepl(pattern = "tiny", x = tiny_set$creature_size, ignore.case = TRUE)))

  # Filter by type
  undead_set <- dndR::creature_list(type = "undead")
  testthat::expect_true(all(grepl(pattern = "undead", x = undead_set$creature_type, ignore.case = TRUE)))

  # Filter by CR (fraction and number)
  cr_set <- dndR::creature_list(cr = "1/4")
  testthat::expect_true(all(cr_set$creature_cr == 0.25))
  testthat::expect_equal(nrow(cr_set), nrow(dndR::creature_list(cr = 0.25)))

  # Filter by XP
  xp_set <- dndR::creature_list(xp = 100)
  testthat::expect_true(all(xp_set$creature_xp == 100))

  # Filter by source
  testthat::expect_gt(nrow(dndR::creature_list(source = "monster manual")), 0)
})
