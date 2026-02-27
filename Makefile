CC = clang
FRAMEWORKS = -framework Foundation -framework CoreServices
CFLAGS = -fobjc-arc -O2
SRC = AddToSidebar.m
OUT = AddToSidebar

all: $(OUT)

$(OUT): $(SRC)
	$(CC) $(CFLAGS) $(FRAMEWORKS) -o $(OUT) $(SRC)

universal: $(SRC)
	$(CC) $(CFLAGS) $(FRAMEWORKS) -arch arm64 -arch x86_64 -o $(OUT) $(SRC)

clean:
	rm -f $(OUT)

install: $(OUT)
	sudo cp $(OUT) /usr/local/bin/$(OUT)
	sudo chmod 755 /usr/local/bin/$(OUT)

uninstall:
	sudo rm -f /usr/local/bin/$(OUT)

.PHONY: all universal clean install uninstall
