#include "esp_log.h"

static const char *TAG = "multitool";

extern "C" void app_main(void)
{
    ESP_LOGI(TAG, "ESP32 Multitool ePaper startet");
    ESP_LOGI(TAG, "Board: Waveshare ESP32-S3-Touch-ePaper-1.54");
}
