# Question 1

# Simulate the sum of two fair dice

roll_dice <- function(nExp){
  
  # Empty vector to save results
  dice_sum <- c()
  
  # Simulate
  for(i in 1:nExp){
    
    # Roll two fair dice with replacement
    dice <- sample(c(1,2,3,4,5,6), size=2, prob=c(1/6,1/6,1/6,1/6,1/6,1/6), replace=T)
    
    # Calculating the sum of two dice
    total <- sum(dice)
    
    dice_sum[i] <- total
  }
  
  return(dice_sum)
}

# Number of experiments
nExp <- 100000

# Simulate dice rolls
results <- roll_dice(nExp)

# Calculatnig the probabilities
probs <- table(results)/nExp

# Probabilities shown
probs


# B. Calculate the probabilities

# Probability of the sum being =7
p_equal <- probs[6]
p_equal

# Probability of the sum being <7
p_less <- sum(probs[1:5])
p_less

# Probability of the sum being >7
p_more <- sum(probs[7:11])
p_more



# C. Calculate the probability of the winning streak

# Empty vector to save results
wins <- c()

# Simulate
for(i in 1:nExp){
  
  # Simulating five rounds of dice rolls
  experiment <- roll_dice(5)
  
  # Wins
  less <- sum(experiment[1:3] < 7)
  equal <- sum(experiment[4:5] == 7)
  
  # The total number of wins
  wins[i] <- less + equal
}

# Calculating the probability of winning all 5 rounds
p_streak <- sum(wins == 5)/nExp
p_streak

