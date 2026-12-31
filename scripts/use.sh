# Inside the image: each program a run needs is there, and each language it holds builds and runs something small.
set -euo pipefail
export HOME=/tmp/home GOTOOLCHAIN=local GOFLAGS=-mod=mod COMPOSER_HOME=/tmp/home/composer; mkdir -p "$HOME"; cd "$HOME"
for bin in /opt/anvilo/tools/*/bin; do [ ! -d "$bin" ] || PATH="$bin:$PATH"; done
for need in bash git curl openssl ps; do command -v "$need" >/dev/null || { echo "it lacks $need"; exit 1; }; done
[ -s /etc/ssl/certs/ca-certificates.crt ] || { echo "it lacks certificate authorities"; exit 1; }
git init -q repo && git -C repo -c user.name=a -c user.email=a@b.test commit -q --allow-empty -m x
held() { command -v "$1" >/dev/null 2>&1; }
ran() { echo "ran $1"; }
if held uv; then python3 -c 'import ssl, sqlite3' && python3 -m venv v && v/bin/python -c 'print(1)' >/dev/null && ran "$(python3 --version)"; fi
if held node; then printf 'const {test} = require("node:test"); test("a", () => {})' >a.test.js && node --test a.test.js >/dev/null && npm --version >/dev/null && ran "node $(node --version)"; fi
if held go; then mkdir g && (cd g && printf 'module x\n\ngo 1.18\n' >go.mod && printf 'package main\n\nfunc main() {}\n' >m.go && go run .) && ran "$(go version)"; fi
if held javac; then printf 'class A { public static void main(String[] a) {} }' >A.java && javac A.java && java A && ran "$(javac --version)"; fi
if held mvn; then mvn -v >/dev/null && ran maven; fi
if held php; then php -r 'exit(0);' && composer --version >/dev/null && ran "$(php --version | head -n 1)"; fi
if held ruby; then ruby -e 'exit 0' && bundle --version >/dev/null && ran "$(ruby --version)"; fi
if held cargo; then cargo init -q --vcs none --name x r && (cd r && cargo run -q --offline >/dev/null) && ran "$(cargo --version)"; fi
if held dotnet; then dotnet --version >/dev/null && ran "dotnet $(dotnet --version)"; fi
