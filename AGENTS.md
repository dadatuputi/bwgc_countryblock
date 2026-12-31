Read the charter first: https://github.com/dadatuputi/tools/blob/main/charter/CHARTER.md (past work reviewed: v1.3.0)

# Notes for coding agents

## Names

Names of commits, pull requests and issues, and release version numbers, follow the shared standards: https://github.com/dadatuputi/tools/blob/main/STANDARDS.md

A breaking change also needs the `release:major` label on the pull request: the title does not set the version.

## Hygiene

What removes each kind of leftover named in the charter's "Hygiene" section. Owner: dadatuputi.

| What | Removed by |
|---|---|
| Branches | The repository setting "Automatically delete head branches" (on). |
| Worktrees and extra checkouts | Agents work in throwaway cloud sessions; none are kept. |
| Backups an agent makes | Git history; no copies beside files. |
| Artifacts, caches and temporary files | Image builds upload no Actions artifacts; the build cache is the Actions cache, which GitHub evicts after 7 days unused. Images in GHCR have no retention rule yet ([bitwarden_gcloud#142](https://github.com/dadatuputi/bitwarden_gcloud/issues/142)). |
| Repositories | Hosted on GitHub. |
