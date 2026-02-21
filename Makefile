.PHONY: help list checksums

help:
	@echo "r2inspect-test-binaries"
	@echo "  make list      # list tracked fixture binaries"
	@echo "  make checksums # print sha256 checksums"

list:
	@find pe elf mach0 edge -type f | sort

checksums:
	@find pe elf mach0 edge -type f -print0 | xargs -0 shasum -a 256
