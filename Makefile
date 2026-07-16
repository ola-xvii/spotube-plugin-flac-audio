.PHONY: compile test archive clean

compile:
	hetu compile src/plugin.ht build/plugin.out

test:
	hetu run test/matching_test.ht main

archive:
	mkdir -p build/archive; \
	cp plugin.json build/plugin.out assets/logo.png build/archive/; \
	cd build/archive; \
	zip -r plugin.zip ./; \
	cd ../..; \
	mv build/archive/plugin.zip build/plugin.smplug

clean:
	rm -rf build/
