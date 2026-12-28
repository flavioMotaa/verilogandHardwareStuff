IVERILOG  ?= iverilog
VVP       ?= vvp
VERILATOR ?= verilator

MODULES := full_adder mux_bytes decoder2to4 ripple_adder

full_adder_SRCS   := src/full_adder.v
mux_bytes_SRCS    := src/mux_bytes.v
decoder2to4_SRCS  := src/decoder2to4.v
ripple_adder_SRCS := src/ripple_adder.v src/full_adder.v

.PHONY: test lint clean $(MODULES) $(addprefix lint-,$(MODULES))

test: $(MODULES)
	@echo "--- fim: PASS em todos = evidencia da manha ---"

$(MODULES):
	@mkdir -p build
	$(IVERILOG) -g2012 -Wall -o build/$@.vvp $($@_SRCS) tb/tb_$@.v
	$(VVP) build/$@.vvp

lint: $(addprefix lint-,$(MODULES))
lint-%:
	@echo "== $*"
	@$(VERILATOR) --lint-only -Wall --top-module $* $($*_SRCS)

clean:
	rm -rf build