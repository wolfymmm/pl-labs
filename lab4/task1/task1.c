#include <stdio.h>
#include <stdlib.h>

int main() {
    int n = 5;
    int *arr = (int *)malloc(n * sizeof(int));
    if (!arr) return 1;

    int sum = 0;
    for (int i = 0; i < n; i++) {
        arr[i] = i * i;
        sum += arr[i];
    }
    printf("Sum: %d\n", sum);
    // Навмисно пропущено free(arr);
    return 0;
}