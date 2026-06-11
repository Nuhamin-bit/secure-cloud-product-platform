# AWS Multi-Account Strategy

## Structure

- Security Account (logs, guardrails)
- Dev Account (testing)
- Staging Account (pre-prod)
- Prod Account (locked down)

---

## Why this matters

- Reduces blast radius
- Improves security isolation
- Required in enterprise AWS environments

---

## Tooling

- AWS Organizations
- SCP (Service Control Policies)
- Centralized logging