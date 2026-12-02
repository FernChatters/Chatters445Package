#' Play the FizzBuzz game by returning a vector of numbers from 1 to n,
#' replacing multiples of 3 with "Fizz", multiples of 5 with "Buzz",
#' and multiples of both with "Fizz-Buzz".
#'
#' This is still in the description part of the documentation and and it
#' will be until we see something that indicates a new section.
#'
#' @param n A real number
#' @return A vector called FizzBuzz of length n, containing the proper strings
#' @examples
#' FizzBuzz(15)
#' FizzBuzz(30)
#' @export
FizzBuzz <- function(n)
{
  if(n < 0)
  {
    stop("Error: n cannot be negative.")
  }

  if(n == 0)
  {
    stop("Error: n cannot be zero.")
  }

  if(is.infinite(n))
  {
    stop("Error: n cannot be infinite.")
  }
  FizzBuzz = NULL
  for(i in 1:n)
  {
    if(i %% 3 == 0 & i %% 5 == 0)
    {
      FizzBuzz[i] <- "Fizz-Buzz"
    }
    if(i %% 3 == 0 & i %% 5 != 0)
    {
      FizzBuzz[i] <- "Fizz"
    }
    if(i %% 3 != 0 & i %% 5 == 0)
    {
      FizzBuzz[i] <- "Buzz"
    }
    if(i %% 3 != 0 & i %% 5 != 0)
    {
      FizzBuzz[i] <- i
    }
  }
  return(FizzBuzz)
}
usethis::use_testthat()
