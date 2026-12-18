#!/usr/bin/env bash
set -euo pipefail

cd "$(git rev-parse --show-toplevel)"

file="${1:-plugins/reqstool/.lsp.json}"

if [ ! -f "$file" ]; then
  echo "::error::$file is missing"
  exit 1
fi

if ! jq -e '
  (keys == ["reqstool"])
  and (.reqstool.command == "reqstool")
  and (.reqstool.args == ["lsp"])
  and (.reqstool.extensionToLanguage == {".yml": "yaml"})
' "$file" >/dev/null; then
  echo "::error::$file must declare only the reqstool server: command \"reqstool\", args [\"lsp\"], extensionToLanguage {\".yml\": \"yaml\"}. Source extensions (.py, .java, .ts, .js) are claimed by the language server plugins and each extension gets one server."
  exit 1
fi

echo "LSP config OK: $file"
