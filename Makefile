CC       ?= cc
CFLAGS   ?= -std=c11 -Wall -Wextra -Werror -O2
BUILD    := build

.PHONY: all test clean

all: $(BUILD)/mission-control

$(BUILD)/mission-control: src/main.c src/telemetry.c src/telemetry.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ src/main.c src/telemetry.c

$(BUILD)/test_telemetry: tests/test_telemetry.c src/telemetry.c src/telemetry.h | $(BUILD)
	$(CC) $(CFLAGS) -o $@ tests/test_telemetry.c src/telemetry.c

$(BUILD):
	mkdir -p $@

test: $(BUILD)/test_telemetry $(BUILD)/mission-control
	./$(BUILD)/test_telemetry
	./$(BUILD)/mission-control --version > $(BUILD)/version.txt
	sed 's/\r$$//' $(BUILD)/version.txt > $(BUILD)/version.lf
	echo "mission-control 1.0" | cmp - $(BUILD)/version.lf
	./$(BUILD)/mission-control --vers 2>/dev/null; test $$? -eq 2

clean:
	rm -rf $(BUILD)
