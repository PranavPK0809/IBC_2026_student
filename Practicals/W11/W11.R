# Question 1

# Creating the positions for the symbols
x <- rep(1:5, 6)
y <- rep(6:1, each=5)

# Plotting the symbols 0 --> 25
plot(x[1:26], y[1:26], pch=0:25, cex=2.5,
     yaxt="n", xaxt="n", ann=FALSE,
     xlim=c(0.5, 5.25), ylim=c(0.5, 6.5))

# Adding labels
text(x[1:26]-0.4, y[1:26], 0:25)


# Question 2

# Access the penguin data
penguins <- read.csv("penguins.csv")

# Data
head(penguins)

# Colors and symbols for each species
colors <- rep(NA, nrow(penguins))
symbols <- rep(NA, nrow(penguins))

colors[penguins$species == "Adelie"] <- "orange"
colors[penguins$species == "Chinstrap"] <- "blue"
colors[penguins$species == "Gentoo"] <- "darkgreen"

symbols[penguins$species == "Adelie"] <- 16
symbols[penguins$species == "Chinstrap"] <- 17
symbols[penguins$species == "Gentoo"] <- 15

# Plotting flipper length vs. body mass
plot(penguins$flipper_length_mm, penguins$body_mass_g,
     xlab="Flipper Length (mm)", ylab="Body Mass (g)",
     pch=symbols, col=colors,
     main="Penguin Flipper Length vs Body Mass")

# Legend
legend("topleft",
       c("Adelie", "Chinstrap", "Gentoo"),
       pch=c(16,17,15),
       col=c("orange","blue","darkgreen"))