CXX      := g++
CXXFLAGS := -std=c++17 -O2 -shared -fPIC -Wall -Wextra -Isrc

SRCS     := src/nvim_screenshot.cpp
LIBS     := -lX11 -lpng

OUT_DIR  := .
OUT      := $(OUT_DIR)/nvim_screenshot.so

.PHONY: all install clean check-deps

all: install

check-deps:
	@command -v g++ >/dev/null || (echo "ERRO: g++ não encontrado" && exit 1)
	@command -v pkg-config >/dev/null || (echo "ERRO: pkg-config não encontrado" && exit 1)
	@pkg-config --exists x11 libpng || (echo "ERRO: libx11 ou libpng não encontrados" && exit 1)

install: check-deps
	@mkdir -p $(OUT_DIR)
	$(CXX) $(CXXFLAGS) -o $(OUT) $(SRCS) $(LIBS)
	@echo "✓ Instalado em $(OUT)"

clean:
	@rm -f $(OUT)
	@echo "✓ $(OUT) removido"
