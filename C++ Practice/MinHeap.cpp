#include <iostream>
#include <cstdlib>
#include <math.h>
#include <algorithm>
using namespace std;

class MinHeap {
    int* array;
    int size;
    int capacity = 5;

    public:
    MinHeap() {
    	array = (int*) calloc(capacity, sizeof(int));
        size = 0;
    }

    void add(int num) {
         if(size >= capacity){
            capacity = capacity * 1.5;
            array = (int*)(realloc(array, sizeof(int) * capacity));
        }

        array[size++] = num;
        int i = size-1;

        while(i != 0 && array[parent(i)] > array[i]){
            swap(array[parent(i)], array[i]);
            i = parent(i);
        }
    }


    int parent(int i){
        return (i-1)/2;
    }

    int leftChild(int i){
        return 2*i + 1;
    }

    int rightChild(int i){
        return 2*i + 2;
    }

    int remove() {
        if(size == 0){
            cout << "List is empty!" << endl;
            return -1;
        }

        int removed = array[0];
        
        array[0] = array[size-1];
        array[size-1] = 0;
        size--;
        bubbleDown(0);
        
        if(size <= capacity / 3){
            capacity = capacity / 2;
            array = (int*)(realloc(array, sizeof(int) * capacity));
        }

        return removed;   
    }



    void bubbleDown(int i){

        int left = leftChild(i);
        int right = rightChild(i);
        int smallest = i;

        if(left < size && array[left] < array[smallest]){
            smallest = left;

        }

        if(right < size && array[right] < array[smallest]){
            smallest = right;
        }

        if(smallest != i){
            swap(array[smallest], array[i]);
            bubbleDown(smallest);
        }

    }

    void print() {
        cout << "Size: " << size << " / " << capacity << endl;
        int i;
        for (i = 0; i < size; i++) {
            cout << array[i] << " ";
        }
        for (; i < capacity; i++) {
            cout << "? ";
        }
        cout << endl;
    }
};



int main(void){
        MinHeap* list = new MinHeap();
        char choice;

        do{

            cout << "Enter choice: ";
            cin >> choice;

            switch(choice){
            case 'p':
                list->print();
                break;
            case 'a':
                int num;
                cin >> num;
                list->add(num);
                break;
            case 'r':
                cout << "Removed: " << list->remove() << endl;
                break;
            case 'q':
                return 0;
        }
        
        }while(choice != 'q');

}