library(stringr)

message <- function(msg) {
  v <- strsplit(msg, ':')
  v <- unlist(v)
  v <- trimws(v)
  v[2]
}

log_level <- function(msg) {
  v <- unlist(strsplit(msg, ":"))
  v <- str_replace_all(v[1], "\\[|\\]", "")
  str_to_lower(v)
}

reformat <- function(msg) {
  paste0(message(msg), " (", log_level(msg), ")")
}

#hatefull level
#typeof: type
#lenght: # vector elements
#nchar: # characters in the string
#paste("bits", "of", "a", "string") -> "bits of a string"
#paste0("bits", "of", "a", "string") -> "bitsofastring"
#sprintf("A circle of radius %.1f has area %.2f", r, pi * r^2) -> "A circle of radius 5.3 has area 88.25"
#trimws("    messy string   ", wich) -> "messy string"
#substr("Exercism", 5, 7) -> "cis"
#strsplit("R, Python, Julia", ", ") -> "R"      "Python" "Julia"
#strsplit("Exercism", "") -> "E" "x" "e" "r" "c" "i" "s" "m"
