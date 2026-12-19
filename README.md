[![Commit Activity](https://img.shields.io/github/commit-activity/m/reqstool/reqstool-ai?label=commits&style=for-the-badge)](https://github.com/reqstool/reqstool-ai/pulse)
[![GitHub Issues](https://img.shields.io/github/issues/reqstool/reqstool-ai?style=for-the-badge&logo=github)](https://github.com/reqstool/reqstool-ai/issues)
[![License](https://img.shields.io/github/license/reqstool/reqstool-ai?style=for-the-badge&logo=opensourceinitiative)](https://opensource.org/license/mit/)
[![Documentation](https://img.shields.io/badge/Documentation-blue?style=for-the-badge&link=docs)](https://reqstool.github.io/reqstool-ai/)

# reqstool-ai

Requirements traceability for developers and AI agents, from requirement to code to passing test, in Claude Code and GitHub Copilot CLI.

reqstool-ai is a plugin with skills and commands for [reqstool](https://reqstool.github.io). It adds requirements and verification cases, checks traceability status and applies the reqstool annotation conventions. The `reqstool-openspec` plugin adds [OpenSpec](https://github.com/Fission-AI/OpenSpec) integration.

## Install

Install reqstool first:

```bash
pipx install reqstool
```

In Claude Code:

```text
/plugin marketplace add reqstool/reqstool-ai
/plugin install reqstool@reqstool-ai --scope project
```

In GitHub Copilot CLI:

```bash
copilot plugin marketplace add reqstool/reqstool-ai
copilot plugin install reqstool@reqstool-ai
```

For OpenSpec, also install `reqstool-openspec@reqstool-ai`.

## Use

Run `/reqstool:init` to create `.reqstool-ai.yaml`, then:

```text
/reqstool:add-req core The service greets the user by name
/reqstool:add-svc CORE_0001
/reqstool:status
```

The plugin also registers `reqstool lsp` for `.yml` files in Claude Code and can add the `reqstool mcp` server to your MCP configuration. Settings, skills and the full command list are in the [documentation](https://reqstool.github.io/reqstool-ai/).

The `reqstool-conventions` skill bundles **reqstool-overview.md**, **reqstool-conventions.md**, **reqstool-annotation-conventions.md**, **reqstool-decomposition-conventions.md** and **reqstool-build-config-conventions.md**. The `reqstool-openspec` skill bundles **reqstool-openspec-conventions.md**.

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md) and [AGENTS.md](AGENTS.md). Load a plugin from a checkout with `claude --plugin-dir ./plugins/reqstool`.

## License

MIT. See [LICENSE](LICENSE).
