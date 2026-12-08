#include <stdio.h>
#include <stdlib.h>

int main() {

int n; // the number that gets inputted
printf("Enter num: ");
scanf("%d", &n);

for (int i = 1; i <= n; i++){ //as long as i is less than to n then add 1 to i
for (int j = 1; j <=i; j++){ //as long as j is less than to i then add 1 to j
for (j=1; j<=n; j++){ // as long as j is less than n then add 1 to j
        printf("%d\t", i*j);
    }
}
printf("\n");
}
    return 0;
}
