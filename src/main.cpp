extern "C" int main() {
    volatile int counter = 0;
    while(1) {
        counter++; // Keep the CPU spinning so you can watch it
    }
    return 0;
}
