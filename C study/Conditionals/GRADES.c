#include <stdio.h>

int main(){

int Physics = 0;
int Mathematics = 0;
int Computer = 0;
int Chemistry = 0;
int Biology = 0;

printf("Input marks of five subject: ");
scanf("%d", &Physics);
scanf("%d", &Mathematics);
scanf("%d", &Computer);
scanf("%d", &Chemistry);
scanf("%d", &Biology);

int average = (Physics + Mathematics + Computer + Chemistry + Biology) / 5;

    printf("Percentage = %d\n", average);

if (average > 100 || average < 0){
    printf("Invalid");
}
else if (average >= 90){

    printf("Grade A\n");
}
else if (average >= 80){

    printf("Grade B\n");
}
else if (average >= 70){

    printf("Grade C\n");
}
else if (average >= 60){

    printf("Grade D\n");
}

else if (average >= 40){

    printf("Grade E\n");

}
else{

    printf("Grade F\n");
    }

    return 0;
}