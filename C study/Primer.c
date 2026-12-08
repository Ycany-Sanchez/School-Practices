#include <stdio.h>
#include <stdlib.h>

int main() {

    int n;
    printf("Enter num: ");
    scanf("%d", &n);

    int isPrime = 1;

    for (int i = 2; i <= n / 2; i++) { //as long as i is less than or eqial to n continue adding i with 1 until i<=n
        if (n % i == 0) { // if n is divisible by 1 that the result is 0 then
            isPrime = 0; // the isPrime value will become 0 meaning it is not prime anymore
            break;
        }
    }

    if(n>=1&&isPrime){ // if n is greater than or equal to 1 and isPrime value = 1 then it is prime
        printf("Prime \n");
    }
    else {
        printf("Not Prime\n"); // if isPrime = 0 then printf not prime
    }
    

    return 0;
}
