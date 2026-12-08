#include <stdio.h>

int main () {

    int fahr;
    printf("Enter a number: ");
    scanf("%d", &fahr); //input a number and assign the value to fahr
    printf("Fahreinheit, Celcius\n"); // creates a table at top to distinguish fahreinheit and celcius
    printf("%d,          %6.2f", fahr, 5.0/9.0 * (fahr-32)); //will now use the scanf value to fahr which will then be used to convert into celcius using the formula

}