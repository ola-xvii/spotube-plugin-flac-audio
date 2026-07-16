.PHONY: compile test archive clean

compile:
	hetu compile src/plugin.ht build/plugin.out

test:
	hetu run test/matching_test.ht main

archive:
	mkdir -p build/archive; \
	cp plugin.json build/plugin.out assets/logo.png build/archive/; \
	cd build/archive; \
	python3 -m zipfile -c ../plugin.smplug plugin.json plugin.out logo.png

clean:
	rm -rf build/
