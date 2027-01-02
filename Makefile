# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
# SPDX-License-Identifier: CC0-1.0

DENO ?= deno
PYTHON ?= python3
KLEAN_PACKAGE := src/k/.build/klean-output/k7pl2lean

.PHONY: help extract-code k-check k-boundary-check k-layers-check export-lean proof formal-chain test spec check clean

help:
	@printf '%s\n' 'Targets: extract-code, k-check, k-boundary-check, k-layers-check, export-lean, proof, formal-chain, test, spec, check, clean'

extract-code:
	lake exe spec --extract-code-only

k-check:
	$(MAKE) -C src/k check

k-boundary-check:
	$(MAKE) -C src/k boundary-check

k-layers-check:
	$(MAKE) -C src/k layers-check

export-lean:
	$(MAKE) -C src/k export-lean
	$(DENO) test --allow-read --allow-write tools/ci-controller/tests/klean_prelude_test.ts
	$(DENO) run --allow-read --allow-write tools/ci-controller/src/klean_prelude.ts "$(KLEAN_PACKAGE)/K7PL2Lean/Prelude.lean"
	rm -rf proofs/K7PL2Lean proofs/K7PL2Lean.lean
	cp -a "$(KLEAN_PACKAGE)/K7PL2Lean" proofs/K7PL2Lean
	cp "$(KLEAN_PACKAGE)/K7PL2Lean.lean" proofs/K7PL2Lean.lean
	test "$$(cat proofs/lean-toolchain)" = "$$(cat lean-toolchain)"

proof: export-lean
	$(MAKE) -C proofs proof

formal-chain: proof
	$(MAKE) -C spec/formal-chain build

test:
	lake test
	$(PYTHON) -m pytest tests/python

spec:
	lake exe spec --output _out/spec --with-tex

check: k-check k-boundary-check k-layers-check formal-chain test

clean:
	$(MAKE) -C src/k clean
	$(MAKE) -C proofs clean
	$(MAKE) -C spec/formal-chain clean
	rm -rf .lake _out out
