#include <iostream>
#include <string>
using namespace std;

int main() {
    string usernameBuffer = "209247594";
    usernameBuffer.resize(16, '\0');
    usernameBuffer.replace(10, 5, "in1eo");

    string key(9, '\0');
    string password(9, '\0');

    // Tao key tu username goc va 5 ky tu co dinh
    for (int i = 0; i < 9; ++i) {
        if (i < 2) key[i] = usernameBuffer[i + 2];
        else if (i < 4) key[i] = usernameBuffer[i + 5];
        else key[i] = usernameBuffer[i + 6];
    }

    // Bubble Sort tren 9 ky tu username
    for (int i = 0; i < 8; ++i) {
        for (int j = 0; j < 8 - i; ++j) {
            if (usernameBuffer[j + 1] < usernameBuffer[j]) {
                usernameBuffer[15] = usernameBuffer[j];
                usernameBuffer[j] = usernameBuffer[j + 1];
                usernameBuffer[j + 1] = usernameBuffer[15];
            }
        }
    }

    // Lay trung binh ma ASCII, chia nguyen
    for (int i = 0; i < 9; ++i) {
        password[i] = static_cast<char>(
            (int(key[i]) + int(usernameBuffer[i])) / 2
        );
    }

    cout << password << '\n';
    return 0;
}
