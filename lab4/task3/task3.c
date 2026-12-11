#include <stdio.h>
#include <stddef.h>

size_t count_char(const char *str, size_t len, char target) {
    size_t count = 0;
    for (size_t i = 0; i < len; i++) {
        if (str[i] == target) count++;
    }
    return count;
}

int main() {
    const char *text = "hello world";
    // Підрядок "lo wo" (зміщення 3, довжина 5)
    printf("Count: %zu\n", count_char(text + 3, 5, 'o'));
    // Вихід за межі: count_char(text, 50, 'o') — читання чужої пам'яті (UB)
    return 0;
}