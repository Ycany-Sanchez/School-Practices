#include <stdio.h>

int main(){

int num = 0;

printf("Enter number: ");
scanf("%d", &num);

if(num < 0){

    printf("Number is negative");
}
else if (num == 0){
    printf("number is neither");
}
else{
    printf("Number is positive");
}


    return 0;
}