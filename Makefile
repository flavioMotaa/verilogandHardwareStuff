IVERILOG  ?= iverilog
VVP       ?= vvp
VERILATOR ?= verilator

MODULES := full_adder mux_bytes decoder2to4 ripple_adder alu

full_adder_SRCS   := semana1/src/full_adder.v
mux_bytes_SRCS    := semana1/src/mux_bytes.v
decoder2to4_SRCS  := semana1/src/decoder2to4.v
ripple_adder_SRCS := semana1/src/ripple_adder.v semana1/src/full_adder.v
alu_SRCS          := semana2/src/alu.v semana1/src/ripple_adder.v semana1/src/full_adder.v

full_adder_TB   := semana1/tb/tb_full_adder.v
mux_bytes_TB    := semana1/tb/tb_mux_bytes.v
decoder2to4_TB  := semana1/tb/tb_decoder2to4.v
ripple_adder_TB := semana1/tb/tb_ripple_adder.v
alu_TB          := semana2/tb/tb_alu.v

.PHONY: test lint clean $(MODULES) $(addprefix lint-,$(MODULES))

test: $(MODULES)
	@echo "--- fim: PASS em todos = evidencia da manha ---"

$(MODULES):
	@mkdir -p build
	$(IVERILOG) -g2012 -Wall -o build/$@.vvp $($@_SRCS) $($@_TB)
	$(VVP) build/$@.vvp

lint: $(addprefix lint-,$(MODULES))
lint-%:
	@echo "== $*"
	@$(VERILATOR) --lint-only -Wall --top-module $* $($*_SRCS)

clean:
	rm -rf build