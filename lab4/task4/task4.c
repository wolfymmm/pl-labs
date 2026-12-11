#include <stdio.h>

#define MAX(a, b) ((a) > (b) ? (a) : (b))

int main() {
    int i = 5, j = 3;
    int m = MAX(i++, j++); // Розгортається у ((i++) > (j++) ? (i++) : (j++))
    printf("MAX: %d, i: %d, j: %d\n", m, i, j);
    return 0;
}