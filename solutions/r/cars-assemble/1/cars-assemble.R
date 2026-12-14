success_rate <- function(speed) {

  if (speed == 0) {
    y <- 0
  }
  else if (speed %in% 1:4) {
    y <- 1
  }
  else if (speed %in% 5:8) {
    y <- 0.9
  }
  else if (speed %in% 9) {
    y <- 0.8
  }
  else if (speed %in% 10) {
    y <- 0.77
  }
  y
}

production_rate_per_hour <- function(speed) {
  speed*success_rate(speed)*221
}

working_items_per_minute <- function(speed) {
  production_rate_per_hour(speed) %/% 60
}
