#include <stdio.h>
#include <stdlib.h>

int fib(int n, int memo[]) {
    if (n <= 1) {
        memo[n] = n;  // Base cases: fib(0) = 0, fib(1) = 1
    } else {
        memo[n] = fib(n-1, memo) + fib(n-2, memo);  // Store the result in memo before returning
    }
    return memo[n];
}

int main(void) {

    int n = 31;
    int memo[61];  
    for (int i = 0; i <= n; i++) {
        memo[i] = -1;
    }

    printf("Fib(%d) = %d\n", n, fib(n, memo));  // Calculate and print the Fibonacci number
    
}
