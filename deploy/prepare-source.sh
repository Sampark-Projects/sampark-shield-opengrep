#!/bin/sh
# Sampark Shield: gets a fresh clone ready to build. Run it from the root of the repository, on Linux or in Docker.
#
# The code was pushed from Windows, so git does not hold the file links, the script permissions or the 39 source
# libraries that the build needs. This script puts them back in the working folder. It changes nothing in git.
#
#   sh deploy/prepare-source.sh               what the build needs
#   sh deploy/prepare-source.sh --with-tests  also the test rules (large)
set -eu
cd "$(dirname "$0")/.."
[ -f src/main/Main.ml ] || { echo "Run this inside the sampark-shield repository." >&2; exit 1; }

echo "1/3 File links"
ln -sfn '_build/install/default/bin' 'bin'
ln -sfn '../../interfaces/semgrep_interfaces/ast_generic_v1.atd' 'libs/ast_generic/ast_generic_v1.atd'
ln -sfn 'spacegrep' 'libs/spacegrep/bin/spacecat'
ln -sfn '../../../_build/default/libs/spacegrep/src/bin/Space_main.exe' 'libs/spacegrep/bin/spacegrep'
ln -sfn '../../interfaces/Rule_options.atd' 'src/configuring/Rule_options.atd'
ln -sfn '../../interfaces/Semgrep_prefilter.atd' 'src/optimizing/Semgrep_prefilter.atd'
ln -sfn '../../interfaces/Parsing_stats.atd' 'src/parsing/Parsing_stats.atd'
ln -sfn '../../interfaces/semgrep_interfaces/Language.ml' 'src/rule/Language.ml'
ln -sfn '../../interfaces/semgrep_interfaces/Language.mli' 'src/rule/Language.mli'
ln -sfn '../../interfaces/semgrep_interfaces/rule_schema_v2.atd' 'src/rule/rule_schema_v2.atd'
ln -sfn '../../interfaces/semgrep_interfaces/rule_schema_v2_adapter.ml' 'src/rule/rule_schema_v2_adapter.ml'
ln -sfn '../../interfaces/semgrep_interfaces/semgrep_output_v1.atd' 'src/rule/semgrep_output_v1.atd'
ln -sfn '_build/default/src/tests/test.exe' 'test'
ln -sfn 'inception.yaml' 'tests/rules/inception.yl'
ln -sfn 'inception2.yaml' 'tests/rules/inception2.yl'
ln -sfn 'js_no_ts.yaml' 'tests/rules/js_no_ts.yl'

echo "2/3 Script permissions"
for f in \
	debug \
	install.sh \
	interfaces/semgrep_interfaces/generate.py \
	libs/spacegrep/scripts/run-examples \
	libs/spacegrep/scripts/show-perf \
	perf/bench-scripts/bench-against-sha.sh \
	perf/bench-scripts/bench.sh \
	perf/bench-scripts/benchmark-report.sh \
	perf/bench-scripts/calculate-stability.sh \
	perf/bench-scripts/compare-outputs.sh \
	perf/bench-scripts/copy-non-taint-rules.sh \
	perf/bench-scripts/copy-taint-rules.sh \
	perf/bench-scripts/download-bench-repos.sh \
	perf/bench-scripts/download-prepare-semgrep-rules.sh \
	perf/bench-scripts/generate-reports.sh \
	perf/bench-scripts/remove-non-rule-files.sh \
	perf/bench-scripts/run-benchmarks.sh \
	perf/bench-scripts/summarise-benchmark.sh \
	perf/bench/dogfood/prep \
	perf/bench/dummy/prep \
	perf/benchmark-against-version.py \
	perf/compare-bench-findings \
	perf/compare-perf \
	perf/perf-matching/run-perf-suite \
	perf/run-benchmarks \
	scripts/check-bash-version \
	scripts/fix-libev-macos.sh \
	scripts/generate-cheatsheet \
	scripts/generate_cheatsheet.py \
	scripts/install-memprof-limits-dev.sh \
	scripts/jsonnet_to_yaml.sh \
	scripts/lint-ocaml \
	scripts/merge-rules.py \
	scripts/opam-cache-fingerprint.sh \
	scripts/osx-setup-for-release.sh \
	scripts/osx-x86-setup-for-release.sh \
	scripts/release/bump \
	scripts/run-benchmarks.sh \
	scripts/run-core-test \
	scripts/run-ocamldebug.sh \
	scripts/test-compare-perf \
	scripts/workflow-build-inside-alpine-container.sh \
	src/main/flags.sh \
	src/main/list-tree-sitter-langs.sh \
	stats/autofix-printing-stats/run \
	stats/parsing-stats/run-all \
	stats/parsing-stats/run-lang \
	stats/parsing-stats/upload-parsing-rates \
	tests/parsing/bash/for-no-in.bash \
	tests/parsing/bash/pipe-redirect.bash \
	tests/rules/taint_ruby_hash_elem_ref.rb \
	tests/targeting/targets/script/bad \
	tools/hello_script.ml
do if [ -f "$f" ]; then chmod +x "$f"; fi; done

echo "3/3 Source libraries"
library() { # commit, folder, address
	if [ -e "$2/.git" ] && [ "$(git -C "$2" rev-parse HEAD 2>/dev/null)" = "$1" ]; then return; fi
	echo "  $2"
	mkdir -p "$2"
	git -C "$2" init -q
	for try in 1 2 3; do
		if git -C "$2" fetch -q --depth 1 "$3" "$1"; then break; fi
		[ "$try" = 3 ] && { echo "Could not download $3" >&2; exit 1; }
		sleep 5
	done
	git -C "$2" -c advice.detachedHead=false checkout -q -f FETCH_HEAD
}
library f2a235f997379033a8c64f0962d5ef1252629a0a languages/apex/tree-sitter/semgrep-apex https://github.com/opengrep/semgrep-apex.git
library e6f3944f59b684b212a37bdec6b113621a1ad9ea languages/bash/tree-sitter/semgrep-bash https://github.com/opengrep/semgrep-bash
library 3e4d0ded8fc62dbb03232193721bf6bb376bfc62 languages/cairo/tree-sitter/semgrep-cairo https://github.com/opengrep/semgrep-cairo
library 66a0ff265c38a31240162d0011190b5bdd85efd5 languages/circom/tree-sitter/semgrep-circom https://github.com/opengrep/semgrep-circom.git
library 8625a5341aebb93c62eb953f6a66fc1083dffe84 languages/cpp/tree-sitter/semgrep-cpp https://github.com/opengrep/semgrep-cpp
library f279484792c259278c4e135e8f1048bbcea7c358 languages/crystal/tree-sitter/opengrep-crystal https://github.com/opengrep/opengrep-crystal
library 32e780f56df16c12bf726996564c9d80bf54d02c languages/csharp/tree-sitter/semgrep-c-sharp https://github.com/opengrep/semgrep-c-sharp
library cb3c48321fdab5485d2c1f92c99c78425543e59d languages/dart/tree-sitter/semgrep-dart https://github.com/opengrep/semgrep-dart.git
library e3a773f20c7fee9558529e6442e164c2cced9fb9 languages/dockerfile/tree-sitter/semgrep-dockerfile https://github.com/opengrep/semgrep-dockerfile
library 681f90052720f4bc1c2fd2c2547771f6029917f0 languages/elixir/tree-sitter/semgrep-elixir https://github.com/opengrep/semgrep-elixir.git
library b36632089866c9223ce5bd31a0353627a48f50f9 languages/go/tree-sitter/semgrep-go https://github.com/opengrep/semgrep-go
library f1adb0ae2b0e77a5181de5a98f55055435b0aa57 languages/hack/tree-sitter/semgrep-hack https://github.com/opengrep/semgrep-hack.git
library 827d34d593016cd34324f3a3b46248022cf613b6 languages/html/tree-sitter/semgrep-html https://github.com/opengrep/semgrep-html.git
library 7b6cb9d41b74a6f21133cc9a9cc0a2e60ff2af6f languages/java/tree-sitter/semgrep-java https://github.com/opengrep/semgrep-java
library a9e8d4c35acfa457e6649f4f54c467f5575e6777 languages/jsonnet/tree-sitter/semgrep-jsonnet https://github.com/opengrep/semgrep-jsonnet.git
library 31bcd2dcaa9beb1580f60c81a133037f7fad0a40 languages/julia/tree-sitter/semgrep-julia https://github.com/opengrep/semgrep-julia.git
library 97203482e0aa1a88f25bfe4880fc05230524eb5a languages/kotlin/tree-sitter/semgrep-kotlin https://github.com/opengrep/semgrep-kotlin.git
library 0c4985d4f26c019ca15ff5ea7b8b525f4128e0df languages/lisp/tree-sitter/semgrep-clojure https://github.com/opengrep/semgrep-clojure.git
library 073f283a0fa4144f941199e869fd787d8e3ce338 languages/lua/tree-sitter/semgrep-lua https://github.com/opengrep/semgrep-lua
library 74276d40735ccb584d341144308f84c31b0384f9 languages/move_on_aptos/tree-sitter/semgrep-move-on-aptos https://github.com/opengrep/semgrep-move-on-aptos.git
library f1fc8f468c21e26d0c3dfafdea7e9888bdfb97e8 languages/move_on_sui/tree-sitter/semgrep-move-on-sui https://github.com/opengrep/semgrep-move-on-sui.git
library ee015c07fc8b99250875d796da5aec0888eaa8fe languages/ocaml/tree-sitter/semgrep-ocaml https://github.com/opengrep/semgrep-ocaml.git
library 0b9dd47725c12481017485d9882e375fda26e142 languages/php/tree-sitter/semgrep-php https://github.com/opengrep/semgrep-php
library a6ac8bf5a35e2078b50098cbb5f64bf259c31875 languages/promql/tree-sitter/semgrep-promql https://github.com/opengrep/semgrep-promql.git
library 25bae8f9d0b9f56f4914fd3d2adcee754fd241d8 languages/protobuf/tree-sitter/semgrep-proto https://github.com/opengrep/semgrep-proto.git
library 444327263390b07b66bb13c0a91848c7767d9af2 languages/python/tree-sitter/semgrep-python https://github.com/opengrep/semgrep-python.git
library 853a990a50b71f0ca24e3732dccff5c8c54e874d languages/ql/tree-sitter/semgrep-ql https://github.com/opengrep/semgrep-ql
library 2c556b67422a627e0325589f71fc1394b5750c98 languages/r/tree-sitter/semgrep-r https://github.com/opengrep/semgrep-r
library bf09252137a27dc29a8d9da82d4d5a4527bda46b languages/ruby/tree-sitter/semgrep-ruby https://github.com/opengrep/semgrep-ruby.git
library 49f0465e8b582074abe8b00962a143a93037d56e languages/rust/tree-sitter/semgrep-rust https://github.com/opengrep/semgrep-rust
library e101c0c6c8c86bd5ff02f1d3a737cb3e3bebe498 languages/solidity/tree-sitter/semgrep-solidity https://github.com/opengrep/semgrep-solidity.git
library 61d1550d1b4aee70f7e00457d3121e4f1d3c0d47 languages/swift/tree-sitter/semgrep-swift https://github.com/opengrep/semgrep-swift.git
library e42e9d924de848c784e4ab46c571bff5145d245e languages/terraform/tree-sitter/semgrep-hcl https://github.com/opengrep/semgrep-hcl
library 7ac5f5c3cff068fb937b5947119e4fec63d09108 languages/typescript/tree-sitter/semgrep-tsx https://github.com/opengrep/semgrep-tsx
library 85ee7fdc93e01ea1f3f5f83864b0fde5ff8c18e0 languages/typescript/tree-sitter/semgrep-typescript https://github.com/opengrep/semgrep-typescript
library 1392efc21e60d5acde72d0d1c6586f5692fedace libs/ocaml-tree-sitter-core https://github.com/opengrep/ocaml-tree-sitter-core.git
library 4e0a44486bb518b7a24ca11286c4b03a8d51e17e libs/pcre2 https://github.com/semgrep/pcre2-ocaml
library 99a0d4f08d9cbabc87d10da94a534ce8a1220cd9 libs/testo https://github.com/semgrep/testo.git
if [ "${1:-}" = --with-tests ]; then library f0a382de1184139c5a356eb64ccd9bdfcc8ce526 tests/semgrep-rules https://github.com/semgrep/semgrep-rules.git; fi

echo "Ready to build."
