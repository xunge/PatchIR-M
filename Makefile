.PHONY: configure build test clean
configure:
	cmake -S . -B build -G Ninja -DLLVM_DIR="$$(llvm-config-18 --cmakedir)" -DCMAKE_BUILD_TYPE=Release
build:
	cmake --build build -j
test:
	ctest --test-dir build --output-on-failure
clean:
	rm -rf build
