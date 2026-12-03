# Stærðir sem hægt er að breyta
fjoldi_A <- 6
fjoldi_B <- 10
fjoldi_tilrauna <- 1000

# Heildarsafnið
safn <- c(
  rep("A", fjoldi_A),
  rep("B", fjoldi_B)
)

# Tökum tvö stök í hverri tilraun, án endurtekningar
urtok <- replicate(
  fjoldi_tilrauna,
  sample(safn, size = 2, replace = FALSE)
)

# Skoðum fyrstu úrtökin
head(t(urtok))

# Er fyrra stakið sömu gerðar og það seinna?
somu_gerdar <- urtok[1, ] == urtok[2, ]

# Fjöldi tilvika
fjoldi_somu_gerdar <- sum(somu_gerdar)

# Hlutfall tilvika
hlutfall_somu_gerdar <- mean(somu_gerdar)

fjoldi_somu_gerdar
hlutfall_somu_gerdar