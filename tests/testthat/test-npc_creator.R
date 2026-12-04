# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-npc_creator.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::npc_creator(npc_count = "bbb"),
                         regexp = "'npc_count' must be specified")
  testthat::expect_error(dndR::npc_creator(npc_count = 0),
                         regexp = "'npc_count' must be specified")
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
  testthat::expect_equal(nrow(dndR::npc_creator(npc_count = 4)), 4)
  my_npcs <- dndR::npc_creator(npc_count = 5)
  testthat::expect_equal(class(my_npcs), "data.frame")
  testthat::expect_equal(names(my_npcs), c("name", "species", "job"))
  testthat::expect_true(all(my_npcs$species %in% dndR::dnd_races()))
  ## Make sure sampling is with replacement
  race_num <- length(dndR::dnd_races())
  testthat::expect_equal(nrow(dndR::npc_creator(npc_count = race_num + 10)), race_num + 10)
})
