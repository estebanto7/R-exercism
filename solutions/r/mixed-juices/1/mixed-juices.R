library(dplyr)

time_to_mix_juice <- function(juice) {
  case_when(
    juice == "Pure Strawberry Joy" ~ 0.5,
    juice %in% c("Energizer", "Green Garden") ~ 1.5,
    juice == "Tropical Island" ~ 3,
    juice == "All or Nothing" ~ 5,
    .default = 2.5
  ) 
}

limes_to_cut <- function(needed, limes) {
  if (length(limes) == 0) {
    return(0)
  }
  
   gajos <- recode_values(
    limes,
    "small" ~ 6,
    "medium" ~ 8,
    "large" ~ 10
  )
  
  count <- 0
  limes2cut <- 0
  i <- 1
  
  while (count < needed && i <= length(limes)) {
    count <- count + gajos[i]
    limes2cut <- limes2cut + 1
    i <- i+1
  }

  return(limes2cut)
}

order_times <- function(orders) {
  for (o in orders) {
    print(time_to_mix_juice(o))
  }
}

remaining_orders <- function(time_left, orders) {
  if (time_left <= 0 || length(orders) == 0) {return(orders)}
  
  time <- time_to_mix_juice(orders)
  i <- 1

  while (time_left > 0 && i <= length(orders)) {
    time_left <- time_left - time[i]
    i <- i + 1
  }
  return(orders[-(1:i-1)])
}
