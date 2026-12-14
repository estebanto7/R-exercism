get_item <- function(stack, position) {
  stack[position]
}

set_item <- function(stack, position, replacement_card) {
  stack[position] <- replacement_card
  return(stack)
}

insert_item_at_top <- function(stack, new_card) {
  stack[length(stack)+1] <- new_card
  return(stack)
}

remove_item <- function(stack, position) {
  stack[-position]
}

check_size_of_stack <- function(stack, stack_size) {
  len <- length(stack)
  stack_size == len
}

remove_item_from_top <- function(stack) {
  len <- length(stack)
  stack[-len]
}

insert_item_at_bottom <- function(stack, new_card) {
  stack <- c(new_card, stack)
  stack
}

remove_item_at_bottom <- function(stack) {
  stack[-1]
}
