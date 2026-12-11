#include <stdio.h>
#include <limits.h>

int safe_div(int a, int b, int *err) {
    if (b == 0) {
        if (err) *err = -1; // Division by zero
        return 0;
    }
    if (a == INT_MIN && b == -1) {
        if (err) *err = -2; // Overflow (UB у C)
        return 0;
    }
    if (err) *err = 0;
    return a / b;
}

int main() {
    int err = 0;
    // Програміст забуває перевірити err:
    int res = safe_div(10, 0, &err);
    printf("Result (ignored error): %d\n", res);
    return 0;
}