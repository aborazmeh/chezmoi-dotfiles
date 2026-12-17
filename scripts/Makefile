MODULES= date kbd_layouts_i3ipc exchange music

.PHONY: all clean install test uninstall

all:
	@rustup default stable
	$(foreach module,$(MODULES),cargo build --release --package=$(module);)

install:
	@mkdir -p bar
	$(foreach module,$(MODULES),mv target/release/$(module) bar;)

uninstall:
	@rm -rf bar

test:
	cargo test --workspace

clean:
	@rm -rf target
