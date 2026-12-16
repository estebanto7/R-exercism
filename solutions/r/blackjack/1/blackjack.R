library(dplyr)

parse_card <- function(card) {
  recode_values(
  card  , 
  'two' ~ 2,
  'three' ~ 3,
  'four' ~ 4, 
  'five' ~ 5, 
  'six' ~ 6,
  'seven' ~ 7,
  'eight' ~ 8, 
  'nine' ~ 9, 
  c('ten', 'jack', 'queen', 'king') ~ 10,
  'ace' ~ 11,
  default = 0
  )
}

first_turn <- function(card1, card2, dealer_card) {
  case_when(
    parse_card(card1) == 11 & parse_card(card2) == 11 ~ "P",
    (parse_card(card1)+parse_card(card2)) == 21 & !(parse_card(dealer_card) %in% c(10,11)) ~ "W",
    (parse_card(card1)+parse_card(card2)) == 21 & (parse_card(dealer_card) %in% c(10,11)) ~ "S",
    (parse_card(card1)+parse_card(card2)) %in% 17:20 ~ "S",
    (parse_card(card1)+parse_card(card2)) %in% 12:16 & parse_card(dealer_card) < 7 ~ "S",
    (parse_card(card1)+parse_card(card2)) %in% 12:16 & parse_card(dealer_card) >= 7 ~ "H",
    (parse_card(card1)+parse_card(card2)) <= 11 ~ "H"
  )
}


# recode_values: varias codicionales crea un vector nuevo
# replace_values: actualizar 
# case_when

