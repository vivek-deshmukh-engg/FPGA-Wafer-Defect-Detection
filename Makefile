.PHONY: test python-test rtl-test clean

test: python-test rtl-test

python-test:
	python -m unittest discover -s tests -v

rtl-test:
	mkdir -p build
	iverilog -g2012 -s tb_wafer_defect_core -o build/wafer_tb rtl/pixel_threshold_detector.sv rtl/wafer_defect_core.sv simulation/tb_wafer_defect_core.sv
	vvp build/wafer_tb

clean:
	rm -rf build
