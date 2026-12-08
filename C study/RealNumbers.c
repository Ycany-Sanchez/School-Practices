#include <stdio.h>

int main(){

    int n = 0;
    int i = 1;
    printf("Enter number: ");
    scanf("%d", &n);


    while(n >= i){

        printf("%d\n", i);
        i++;
    }

    return 0;
}