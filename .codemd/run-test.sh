#!/usr/bin/env bash
root="$(pwd)"
target="${1:-all}"
status=0
mkdir -p "$root/codemd-reports" "$root/.codemd/test-results"
if [ "$target" = "finalize" ]; then
  if [ ! -f "$root/.codemd/test-results/0.exit" ]; then echo "CODEMD_TIMEOUT 0"; echo "CODEMD_RESULT 0 124"; else code="$(cat "$root/.codemd/test-results/0.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/1.exit" ]; then echo "CODEMD_TIMEOUT 1"; echo "CODEMD_RESULT 1 124"; else code="$(cat "$root/.codemd/test-results/1.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/2.exit" ]; then echo "CODEMD_TIMEOUT 2"; echo "CODEMD_RESULT 2 124"; else code="$(cat "$root/.codemd/test-results/2.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/3.exit" ]; then echo "CODEMD_TIMEOUT 3"; echo "CODEMD_RESULT 3 124"; else code="$(cat "$root/.codemd/test-results/3.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/4.exit" ]; then echo "CODEMD_TIMEOUT 4"; echo "CODEMD_RESULT 4 124"; else code="$(cat "$root/.codemd/test-results/4.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/5.exit" ]; then echo "CODEMD_TIMEOUT 5"; echo "CODEMD_RESULT 5 124"; else code="$(cat "$root/.codemd/test-results/5.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/6.exit" ]; then echo "CODEMD_TIMEOUT 6"; echo "CODEMD_RESULT 6 124"; else code="$(cat "$root/.codemd/test-results/6.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/7.exit" ]; then echo "CODEMD_TIMEOUT 7"; echo "CODEMD_RESULT 7 124"; else code="$(cat "$root/.codemd/test-results/7.exit")"; fi
  if [ ! -f "$root/.codemd/test-results/8.exit" ]; then echo "CODEMD_TIMEOUT 8"; echo "CODEMD_RESULT 8 124"; else code="$(cat "$root/.codemd/test-results/8.exit")"; fi
  exit "$status"
fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then { echo '### CodeMD: changed-line coverage'; echo; echo 'Lines this change touched that the tests ran. The raw reports are in the **codemd-coverage-reports** zip under Artifacts, kept 90 days.'; echo; echo '| File | Changed lines run | Not run |'; echo '|---|---|---|'; } >> "${GITHUB_STEP_SUMMARY:-/dev/null}"; fi
if [ "$target" = "all" ] || [ "$target" = "0" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_backend_asciidoc.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/0.exit"
echo "CODEMD_RESULT 0 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"0-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/0-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/backend/asciidoc_backend.py 53 742 0 53,54,55,56,57,58,59,60,61,62,63,64,65,66,67,68,69,599,600,601,602,603,604,605,606,607,608,609,610,611,612,613,614,615,616,617,696,698,725,726,727,728,729,730,731,732,733,734,736,737,738,739,740,742 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/backend/asciidoc_backend.py 696 742 0.f0 696,698,725,726,727,728,729,730,731,732,733,734,736,737,738,739,740,742 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_backend_asciidoc.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 0 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "1" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_api_image_request.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/1.exit"
echo "CODEMD_RESULT 1 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"1-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/1-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/api_image_request.py 7 554 1 7,22,25,96,97,98,99,100,101,102,103,104,216,217,218,219,220,221,222,223,224,225,233,235,236,237,341,342,414,415,416,417,439,440,441,442,443,445,449,451,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,503,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/api_image_request.py 216 237 1.f0 216,217,218,219,220,221,222,223,224,225,233,235,236,237 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/api_image_request.py 341 554 1.f1 341,342,414,415,416,417,439,440,441,442,443,445,449,451,471,472,473,474,475,476,477,478,479,480,481,482,483,484,485,486,487,488,489,490,491,492,493,503,522,523,524,525,526,527,528,529,530,531,532,533,534,535,536,537,538,539,540,541,542,543,544,545,546,547,548,549,550,551,552,553,554 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_api_image_request.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 1 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "2" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_layout_postprocessor.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/2.exit"
echo "CODEMD_RESULT 2 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"2-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/2-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/layout_postprocessor.py 273 291 2 273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291 ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/layout_postprocessor.py 273 291 2.f0 273,274,275,276,277,278,279,280,281,282,283,284,285,286,287,288,289,290,291 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_layout_postprocessor.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 2 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "3" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_stop_reason.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/3.exit"
echo "CODEMD_RESULT 3 $code"
( cd . && eval 'uv run --with pytest --with coverage python -m coverage json -q -o .codemd-coverage.json' ) >/dev/null 2>&1
( cd . && [ -f .codemd-coverage.json ] && cp .codemd-coverage.json "$root/codemd-reports/"3-coverage.py-codemd-coverage.json ) || true
( cd . && eval 'uv run --with pytest --with coverage python -m coverage xml -q -o .codemd-cobertura.xml' >/dev/null 2>&1 && [ -s .codemd-cobertura.xml ] && cp .codemd-cobertura.xml "$root/codemd-reports/3-cobertura.xml" ) || true
( cd . && python3 "$root/.codemd/coverage_summary.py" coverage.py .codemd-coverage.json docling/utils/stop_reason.py 21 24 3 21,24 ) || true
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m coverage run -m pytest -q tests/test_stop_reason.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 3 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "4" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_api_image_request.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/4.exit"
echo "CODEMD_RESULT 4 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_api_image_request.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 4 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "5" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_api_openai_compatible_fake.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/5.exit"
echo "CODEMD_RESULT 5 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_api_openai_compatible_fake.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 5 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "6" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_backend_asciidoc.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/6.exit"
echo "CODEMD_RESULT 6 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_backend_asciidoc.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 6 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "7" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_backend_mediawiki.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/7.exit"
echo "CODEMD_RESULT 7 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_backend_mediawiki.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 7 $passes 2"; fi
fi
if [ "$target" = "all" ] || [ "$target" = "8" ]; then
code=0; ( cd . && eval 'uv run --with pytest --with coverage python -m pytest -q tests/test_layout_postprocessor.py' ) || code=$?
echo "$code" > "$root/.codemd/test-results/8.exit"
echo "CODEMD_RESULT 8 $code"
if [ "$code" -ne 0 ] && [ "$code" -ne 124 ] && [ "$code" -ne 126 ] && [ "$code" -ne 127 ]; then passes=0; for n in 1 2; do ( cd . && timeout 300 bash -c 'uv run --with pytest --with coverage python -m pytest -q tests/test_layout_postprocessor.py' ) >/dev/null 2>&1 && passes=$((passes+1)); done; echo "CODEMD_RERUN 8 $passes 2"; fi
fi
exit "$status"
