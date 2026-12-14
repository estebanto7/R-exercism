does_stack_include_card <- function(stack, card) {
  any(stack == card)
}

get_card_position <- function(stack, card) {
  y <- ifelse(does_stack_include_card(stack,card), which(stack == card), -1)
  y
}

is_each_card_even <- function(stack) {
  all(stack %% 2 == 0)
}

does_stack_include_odd_card <- function(stack) {
  any(stack %% 2 != 0)
}

get_first_odd_card <- function(stack) {
  df <- stack[stack %% 2 != 0]
  y <- ifelse(
     length(df) !=0 ,
    df[1],
    -1
  )
  y  
}

get_first_even_card_position <- function(stack) {
  df <- stack %% 2 == 0
  p <- which(df == TRUE)
  y <- ifelse(
    any(df == TRUE),
    p[1],
    -1
  )
  y
}
