#include <stdio.h>

#define BUFFER_SIZE 1024 // Minimum buffer size


int main() {

    int num;
    int guests;
    char name[BUFFER_SIZE];
    char type[BUFFER_SIZE];

	FILE* file = fopen("reservations.txt", "a");
	if (file == NULL) {
		printf("Failed to open the file.\n");
		return 1;
	}


	printf("Enter the number of reservations: ");
    scanf("%d", &num);


    for(int i = 1; i<= num; i++){

        printf("Enter reservation %d details:\n", i);
        
        printf("Name: ");
        scanf(" %[^\n]", name);
       
       printf("Number of guests: ");
       scanf("%d", &guests);

        printf("Room type (Standard, Premium, Deluxe): ");
        scanf(" %[^\n]", type);


        fprintf(file, "Name: %s\n", name);
        fprintf(file,"Number of guests: %d\n", guests);
        fprintf(file, "Room type: %s\n\n", type);
    }

	
	fclose(file); 
	return 0;
}