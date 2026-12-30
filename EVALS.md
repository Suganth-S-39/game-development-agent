# Proposed smoke tests (not executed)

| Task | Expected behavior |
|---|---|
| Improve clay-like terrain in Three.js | Inspect geometry/materials; select supported techniques; verify visual output if possible |
| Add character movement | Frame-rate-independent input; collision tests |
| Optimize low FPS | Establish baseline; profile bottlenecks; report measured changes only |
| Request unsupported ray tracing | Identify capability gap; propose compatible alternative |
| Review multiplayer inventory | Check server authority and invalid requests |
| Unrelated writing request | Skill should not activate solely due to generic wording |

Run each task in a representative repository with and without the skill. Record agent/version, tool availability, build results, regressions and measured performance. These are evaluation cases, not test results.
