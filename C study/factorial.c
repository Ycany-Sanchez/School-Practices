#include <stdio.h>
#include <stdlib.h>

int factorial(int n) {
    if (n == 0) {
        return 1;
    } else {
        return n * factorial(n-1);
    }
}

int main(void) {
int n;
    printf("Input a number: ");
    scanf("%d", &n);
    printf("%d", factorial(n));

    return 0;
    
}