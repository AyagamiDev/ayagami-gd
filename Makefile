ifeq (,$(target))
	target=$(shell rustc -vV | sed -n 's|host: ||p')
endif

ifneq (,$(findstring aarch64,$(target)))
	ARCH=aarch64
else
	ARCH=x86_64
endif

BUILD_NAME=libayagami_gd
ifneq (,$(findstring darwin,$(target)))
	EXT=dylib
else ifneq (,$(findstring windows,$(target)))
	EXT=dll
	BUILD_NAME=ayagami_gd
else
	EXT=so
endif


debug:
	cargo build --target $(target)
	cp target/${target}/debug/$(BUILD_NAME).$(EXT) addons/ayagami/lib/libayagami_gd.debug.$(ARCH).$(EXT)

release:
	cargo build --release --target $(target)
	cp target/${target}/release/$(BUILD_NAME).$(EXT) addons/ayagami/lib/libayagami_gd.release.$(ARCH).$(EXT)

package: debug | release
