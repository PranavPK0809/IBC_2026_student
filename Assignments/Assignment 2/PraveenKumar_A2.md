Assignment 2: R and HPC
================
Pranav Praveen Kumar
2026-12-07

## Question 1: Loaded Dice

### A: Sums of two fair dice

``` r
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
```

    ## results
    ##       2       3       4       5       6       7       8       9      10      11 
    ## 0.02760 0.05529 0.08344 0.11098 0.13944 0.16654 0.13778 0.11195 0.08338 0.05540 
    ##      12 
    ## 0.02820

#### Explanation

I made a roll_dice() function to show the simulation of the sum of two
fair dice. Sample() functions chooses two numbers between 1 and 6 with
equal probabilities. The loop does the calculations for 100000
simulations and table() was used to count of how many times each
possible dice sum occurred and divided them by the total simulations.
This then lead to the calculation of probabilities.

### B:Probability of the dice adding to exactly 7, less than 7, and more than 7.

``` r
# Probability of the sum being =7
p_equal <- probs[6]
p_equal
```

    ##       7 
    ## 0.16654

``` r
# Probability of the sum being <7
p_less <- sum(probs[1:5])
p_less
```

    ## [1] 0.41675

``` r
# Probability of the sum being >7
p_more <- sum(probs[7:11])
p_more
```

    ## [1] 0.41671

#### Explanation

The table made from part A was used to calculate these three
probabilities. I used the sixth position for exactly 7. I used
sum(probs\[1:5\]) to add the probabilities of rolling a 2, 3, 4, 5, or
6. I also used sum(probs\[7:11\]) to add the probabilities of rolling an
8, 9, 10, 11, or 12.

### C: Calculating the probability of the winning streak

``` r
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
```

    ## [1] 0.00197

#### Explanation

I used roll_dice(5) to run five rounds and ran the experiment 100,000
times using the for loop using nExp. I measured the wins by seeing if
the first three sums were less than 7 and the last two were equal to 7.
The number of times the friend won all five rounds was divided by the
total number of simulations and got a probability value of 0.19%.
Winning by chance all five rounds is very unlikely given they were using
a fair dice.

## Question 2: Calculating final grades

### A. Calculating the final grade for a single student

# A. Function to calculate the final grade

``` r
grades <- read.csv("2214_Grades_sim.csv")

head(grades)
```

    ##   Student Practical_1 Practical_2 Practical_3 Practical_4 Practical_5
    ## 1       1         100         100         100         100         100
    ## 2       2         100         100         100           0         100
    ## 3       3         100         100           0         100         100
    ## 4       4           0         100         100         100         100
    ## 5       5         100         100         100         100         100
    ## 6       6         100           0         100           0         100
    ##   Practical_6 Practical_7 Practical_8 Practical_9 Practical_10 Practical_11
    ## 1         100           0           0         100          100          100
    ## 2           0           0         100           0          100          100
    ## 3           0         100         100         100            0          100
    ## 4         100         100         100           0          100          100
    ## 5         100         100         100         100          100            0
    ## 6         100         100           0           0          100          100
    ##   Assignment_1 Assignment_2 PeerGrading_A1 PeerGrading_A2 Project_Topic
    ## 1           90           50            100            100           100
    ## 2           86           95              0            100           100
    ## 3           72           67            100            100           100
    ## 4           46           60            100            100           100
    ## 5           88           61              0            100           100
    ## 6           76           80            100              0           100
    ##   Project_Proposal_Pres Project_Final_Report Project_Final_Pres
    ## 1                    76                   70                 67
    ## 2                    95                   42                 51
    ## 3                    74                   56                 55
    ## 4                   100                   99                100
    ## 5                    92                   57                 76
    ## 6                    88                   75                 80

``` r
final_grade <- function(i){

  # Average practical grade
  P <- sum(grades[i,2:12])/11

  # Average assignment grade
  A <- sum(grades[i,13:14])/2

  # Average peer grading grade
  G <- sum(grades[i,15:16])/2

  # Final project grade
  FP <- 0.05*grades$Project_Topic[i] +
        0.10*grades$Project_Proposal_Pres[i] +
        0.425*grades$Project_Final_Report[i] +
        0.425*grades$Project_Final_Pres[i]

  # Final grade
  Grade <- 0.4*P + 0.15*A + 0.15*G + 0.3*FP

  return(Grade)
}

# Calculating the final grade for the 1st student
final_grade(1)
```

    ## [1] 79.47477

#### Explanation

I created a function named final_grade() to calculate the final grade of
a student. I added the grade in each category using sum() and divided by
the number of grades to get the mean. For the project grade, I
multiplied the topic grade by 0.05, the proposal presentation grade by
0.10, and both the final report and final presentation grades by 0.425
each. I then added them together because each part of the project is
worth a different percentage. I used final_grade(1) to find the grade of
the first student.

### B. Calculating final grades using a loop

``` r
# Empty vector to save final grades
final_grades <- c()

# Calculate the final grade for each student
for(i in 1:nrow(grades)){

  final_grades[i] <- final_grade(i)
}

# Add final grades to the data
grades$Final_Grade <- final_grades

# Show results
grades
```

    ##    Student Practical_1 Practical_2 Practical_3 Practical_4 Practical_5
    ## 1        1         100         100         100         100         100
    ## 2        2         100         100         100           0         100
    ## 3        3         100         100           0         100         100
    ## 4        4           0         100         100         100         100
    ## 5        5         100         100         100         100         100
    ## 6        6         100           0         100           0         100
    ## 7        7         100         100         100           0         100
    ## 8        8           0         100         100           0         100
    ## 9        9         100           0           0         100         100
    ## 10      10         100         100         100         100         100
    ## 11      11         100         100         100         100           0
    ## 12      12         100         100         100         100         100
    ## 13      13           0         100           0         100           0
    ## 14      14         100         100         100         100           0
    ## 15      15         100         100         100         100         100
    ## 16      16         100         100         100         100         100
    ##    Practical_6 Practical_7 Practical_8 Practical_9 Practical_10 Practical_11
    ## 1          100           0           0         100          100          100
    ## 2            0           0         100           0          100          100
    ## 3            0         100         100         100            0          100
    ## 4          100         100         100           0          100          100
    ## 5          100         100         100         100          100            0
    ## 6          100         100           0           0          100          100
    ## 7          100         100         100         100          100          100
    ## 8          100           0           0         100            0          100
    ## 9          100         100         100         100          100            0
    ## 10         100         100         100         100          100          100
    ## 11         100         100         100         100          100          100
    ## 12         100         100         100         100          100          100
    ## 13         100         100         100           0          100            0
    ## 14           0         100         100         100          100            0
    ## 15         100         100           0         100            0            0
    ## 16         100         100         100           0          100          100
    ##    Assignment_1 Assignment_2 PeerGrading_A1 PeerGrading_A2 Project_Topic
    ## 1            90           50            100            100           100
    ## 2            86           95              0            100           100
    ## 3            72           67            100            100           100
    ## 4            46           60            100            100           100
    ## 5            88           61              0            100           100
    ## 6            76           80            100              0           100
    ## 7            94           80            100            100           100
    ## 8            88           90            100              0           100
    ## 9            77           82            100            100           100
    ## 10           69           85            100            100           100
    ## 11           89           75            100              0           100
    ## 12           86           92              0            100             0
    ## 13           65           77            100            100             0
    ## 14           70           95            100            100           100
    ## 15           75           64            100            100           100
    ## 16           60           87            100            100           100
    ##    Project_Proposal_Pres Project_Final_Report Project_Final_Pres Final_Grade
    ## 1                     76                   70                 67    79.47477
    ## 2                     95                   42                 51    62.73705
    ## 3                     74                   56                 55    72.38841
    ## 4                    100                   99                100    85.54977
    ## 5                     92                   57                 76    76.25614
    ## 6                     88                   75                 80    68.55705
    ## 7                    100                   89                100    93.01114
    ## 8                     69                   73                 93    67.40318
    ## 9                     98                   64                 78    78.56091
    ## 10                    91                   71                 72    89.01250
    ## 11                    85                   93                 98    84.56614
    ## 12                    73                   85                 87    84.97000
    ## 13                    96                   97                 82    73.17068
    ## 14                   100                  100                100    86.46591
    ## 15                    90                   74                 79    78.22341
    ## 16                    95                   75                 67    84.84364

#### Explanation

I made a empty vector final_grades to store the final grades of each
student. nrow(grades) is used in a loop to go through each student to
calculate their final grade using final_grade(). The results were added
to a column called Final_Grade.

### C. Calculating final grades using vectorization

``` r
# Function using a loop
loop_grade <- function(grades){

  final_grades <- c()

  for(i in 1:nrow(grades)){
    final_grades[i] <- final_grade(i)
  }

  return(final_grades)
}

# Vectorization function
vector_grade <- function(grades){

  # Average practical grades
  P <- (grades[,2] + grades[,3] + grades[,4] +
        grades[,5] + grades[,6] + grades[,7] +
        grades[,8] + grades[,9] + grades[,10] +
        grades[,11] + grades[,12])/11

  # Average assignment grades
  A <- (grades[,13] + grades[,14])/2

  # Average peer grading grades
  G <- (grades[,15] + grades[,16])/2

  # Final project grades
  FP <- 0.05*grades$Project_Topic +
        0.10*grades$Project_Proposal_Pres +
        0.425*grades$Project_Final_Report +
        0.425*grades$Project_Final_Pres

  # Final grades
  Grade <- 0.4*P + 0.15*A + 0.15*G + 0.3*FP

  return(Grade)
}

# Execution time of loop
system.time(loop_grade(grades))
```

    ##    user  system elapsed 
    ##       0       0       0

``` r
# Execution time of vectorized operation
system.time(vector_grade(grades))
```

    ##    user  system elapsed 
    ##    0.01    0.00    0.01

``` r
# Vectorized grades to the data
grades$Final_Grade_Vector <- vector_grade(grades)

grades
```

    ##    Student Practical_1 Practical_2 Practical_3 Practical_4 Practical_5
    ## 1        1         100         100         100         100         100
    ## 2        2         100         100         100           0         100
    ## 3        3         100         100           0         100         100
    ## 4        4           0         100         100         100         100
    ## 5        5         100         100         100         100         100
    ## 6        6         100           0         100           0         100
    ## 7        7         100         100         100           0         100
    ## 8        8           0         100         100           0         100
    ## 9        9         100           0           0         100         100
    ## 10      10         100         100         100         100         100
    ## 11      11         100         100         100         100           0
    ## 12      12         100         100         100         100         100
    ## 13      13           0         100           0         100           0
    ## 14      14         100         100         100         100           0
    ## 15      15         100         100         100         100         100
    ## 16      16         100         100         100         100         100
    ##    Practical_6 Practical_7 Practical_8 Practical_9 Practical_10 Practical_11
    ## 1          100           0           0         100          100          100
    ## 2            0           0         100           0          100          100
    ## 3            0         100         100         100            0          100
    ## 4          100         100         100           0          100          100
    ## 5          100         100         100         100          100            0
    ## 6          100         100           0           0          100          100
    ## 7          100         100         100         100          100          100
    ## 8          100           0           0         100            0          100
    ## 9          100         100         100         100          100            0
    ## 10         100         100         100         100          100          100
    ## 11         100         100         100         100          100          100
    ## 12         100         100         100         100          100          100
    ## 13         100         100         100           0          100            0
    ## 14           0         100         100         100          100            0
    ## 15         100         100           0         100            0            0
    ## 16         100         100         100           0          100          100
    ##    Assignment_1 Assignment_2 PeerGrading_A1 PeerGrading_A2 Project_Topic
    ## 1            90           50            100            100           100
    ## 2            86           95              0            100           100
    ## 3            72           67            100            100           100
    ## 4            46           60            100            100           100
    ## 5            88           61              0            100           100
    ## 6            76           80            100              0           100
    ## 7            94           80            100            100           100
    ## 8            88           90            100              0           100
    ## 9            77           82            100            100           100
    ## 10           69           85            100            100           100
    ## 11           89           75            100              0           100
    ## 12           86           92              0            100             0
    ## 13           65           77            100            100             0
    ## 14           70           95            100            100           100
    ## 15           75           64            100            100           100
    ## 16           60           87            100            100           100
    ##    Project_Proposal_Pres Project_Final_Report Project_Final_Pres Final_Grade
    ## 1                     76                   70                 67    79.47477
    ## 2                     95                   42                 51    62.73705
    ## 3                     74                   56                 55    72.38841
    ## 4                    100                   99                100    85.54977
    ## 5                     92                   57                 76    76.25614
    ## 6                     88                   75                 80    68.55705
    ## 7                    100                   89                100    93.01114
    ## 8                     69                   73                 93    67.40318
    ## 9                     98                   64                 78    78.56091
    ## 10                    91                   71                 72    89.01250
    ## 11                    85                   93                 98    84.56614
    ## 12                    73                   85                 87    84.97000
    ## 13                    96                   97                 82    73.17068
    ## 14                   100                  100                100    86.46591
    ## 15                    90                   74                 79    78.22341
    ## 16                    95                   75                 67    84.84364
    ##    Final_Grade_Vector
    ## 1            79.47477
    ## 2            62.73705
    ## 3            72.38841
    ## 4            85.54977
    ## 5            76.25614
    ## 6            68.55705
    ## 7            93.01114
    ## 8            67.40318
    ## 9            78.56091
    ## 10           89.01250
    ## 11           84.56614
    ## 12           84.97000
    ## 13           73.17068
    ## 14           86.46591
    ## 15           78.22341
    ## 16           84.84364

#### Explanation

I used vectorization to calculate the final grades for all students at
once instead of using a loop to go through each student individually.
The math calculations for percentages are the same as the ones from part
A but this time it was implemented to entire column so that the grades
for all students could be calculated at once without using a loop. As
said in the assignment, I used system.time() to compare how long both
the methods took. The vectorized grades were added to a new column
lastly.

### D. Converting numerical grades to letter grades

``` r
# Function to find the letter grade
letter_grade <- function(grade){

  if(grade >= 93){
    letter <- "A"
  } else if(grade >= 90){
    letter <- "A-"
  } else if(grade >= 87){
    letter <- "B+"
  } else if(grade >= 83){
    letter <- "B"
  } else if(grade >= 80){
    letter <- "B-"
  } else if(grade >= 77){
    letter <- "C+"
  } else if(grade >= 73){
    letter <- "C"
  } else if(grade >= 70){
    letter <- "C-"
  } else if(grade >= 67){
    letter <- "D+"
  } else if(grade >= 63){
    letter <- "D"
  } else if(grade >= 60){
    letter <- "D-"
  } else {
    letter <- "F"
  }

  return(letter)
}

# Empty vector to save the letter grades
letter_grades <- c()

# Letter grade for each student
for(i in 1:nrow(grades)){
  letter_grades[i] <- letter_grade(grades$Final_Grade[i])
}

# Adding letter grades to the data
grades$Letter_Grade <- letter_grades

# Results
grades
```

    ##    Student Practical_1 Practical_2 Practical_3 Practical_4 Practical_5
    ## 1        1         100         100         100         100         100
    ## 2        2         100         100         100           0         100
    ## 3        3         100         100           0         100         100
    ## 4        4           0         100         100         100         100
    ## 5        5         100         100         100         100         100
    ## 6        6         100           0         100           0         100
    ## 7        7         100         100         100           0         100
    ## 8        8           0         100         100           0         100
    ## 9        9         100           0           0         100         100
    ## 10      10         100         100         100         100         100
    ## 11      11         100         100         100         100           0
    ## 12      12         100         100         100         100         100
    ## 13      13           0         100           0         100           0
    ## 14      14         100         100         100         100           0
    ## 15      15         100         100         100         100         100
    ## 16      16         100         100         100         100         100
    ##    Practical_6 Practical_7 Practical_8 Practical_9 Practical_10 Practical_11
    ## 1          100           0           0         100          100          100
    ## 2            0           0         100           0          100          100
    ## 3            0         100         100         100            0          100
    ## 4          100         100         100           0          100          100
    ## 5          100         100         100         100          100            0
    ## 6          100         100           0           0          100          100
    ## 7          100         100         100         100          100          100
    ## 8          100           0           0         100            0          100
    ## 9          100         100         100         100          100            0
    ## 10         100         100         100         100          100          100
    ## 11         100         100         100         100          100          100
    ## 12         100         100         100         100          100          100
    ## 13         100         100         100           0          100            0
    ## 14           0         100         100         100          100            0
    ## 15         100         100           0         100            0            0
    ## 16         100         100         100           0          100          100
    ##    Assignment_1 Assignment_2 PeerGrading_A1 PeerGrading_A2 Project_Topic
    ## 1            90           50            100            100           100
    ## 2            86           95              0            100           100
    ## 3            72           67            100            100           100
    ## 4            46           60            100            100           100
    ## 5            88           61              0            100           100
    ## 6            76           80            100              0           100
    ## 7            94           80            100            100           100
    ## 8            88           90            100              0           100
    ## 9            77           82            100            100           100
    ## 10           69           85            100            100           100
    ## 11           89           75            100              0           100
    ## 12           86           92              0            100             0
    ## 13           65           77            100            100             0
    ## 14           70           95            100            100           100
    ## 15           75           64            100            100           100
    ## 16           60           87            100            100           100
    ##    Project_Proposal_Pres Project_Final_Report Project_Final_Pres Final_Grade
    ## 1                     76                   70                 67    79.47477
    ## 2                     95                   42                 51    62.73705
    ## 3                     74                   56                 55    72.38841
    ## 4                    100                   99                100    85.54977
    ## 5                     92                   57                 76    76.25614
    ## 6                     88                   75                 80    68.55705
    ## 7                    100                   89                100    93.01114
    ## 8                     69                   73                 93    67.40318
    ## 9                     98                   64                 78    78.56091
    ## 10                    91                   71                 72    89.01250
    ## 11                    85                   93                 98    84.56614
    ## 12                    73                   85                 87    84.97000
    ## 13                    96                   97                 82    73.17068
    ## 14                   100                  100                100    86.46591
    ## 15                    90                   74                 79    78.22341
    ## 16                    95                   75                 67    84.84364
    ##    Final_Grade_Vector Letter_Grade
    ## 1            79.47477           C+
    ## 2            62.73705           D-
    ## 3            72.38841           C-
    ## 4            85.54977            B
    ## 5            76.25614            C
    ## 6            68.55705           D+
    ## 7            93.01114            A
    ## 8            67.40318           D+
    ## 9            78.56091           C+
    ## 10           89.01250           B+
    ## 11           84.56614            B
    ## 12           84.97000            B
    ## 13           73.17068            C
    ## 14           86.46591            B
    ## 15           78.22341           C+
    ## 16           84.84364            B

#### Explanation

I created a function called letter_grade() that will check the number
grade and assign the appropriate letter grade based on the else if
statement conditions I started with A and went down to an F. The result
was added to a new column.

# Question 3: Parallelize that!

I connected to the Virginia Tech VPN and used SSH to log into
TinkerCliffs through Git Bash

``` bash
ssh pranavvishnu2005@tinkercliffs1.arc.vt.edu
```

### Making a directory for myself

I went to the directory and created my own folder to store the results.

``` bash
cd /scratch/marquezlab/BIOL2214/
ls
mkdir PraveenKumar_A2
cd PraveenKumar_A2
pwd
```

### Checking the files

The following commands were used to look at the script, check names, and
find total number of samples.

``` bash
cat ../download_clean_qc.sh
head ../SampleList.txt
wc -l ../SampleList.txt
quota
```

58 samples were present in SampleList.txt

### Submitting the first job

I submitted a job for just one sample to make sure that the script
worked correctly before proceeding with all 58 samples.

``` bash
sbatch --account biol2214 --time 2:00:00 --cpus-per-task 2 --mem 8G --export sample=SRR11020284 -o SRR11020284.log ../download_clean_qc.sh
```

The status of job was checked using these codes

``` bash
squeue
ls
cat SRR11020284.log
```

### Submitting the remaining jobs

I used tail -n 57 to submit the remaining 57 samples. I used a for loop
to submit a separate job for each sample and saved the output of each
job in its own log file.

``` bash
for i in `tail -n 57 ../SampleList.txt`;
  do
  sbatch --account biol2214\
  --time 2:00:00 --cpus-per-task 2 --mem 8G\
  --export sample=$i -o "$i".log\
  ../download_clean_qc.sh

  sleep 1
done
```

### Checking the results

I used squeue function to check the status of the jobs and ls to check
the files that were being generated.

``` bash
squeue
ls
```

After submitting the jobs, I used the ls function to find out that there
were 2 HTML files, 2 FASTQ files and 2 zip files, log files and sample
folders in all of the 58 samples. They should all be present in the
TinkerCliffs directory under my name.
