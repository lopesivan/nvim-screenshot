CXX      := g++
CXXFLAGS := -std=c++17 -O2 -shared -fPIC
LIBS     := -lX11 -lpng
SRC      := src/nvim_screenshot.cpp
#OUT_DIR  := $(HOME)/.local/lib
OUT_DIR  := .
OUT      := $(OUT_DIR)/nvim_screenshot.so

.PHONY: all install clean check-deps

all: install

check-deps:
	@command -v g++      >/dev/null || (echo "ERRO: g++ não encontrado"      && exit 1)
	@pkg-config --exists x11 libpng || (echo "ERRO: libx11 ou libpng não encontrados" && exit 1)

install: check-deps
	@mkdir -p $(OUT_DIR)
	$(CXX) $(CXXFLAGS) -o $(OUT) $(SRC) $(LIBS)
	@echo "✓ Instalado em $(OUT)"

clean:
	@rm -f $(OUT)
	@echo "✓ $(OUT) removido"
