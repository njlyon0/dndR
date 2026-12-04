# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-class_block.R"))

# Error testing
testthat::test_that("Errors work as desired", {
  ## Specified that scores have been rolled but data not provided to function
  testthat::expect_error(dndR::class_block(class = "cleric", scores_rolled = TRUE, scores_df = NULL),
                         regexp = "No scores dataframe provided")
  ## Pre-rolled scores not provided as a dataframe
  testthat::expect_error(dndR::class_block(class = "fighter", scores_rolled = TRUE, scores_df = 10:15),
                         regexp = "must be provided as a dataframe")
  ## Pre-rolled scores provided but not enough of them
  my_stats <- dndR::ability_scores(method = "4d6", quiet = TRUE)[-1,]
  testthat::expect_error(dndR::class_block(class = "warlock", scores_rolled = TRUE, scores_df = my_stats),
                         regexp = "Too few or too many")
  ## Class is null
  testthat::expect_error(dndR::class_block(class = NULL, quiet = TRUE),
                         regexp = "'class' must be one of supported classes")
  ## Class is unsupported
  testthat::expect_error(dndR::class_block(class = "fake class", quiet = TRUE),
                         regexp = "'class' must be one of supported classes")
  ## Version is unsupported
  testthat::expect_error(dndR::class_block(class = "wizard", quiet = TRUE, ver = "3.5"),
                         regexp = "'ver' must be one of")
})

# Warning testing
testthat::test_that("Warnings work as desired", {
  testthat::expect_warning(dndR::class_block(class = "wizard", scores_rolled = "false", quiet = TRUE),
                           regexp = "'scores_rolled' must be a logical")
})

# Message testing
testthat::test_that("Messages work as desired", {
  testthat::expect_message(dndR::class_block(class = "random", quiet = TRUE),
                           regexp = "Random class selected")
})

# Output testing
testthat::test_that("Outputs are as expected", {
  ## Rolling stats and adding class info
  my_block <- dndR::class_block(class = "paladin", quiet = TRUE)
  testthat::expect_equal(class(my_block), "data.frame")
  testthat::expect_equal(names(my_block), c("ability", "score"))
  testthat::expect_equal(as.character(my_block$ability),
                         c("STR", "DEX", "CON", "INT", "WIS", "CHA"))

  ## Using pre-rolled stats
  my_stats <- dndR::ability_scores(method = "4d6", quiet = TRUE)
  my_block <- dndR::class_block(class = "ranger", scores_rolled = TRUE,
                                scores_df = my_stats, quiet = TRUE)
  testthat::expect_equal(class(my_block), "data.frame")
  testthat::expect_equal(sort(my_block$score), sort(my_stats$score))

  ## Top two abilities depend on class and version
  fixed <- data.frame(ability = paste0("V", 1:6), score = c(8, 15, 10, 14, 12, 13))
  wiz_14 <- dndR::class_block(class = "wizard", scores_rolled = TRUE,
                              scores_df = fixed, quiet = TRUE, ver = "2014")
  testthat::expect_equal(wiz_14$score[wiz_14$ability == "INT"], 15)
  testthat::expect_equal(wiz_14$score[wiz_14$ability == "CON"], 14)
  wiz_24 <- dndR::class_block(class = "wizard", scores_rolled = TRUE,
                              scores_df = fixed, quiet = TRUE, ver = "2024")
  testthat::expect_equal(wiz_24$score[wiz_24$ability == "INT"], 15)
  testthat::expect_equal(wiz_24$score[wiz_24$ability == "WIS"], 14)

  ## Every class works in both versions
  for(v in c("2014", "2024")){
    for(cl in dndR::dnd_classes()){
      testthat::expect_equal(nrow(dndR::class_block(class = cl, quiet = TRUE, ver = v)), 6)
    }
  }

  ## Class is not case sensitive
  testthat::expect_no_error(dndR::class_block(class = "Wizard", quiet = TRUE))
})
