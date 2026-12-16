#include <zephyr/kernel.h>
#include <zephyr/sys/printk.h>

// Application entry point
int main(void)
{
	int count = 0;

	while (1) {
		printk("Hello World! %s (count=%d)\n", CONFIG_BOARD_TARGET, count++);
		k_sleep(K_SECONDS(1));
	}

	return 0;
}
