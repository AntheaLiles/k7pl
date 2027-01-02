#!/usr/bin/env bash
# SPDX-FileCopyrightText: 2026 Cyprien PIERRE
#
# SPDX-License-Identifier: CECILL-2.1

# Compiles main.tex of the current directory with LuaLaTeX, then copies the PDF to
# $GITHUB_WORKSPACE/out/k7pl-spec.pdf. SOURCE_DATE_EPOCH controls the TeX build date; the TeX Live
# packages are installed from the runner's Ubuntu package repositories.
#
# Called by: .github/workflows/verify.yaml, job `spec-pdf`, step "Compile the PDF", with
# working-directory `_out/spec/tex`.
# Environment: SOURCE_DATE_EPOCH (a number, from the `spec` job's output), GITHUB_WORKSPACE (set by the runner).
#
#   bash "$GITHUB_WORKSPACE/scripts/ci/verify_compile_pdf.sh"
set -euo pipefail

case "$SOURCE_DATE_EPOCH" in
  ''|*[!0-9]*)
    echo "::error::SOURCE_DATE_EPOCH is not a number: '$SOURCE_DATE_EPOCH'"
    exit 1
    ;;
esac
# latexmk handles the multiple passes required by cross-references, indexes and bibliography.
# LuaLaTeX is required because Verso 4.36 emits a LuaTeX font-fallback directive (\directlua).
latexmk -lualatex -pdflatex='lualatex -no-shell-escape %O %S' -interaction=nonstopmode -halt-on-error -file-line-error -synctex=0 main.tex
mkdir -p "$GITHUB_WORKSPACE/out"
cp main.pdf "$GITHUB_WORKSPACE/out/k7pl-spec.pdf"
