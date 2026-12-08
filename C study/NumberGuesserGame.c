#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(void){
    
    int num;
    
    srand(time(NULL));
    int i = 0;
    
    printf("Welcome to guess the number! You have 6 tries!\n");
    printf("Enter a number between 0 and 100: ");
    
    int number = rand() %(100+1-0)+0;
    
    
    do{
        
        scanf("%d", &num);
        
        if(num > number){
        printf("Too high\nTry again: ");
        i++;
        continue;
    }
        else if(num < number){
            printf("Too low\nTry again: ");
            i++;
            continue;
        }
        else{
            printf("Correct!");
            break;
        }
}
    while(num != number && i < 6);
    
    if(num != number){
        printf("\nBetter luck next time the number was %d", number);
    }

}


