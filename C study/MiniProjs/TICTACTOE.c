#include <stdio.h>

int found(int array[3][3], int turns){

    int row = 0;
    int col = 0;
    int diag = 0;
    int antidag = 0;
    
    if(turns % 2 == 0){
    for(int i = 0; i<3; i++){
        row = 0;
        for(int j = 0; j<3; j++){
            if(array[i][j] == 'X'){
                row++;
            }
        }
        if(row == 3){
            return 1;
        }
    }
    
    for(int i = 0; i<3; i++){
        col = 0;
        for(int j = 0; j<3; j++){
            if(array[j][i] == 'X'){
                col++;
            }
        }
        if(col == 3){
            return 1;
        }
    }
    
    
    for(int i = 0; i<3; i++){
        if(array[i][i] == 'X'){
            diag++;
        }
    }
    
    if(diag == 3){
        return 1;
    }
    diag = 0;
    
    for(int i = 0; i<3; i++){
        if(array[i][2-i] == 'X'){
            antidag++;
        }
    }
    
    
    if(antidag == 3){
        return 1;
    }
    
    antidag = 0;

    
    
    }else{
        
            for(int i = 0; i<3; i++){
        row = 0;
        for(int j = 0; j<3; j++){
            if(array[i][j] == 'O'){
                row++;
            }
        }
        if(row == 3){
            return 2;
        }
    }
    
    for(int i = 0; i<3; i++){
        col = 0;
        for(int j = 0; j<3; j++){
            if(array[j][i] == 'O'){
                col++;
            }
        }
        if(col == 3){
            return 2;
        }
    }
    
    
    for(int i = 0; i<3; i++){
        if(array[i][i] == 'O'){
            diag++;
        }
    }
    
    if(diag == 3){
        return 2;
    }
    diag = 0;
    
    for(int i = 0; i<3; i++){
        if(array[i][2-i] == 'O'){
            antidag++;
        }
    }
    
    if(antidag == 3){
        return 2;
    }
    antidag = 0;
        
        
    }
    
    return 0;
    
    
}

int main(void){

    
    printf("Let's play tictactoe! \n");
    
    
    int x, y;
    int turns = 0;
    int array[3][3];
    
    while(turns < 9){
        
        
     if(turns % 2 == 0){
         printf("Player 1 move:\n");
     }else{
         printf("Player 2 move:\n");
     }
     
     
     printf("Enter index: ");
     scanf("%d %d", &x, &y);
     
     if(x >= 3 || x < 0 || y >= 3 || y<0){
         printf("\nInvalid index! try again\n");
         continue;
     }
    
    
    if(array[x][y] == 'X' || array[x][y] == 'O'){
        printf("\nSpace is already occupied\n");
        continue;
    }
    
    if(turns % 2 == 0){
        array[x][y] = 'X';
    }else{
        array[x][y] = 'O';
    }
    
    
    for(int i = 0; i<3; i++){
        for(int j = 0; j<3; j++){
            if(array[i][j] != 'X' && array[i][j] != 'O'){
                printf(". ");
            }else{
                printf("%c ", array[i][j]);
            }
        }
        printf("\n");
    }
    
    int result = found(array, turns);
        
        if(result == 1){
            printf("Player 1 wins!");
            return 0;
        }else if(result == 2){
            printf("Player 2 wins!");
            return 0;
        }
        
    
    turns++;
        
        
        
        
    }
    
    printf("Nobody won");






}