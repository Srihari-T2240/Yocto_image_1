#
# PWMADVANCE External Kernel Module
#

obj-m += pwmadvance.o

all:
	$(MAKE) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) \
	-C $(KERNEL_DIR) M=$(shell pwd) modules

clean:
	$(MAKE) ARCH=$(ARCH) CROSS_COMPILE=$(CROSS_COMPILE) \
	-C $(KERNEL_DIR) M=$(shell pwd) clean
