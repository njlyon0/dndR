# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-monster_stats.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  testthat::expect_error(dndR::monster_stats(xp = NULL, cr = NULL),
                         regexp = "Either XP or CR must be provided")
  testthat::expect_error(dndR::monster_stats(cr = 31),
                         regexp = "'cr' must be one of")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::monster_stats(xp = 4000, cr = 6),
                           regexp = "CR and XP both specified")
})

# # Message testing
# testthat::test_that("Messages work as desired", {
#   # No messages in this function
# })

# Output testing
testthat::test_that("Outputs are as expected", {
  testthat::expect_equal(class(dndR::monster_stats(xp = 5300, cr = NULL)), c("tbl_df", "tbl", "data.frame"))
  testthat::expect_equal(class(dndR::monster_stats(xp = NULL, cr = 12)), c("tbl_df", "tbl", "data.frame"))

  # Dimensions and names
  my_stats <- dndR::monster_stats(cr = 12)
  testthat::expect_equal(dim(my_stats), c(8, 2))
  testthat::expect_equal(names(my_stats), c("statistic", "values"))

  # Each CR returns its own row
  for(k in 1:30){
    testthat::expect_equal(dndR::monster_stats(cr = k)$values[1], as.character(k))
  }
  testthat::expect_equal(dndR::monster_stats(cr = "1/8")$values[1], "0.125")
  testthat::expect_equal(dndR::monster_stats(cr = 0)$values[1], "0")

  # XP returns the highest row that does not exceed it
  testthat::expect_equal(dndR::monster_stats(xp = 5300)$values[1], "9")
  testthat::expect_equal(dndR::monster_stats(xp = 449)$values[1], "1")
})
