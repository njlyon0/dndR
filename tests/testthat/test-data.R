# Run all tests in this script:
## testthat::test_file(file.path("tests", "testthat", "test-data.R"))

# Output testing
testthat::test_that("Outputs are as expected", {
  # All data objects are non-empty dataframes
  for(data_obj in list(dndR::creatures, dndR::spells, dndR::monster_table)){
    testthat::expect_true(is.data.frame(data_obj))
    testthat::expect_gte(nrow(data_obj), 1)
  }

  # Columns used by the query functions
  testthat::expect_true(all(c("creature_name", "creature_size", "creature_type",
                              "creature_xp", "creature_cr") %in% names(dndR::creatures)))
  testthat::expect_true(all(c("spell_name", "pc_class", "spell_level", "spell_school",
                              "ritual_cast", "casting_time") %in% names(dndR::spells)))
  testthat::expect_equal(names(dndR::monster_table),
                         c("Challenge", "DMG_XP", "Prof_Bonus", "Armor_Class",
                           "HP_Range", "HP_Average", "Attack_Bonus", "Save_DC"))

  # Monster table has one row for each challenge rating
  testthat::expect_equal(dndR::monster_table$Challenge, c(0, 0.125, 0.25, 0.5, 1:30))
})
