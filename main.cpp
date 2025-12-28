#include "pico/stdlib.h"

#define LED_PIN 0
#define BUTTON_PIN 1

int main() {
    stdio_init_all();

    // Initialize LED pin
    gpio_init(LED_PIN);
    gpio_set_dir(LED_PIN, GPIO_OUT);

    // Initialize Button pin
    gpio_init(BUTTON_PIN);
    gpio_set_dir(BUTTON_PIN, GPIO_IN);
    gpio_pull_up(BUTTON_PIN);

    while (true) {
        // Read button state (low when pressed due to pull-up)
        if (!gpio_get(BUTTON_PIN)) {
            gpio_put(LED_PIN, 1);
        } else {
            gpio_put(LED_PIN, 0);
        }
        sleep_ms(10); // Short delay to debounce/prevent CPU hogging
    }
}
