all: sim

sim:
	iverilog -o test.vvp alu330.v alu330_tv.v
	vvp test.vvp

wave:
	gtkwave alu.vcd

clean:
	rm -f *.vvp *.vcd
