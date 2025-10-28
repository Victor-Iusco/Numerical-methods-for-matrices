Iusco Victor Stefan - Numerical methods for matrices

Task 1 - anomaly_detection

check_predictions.m:

The function calculates the number of true positives, false positives, and false negatives, given two sets of predictions and true values. True positives are the cases where the prediction and the true value are both 1. False positives are the cases where the prediction is 1, but the true value is 0. False negatives are the cases where the prediction is 0, but the true value is 1. These metrics are useful for evaluating the performance of a classification model.

estimate_gaussian.m:

The function calculates the mean values and variances for each feature (column) from an input matrix 'X'. The mean(X, 1) function is used to calculate the mean values of each column. Then, the data is centered by subtracting the mean values from each feature. Finally, the variance of each feature is calculated by multiplying the centered matrix by its transpose and dividing by the number of rows in 'X'. This function is useful in statistics and machine learning, where it is often necessary to estimate the parameters of a Gaussian distribution.

gaussian_distribution.m:

The function calculates the probability for a multivariate Gaussian distribution. The function receives an 'X' matrix, a mean value, and a variance matrix as parameters. Inside the function, the number of features (columns) in 'X' is calculated. Then, the probability is calculated using the formula for the multivariate Gaussian distribution. The formula includes a scalar term, a negative exponential, and a sum. The scalar term is the inverse of the product of (2*pi) raised to the power (n/2) and the square root of the determinant of the variance matrix. The negative exponential is applied to a sum, which is calculated on the second dimension (columns) and includes the product of the difference between 'X' and the mean value, the pseudo-inverse of the variance matrix, and the difference between 'X' and the mean value. This function is useful in statistics and machine learning, where it is often necessary to calculate the probability for a multivariate Gaussian distribution.

identify_outliers.m:

The function identifies outliers in a dataset 'X', using a validation set 'yval'. The function begins by estimating the mean values and variances for each feature (column) in 'X' using the estimate_gaussian function. Then, it calculates the probabilities for each data point in 'X' using the multivariate Gaussian distribution, with the help of the multivariate_gaussian function. After that, it determines the optimal threshold 'epsilon', the F1 score, precision, and recall using the 'yval' validation set and the calculated probabilities, via the optimal_threshold function. Finally, it identifies the outliers as being the data points for which the probability is less than the 'epsilon' threshold, using the find function. This function is useful in data analysis and machine learning, where it is often necessary to identify outliers in a dataset.

multivariate_gaussian.m:

The function calculates the probability for a multivariate Gaussian distribution. The function receives an 'X' matrix, a mean value, and a variance matrix as parameters. Inside the function, the number of features (columns) in 'X' is calculated, and the difference between each data point in 'X' and the mean values is calculated. The probability is then calculated using the formula for the multivariate Gaussian distribution. The formula includes a scalar term, a negative exponential, and a sum. The scalar term is the inverse of the product of (2*pi) raised to the power (n/2) and the square root of the determinant of the variance matrix. The negative exponential is applied to a sum, which is calculated on the second dimension (columns) and includes the product of the difference between 'X' and the mean value, the inverse of the variance matrix, and the difference between 'X' and the mean value. This function is useful in statistics and machine learning, where it is often necessary to calculate the probability for a multivariate Gaussian distribution.

optimal_threshold.m:

The function determines the optimal threshold for identifying outliers in a dataset. The function receives a set of true values 'truths' and a set of probabilities 'probabilities' as parameters. Inside the function, the best values for epsilon and F1 are initialized to 0. Then, the step size is calculated to iterate through the probability range, and this range is iterated with the calculated step. For each value of epsilon, predictions are obtained as the cases where the probability is less than epsilon. The number of true positives, false positives, and false negatives is calculated using the check_predictions function. Precision and recall are calculated, then the F1 score is calculated. If the current F1 score is better than the best F1 score so far, the best values for epsilon and F1 are updated. This function is useful in machine learning, where it is often necessary to determine the optimal threshold for identifying outliers in a dataset.

Task 2 - kernel_regression

build_kernel.m:

The function builds a kernel matrix using a specified function and a dataset 'X'. The function receives the 'X' matrix, a function 'f', and a parameter for the 'f' function called 'f_param' as parameters. Inside the function, the number of rows in 'X' is obtained, and the kernel matrix is initialized with zeros. Then, the kernel matrix is traversed, and each element is filled with the result of calling the 'f' function on the corresponding pairs of rows from 'X'. The 'f' function is called with two vectors (rows from 'X') and the 'f_param' parameter as arguments. This function is useful in machine learning, where kernel matrices are used in algorithms like Support Vector Machines (SVMs) and kernel methods for PCA.

cholesky.m:

The function implements the Cholesky decomposition on a square matrix A. The Cholesky decomposition is a decomposition of a Hermitian, positive-definite matrix into the product of a lower triangular matrix and its conjugate transpose. Here is a step-by-step explanation: The cholesky(A) function receives a matrix A as input. It first checks if the matrix A is square (i.e., has the same number of rows and columns). If not, it throws an error. It initializes a new matrix L of the same size as A, filled with zeros. Then it performs the Cholesky decomposition using a nested loop. For each element L(i, j) in the lower triangular part of L (including the diagonal), it does the following: If i is equal to j (i.e., the element is on the main diagonal), it calculates L(i, j) as the square root of the difference between A(i, i) and the sum of the squares of row i of L. If i is not equal to j (i.e., the element is not on the main diagonal), it calculates L(i, j) as the difference between A(i, j) and the dot product of row i and column j of L, divided by L(j, j). The function returns the lower triangular matrix L as the result of the Cholesky decomposition of A.

conjugate_gradient.m:

The function implements the conjugate gradient method for solving linear systems. The function conjugate_gradient(A, b, x0, tol, max_iter) receives a matrix A, a vector b, an initial vector x0, a tolerance tol, and a maximum number of iterations max_iter as input. Within a loop, the solution x, the residual r, and the search direction v are updated until the maximum number of iterations is reached or the norm of the residual becomes smaller than the tolerance. The function returns the solution x of the linear system.

eval_value.m:

The function calculates a prediction based on a training dataset X, an input vector x, a kernel function f, a parameter for the kernel function f_param, and a coefficient vector a. The function iterates through each training example in X, calculates the kernel value between x and the training example, and adds the product of the coefficient a and the kernel value to the prediction. The final prediction is returned by the function.

get_prediction_params_iterative.m:

The function calculates the prediction parameters for a machine learning algorithm, using the preconditioned conjugate gradient (PCG) method. The function receives a kernel matrix K, a target vector y, and a regularization parameter lambda as input. It constructs a modified matrix A by adding the product of lambda and the identity matrix to K. Then, it uses the PCG method to solve the linear system Ax = b, where b is the target vector y. The function returns the coefficient vector a, which are the prediction parameters. If the PCG method does not converge within the maximum number of iterations, the function throws an error.

get_prediction_params.m:

The function calculates the prediction parameters for a machine learning algorithm, using the conjugate gradient method. The function receives a kernel matrix K, a target vector y, and a regularization parameter lambda as input. It constructs a modified matrix A by adding the product of lambda and the identity matrix to K. Then, it uses the conjugate gradient method to solve the linear system Ax = b, where b is the target vector y. The function returns the coefficient vector a, which are the prediction parameters. If the conjugate gradient method does not converge within the maximum number of iterations, the function throws an error.

split_database.m:

The function splits a dataset into a training set and a test set, based on a specified percentage. The function receives a data matrix X, a label vector y, and a percentage percentage that represents the proportion of data to be used for training. The function calculates the total number of data points and the number of data points to be used for training. Then, it splits the data matrix and the label vector into training and test sets, using the number of data points for training. The function returns the training and test sets: X_train, y_train, X_pred, y_pred.

Task 3 - stochastic_text_gen

disctinct_k_secv.m:

The function receives a cell array as input and returns a cell array with unique elements, preserving the original order of the elements. The function first sorts the input cell array, then uses the unique function to remove duplicate elements. The 'stable' option ensures that the original order of the elements is preserved. Note: The comments suggest that it should find all k-length sequences in the cell_array, but the current code does not do this.

distinct_words.m:

The function sorts and removes duplicates from an array of tokens. The unique function is used to find the unique elements from the sorted array. The result is returned by the function. Note: The comment suggests that it should find unique sequences of words, but the current code does not do this.

k_secv_idx.m:

The function creates a dictionary that associates each unique k-sequence with a unique index. The function receives a cell array of unique and sorted k-sequences (distinct_k_sec) as input. It generates a vector with the indices of each element in distinct_k_sec and constructs a containers.Map object that associates each k-sequence with a unique index. This object is returned by the function.

k_secv.m:

The function generates all sequences of length k from an array A. The function receives an array A and an integer k as input. It calculates the number of sequences that can be generated and initiates a loop that iterates through array A. In each iteration, it creates a sequence of length k and adds it to array B. The function returns array B containing all the k-length sequences generated from A.

prob_choose.m:

The function selects an element from the wset set based on the probabilities specified by the weights vector. The function first normalizes the weights vector to obtain probabilities, generates a random number between 0 and 1, then iterates through the probability vector. In each iteration, it checks if the random number falls within the probability range for the current element. If it does, it returns the corresponding element from wset. If not, it adds the probability of the current element to the cumulative probability and continues with the next element. If the random number does not fall into any range, the function returns the last element from wset.

stochastic_matrix.m:

The function generates a stochastic matrix that represents the number of occurrences of each (sequence, word) pair in a text corpus. The function receives a corpus of k-length sequences (k_secv_corpus), a corpus of words (corpus_words), a set of unique words (words_set), a set of unique k-length sequences (k_secv_set), and the sequence length k. The function initializes a matrix with zeros, then iterates through each sequence in the corpus. For each sequence, it finds the index of the sequence in the sequence set and the word that follows the sequence in the corpus. It finds the index of the word in the word set and increments the corresponding value in the matrix. The function returns the stochastic matrix.
