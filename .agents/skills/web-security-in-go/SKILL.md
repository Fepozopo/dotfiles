---
name: web-security-in-go
description: Review, design, implement, or test security controls in Go web applications. Use for threat modeling, authentication, authorization, injection, browser security, data exposure, SSRF, secrets, abuse prevention, and incident response.
---

# Web security in Go

Use this skill for defensive work on Go web services. Identify assets, entry points, trust boundaries, attacker capabilities, and impact before proposing controls. Use OWASP Top 10 and STRIDE to organize the review; prioritize concrete exploitable paths over checklist compliance. Apply controls at server-side boundaries and test both authorized behavior and malicious inputs.

Read `references/controls.md` for practical controls. Apply the guidance to the application's actual architecture and threat model rather than treating it as a universal checklist. Consult current authoritative guidance when a decision depends on evolving standards or provider behavior.

## Workflow

1. Inspect the relevant routes, data flows, dependencies, deployment boundary, and existing safeguards. Trace untrusted input to security-sensitive operations.
2. Describe the attack and the required security invariant. Distinguish authentication from authorization and identify which principal is acting on which resource.
3. Prefer established platform and project facilities. Make the smallest change that enforces the invariant at the authoritative boundary; preserve legitimate use cases.
4. Test observable outcomes for allowed, denied, missing, malformed, cross-user, and boundary inputs as applicable. Exercise the full request path where feasible; verify no sensitive data or state change leaks on rejection.
5. Report findings with evidence, impact, changes, tests, and residual risks. Do not claim a security audit is exhaustive without coverage.
