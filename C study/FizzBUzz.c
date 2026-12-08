#include <stdio.h>
#include <stdlib.h>

int main() {

int n;
printf("Enter num: ");
scanf("%d", &n);

for (int i = 1; i <= n; i++)
{
if (i % 4 == 0 && i % 6 ==0)
    {
        printf("%d FizzBuzz\n", i);
}else if (i % 4 == 0)
{
    printf("%d Fizz\n", i);
}else if (i % 6 == 0 )
{
        printf("%d Buzz\n", i);   
}else{
    printf("%d\n", i);
    }

}

    return 0;
}
