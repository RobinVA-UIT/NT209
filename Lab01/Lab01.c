#include <stdio.h>
// 1.1
int negative(int x) {
    x = ~x;
    return ++x;
}

// 1.2
int cal50x(int x) { return (x << 5) + (x << 4) + (x << 1); }

// 1.3
int flipByte(int x, int n) {
    n = n << 3;
    int mask = 0xFF;
    mask = mask << n;

    return x ^ mask;
}

// 1.4
int round2n(int x, int n) {
    int mask = 0xFFFFFFFF;
    mask = mask << n;
    return (x & mask);
}

// 1.5
unsigned int divpw2(unsigned int x, int n) {
    return (((n >> 31) & (x << negative(n))) | (~(n >> 31) & (x >> n)));
}

// 2.1
int isNonNegative(int x) { return (((x & 0x80000000) >> 31) ^ 1); }

// 2.2
int isDiffSign(int x, int y) {
    return (((x & 0x80000000) >> 31) ^ ((y & 0x80000000) >> 31));
}

// 2.3
int isMulpw2(int x, int n) {
    return !((x << (32 + negative(n))) >> (32 + negative(n)));
}

// 2.4
int isGE2n(int x, int n) { return (!(x >> 31) & !(!(x >> n))); }

int main() {
    int score = 0;
    // 1.1
    printf("1.1 negative");
    if (negative(0) == 0 && negative(9) == -9 && negative(-5) == 5) {
        printf("\t\tPass.");
        score += 1;
    } else
        printf("\t\tFailed.");

    // 1.2
    printf("\n1.2 cal50x");
    if (cal50x(0) == 0 && cal50x(10) == 500 && cal50x(-5) == -250) {
        printf("\t\t\tPass.");
        score += 1;
    } else
        printf("\t\t\tFailed.");

    // 1.3
    printf("\n1.3 flipByte");
    if (flipByte(10, 0) == 245 && flipByte(0, 1) == 65280 &&
        flipByte(0x5501, 1) == 0xaa01) {
        printf("\t\tPass.");
        score += 2;
    } else
        printf("\t\tFailed.");

    printf("\n1.4 round2n");
    if (round2n(10, 3) == 8 && round2n(16, 2) == 16 && round2n(123, 6) == 64) {
        printf("\t\t\tPass.");
        score += 2;
    } else
        printf("\t\t\tFailed.");

    // 1.5
    printf("\n1.5 divpw2");
    if (divpw2(0xfffffff, -4) == 0xfffffff0 && divpw2(15, -2) == 60 &&
        divpw2(2, -4) == 32) {
        if (divpw2(10, 1) == 5 && divpw2(50, 2) == 12) {
            printf("\t\t\tAdvanced Pass.");
            score += 4;
        } else {
            printf("\t\t\tPass.");
            score += 3;
        }
    } else
        printf("\t\t\tFailed.");

    // 2.1
    printf("\n2.1 isNonNegative");
    if (isNonNegative(10) == 1 && isNonNegative(-5) == 0 &&
        isNonNegative(0) == 1) {
        printf("\tPass.");
        score += 2;
    } else
        printf("\tFailed.");

    // 2.2
    printf("\n2.2 isDiffSign");
    if (isDiffSign(4, 4) == 0 && isDiffSign(-2, 2) == 1 &&
        isDiffSign(5, -6) == 1 && isDiffSign(1, 0) == 0) {
        printf("\t\tPass.");
        score += 2;
    } else
        printf("\t\tFailed.");

    // 2.3
    printf("\n2.3 isMulpw2");
    if (isMulpw2(16, 4) == 1 && isMulpw2(10, 2) == 0 && isMulpw2(48, 3) == 1) {
        printf("\t\tPass.");
        score += 3;
    } else
        printf("\t\tFailed.");

    // 2.4
    printf("\n2.4 isGE2n");
    if (isGE2n(15, 1) == 1 && isGE2n(8, 3) == 1 && isGE2n(12, 4) == 0) {
        printf("\t\t\tPass.");
        score += 3;
    } else
        printf("\t\t\tFailed.");

    printf("\n------\nYour score: %.1f", (float)score / 2);
    return 0;
}
