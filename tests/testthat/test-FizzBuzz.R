test_that("FizzBuzz output length matches input n", {
  expect_equal(length(FizzBuzz(15)), 15)
  expect_equal(length(FizzBuzz(30)), 30)
  expect_equal(length(FizzBuzz(100)), 100)
})
test_that("FizzBuzz catches invalid negative inputs", {
  expect_error(FizzBuzz(-1), "n cannot be negative")
  expect_error(FizzBuzz(-5), "n cannot be negative")
})

test_that("FizzBuzz catches zero input", {
  expect_error(FizzBuzz(0), "n cannot be zero")
})

test_that("FizzBuzz catches infinite inputs", {
  expect_error(FizzBuzz(Inf), "n cannot be infinite")
  expect_error(FizzBuzz(-Inf), "n cannot be negative")
})
