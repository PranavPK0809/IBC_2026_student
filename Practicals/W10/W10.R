# Question 1

# Open the toad handedness data
toads <- read.delim("Toad_Handedness.tsv")

# Checking the data
head(toads)

# Checking the # of toads
nrow(toads)

# Define empty vector to save results
p_values <- c()

# Define number of experiments
nExp <- 100000

# Simulation for each toad
for(j in 1:nrow(toads)){
  right_ct <- c()
  
  for(i in 1:nExp){
    # Sample "right" or "left" 
    experiment <- sample(c("R", "L"), size=toads$N_trials[j], prob=c(0.5, 0.5), replace=T)
    
    # Count the # of "R"
    right <- sum(experiment == "R")
    
    # Save results
    right_ct[i] <- right
  }
  
  # Calculating the p-value
  p_values[j] <- sum(abs(right_ct - toads$N_trials[j]/2) >= abs(toads$N_rights[j] - toads$N_trials[j]/2))/nExp
}

p_values

# Toad data with the p-values
toads$p_values <- p_values

# Results
toads

# Save handedness results
handedness <- c()

# Classify each toad
for(i in 1:nrow(toads)){
  if(toads$p_values[i] < 0.05){
    if(toads$N_rights[i] > toads$N_trials[i]/2){
      handedness[i] <- "Right"
    } else {
      handedness[i] <- "Left"
    }
  } else {
    handedness[i] <- "None"
  }
}

# Adding results to the data
toads$handedness <- handedness

# Results
toads

# # Question 2 - Are toads equally likely to be right or left handed?

# Count right and left handed toads
nRight <- sum(toads$handedness == "Right")
nLeft <- sum(toads$handedness == "Left")

# Total number of toads with a its own handedness
nToads <- nRight + nLeft

nRight
nLeft
nToads

# Define vector to save results
right_ct <- c()

# Number of experiments
nExp <- 100000

# Simulate
for(i in 1:nExp){
  # Sample "right" or "left" 14 times
  experiment <- sample(c("R", "L"), size=nToads, prob=c(0.5, 0.5), replace=T)
  
  # Count the number of "R"
  right <- sum(experiment == "R")
  
  # Results
  right_ct[i] <- right
}

# Calculating probabilities
probs <- table(right_ct)/nExp
probs

# Calculate the p-value
sum(c(probs[1:4], probs[12:15]))


# Question 3: Are male and female toads equally likely to be right-handed?
# The number of males and females
nMale <- sum(toads$Sex == "M")
nFemale <- sum(toads$Sex == "F")

# Count right handed males and females
rightMale <- sum(toads$Sex == "M" & toads$handedness == "Right")
rightFemale <- sum(toads$Sex == "F" & toads$handedness == "Right")

# The ratio of right handed toads
propMale <- rightMale/nMale
propFemale <- rightFemale/nFemale

# Difference in ratios
diff_obs <- propMale - propFemale

nMale
nFemale
rightMale
rightFemale
diff_obs

# Empty vector to save results
diff_random <- c()

# Number of randomizations
nPer <- 10000

# Randomize the gender labels
for(i in 1:nPer){
  sex_shuf <- sample(toads$Sex, size=length(toads$Sex), replace=F)
  
  # Counting right handed males and females
  rightMale <- sum(sex_shuf == "M" & toads$handedness == "Right")
  rightFemale <- sum(sex_shuf == "F" & toads$handedness == "Right")
  
  # The difference in proportions
  diff_random[i] <- rightMale/nMale - rightFemale/nFemale
}

# The p-value
sum(abs(diff_random) >= abs(diff_obs))/nPer

#-------------------------------------------------------------------------------

# Assortative Mating in Animals

# Load the  mating data
jiang <- read.delim("Jiang2013_data.csv")

# Check the data
head(jiang)

# Question 1
# Calculate mean r for a taxon
mean_r <- function(taxon){
  values <- jiang$r[jiang$Taxon == taxon]
  return(mean(values))
}

# Test
mean_r("Fish")


# Question 2
# Mean r for Fish
fish_mean <- mean_r("Fish")

# Define vector to save results
random_means <- c()

# Define number of randomizations
nPer <- 50000

# Randomly sample 37 values
for(i in 1:nPer){
  experiment <- sample(jiang$r, size=37, replace=F)
  
  # The mean
  random_means[i] <- mean(experiment)
}

# The p-value
sum(random_means >= fish_mean)/nPer

# Question 3
unique(jiang$Taxon)

taxa <- unique(jiang$Taxon)

# Define vectors to save results
mean_values <- c()
p_values <- c()

# Number of randomizations
nPer <- 50000

# Repeat for each taxon
for(j in 1:length(taxa)){
  
  # r values for this taxon
  values <- jiang$r[jiang$Taxon == taxa[j]]
  
  # Mean and sample size
  mean_values[j] <- mean_r(taxa[j])
  n <- length(values)
  
  # Randomization results
  random_means <- c()
  
  for(i in 1:nPer){
    experiment <- sample(jiang$r, size=n, replace=F)
    random_means[i] <- mean(experiment)
  }
  
  # P-value
  p_values[j] <- sum(random_means >= mean_values[j])/nPer
}

# Results
data.frame(Taxon=taxa, Mean_r=mean_values, p_value=p_values)