resistor_bands <- c(
  'black'= 0,
  'brown'= 1,
  'red'= 2,
  'orange'= 3,
  'yellow'= 4,
  'green'= 5,
  'blue'= 6,
  'violet'= 7,
  'grey'= 8,
  'white'= 9
)

band_value <- function(band) {
  resistor_bands[[band]]
}

two_band_value <- function(bands) {
  stack <- 0 
  for (b in bands[1:2]) {
    stack <- stack * 10 + band_value(b)
  }
  stack
}

ohms <- function(bands) {
  two_band_value(bands) * 10^band_value(bands[3])
}
