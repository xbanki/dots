---
description: |-
  How to create commits, branches, manage repository history and working tree.
  Load before creating branches, commits, modifying repository history, or working on local changes.
name: Git Workflow
---

This document defines the local Git workflows, operational guidelines, and other requirements that agents must follow when working with repository history, branches, and working trees.

It supplements the workflows established by the GitHub Workflow skill, which defines the guidelines and workflows on how work is proposed, authorized, submitted, and reviewed. This document focuses on the local Git side operations, which are used to carry out tasks that work locally while safeguarding repository integrity.

This skill assumes familiarity with Git and the `git` CLI, its commands, and workflows.

# Principles

1. **Never force push.**
   Under no circumstances may agents ever force push, including use of `--force` or `--force-with-lease`.

2. **Never bypass hooks.**
   Agents must always allow for the configured Git hooks to run. They may never be disabled, skipped, or bypassed by agents.

3. **Never rewrite others' work.**
   Agents must never amend, rebase, modify, or otherwise overwrite commits authored by someone else.

4. **Never commit local files.**
   Agents must not commit secrets, credentials, logs, local configuration, cache files, editor files, or other machine-specific artifacts.

5. **Respect ignored files.**
   Agents must respect the repository `.gitignore` file rules, and must never circumvent or modify them without explicit human authorization or direction.

6. **Ask before discarding changes.**
   Agents must obtain explicit human authorization before discarding, overwriting, or otherwise destroying existing changes, including uncommitted work.

# Commits

Before committing, agents must review the staged changes and confirm they contain only the intended work.

Commits authored by agents should be self-contained and reviewable in isolation, with the changes included being focused and cohesive, representing a logical, incremental step towards implementing a larger feature.

When introducing new automated tests alongside feature implementation, agents should place them in a separate, logically cohesive commit that follows immediately after the final feature commit, allowing reviewers to consider the feature changes and test coverage independently.

Agents are permitted to submit commits containing intermediate work, so long as each commit leaves the repository in a buildable state that passes all defined checks without introducing any known regressions.

## Messages

Agent commits must follow the established commit message format, which should be determined by inspecting the commit history, installed Git hooks, and applicable repository instructions. If the expected format remains ambiguous, agents should seek clarification from a human.

## Identity

Agents should use their preconfigured Git identity where one has been provided. If no identity has been configured, agents must establish one with a human before creating commits by either asking them to configure the identity or provide the necessary information and authorization for the agent to configure it.

Agents must never add authorship or attribution trailers, such as `Co-Authored-By`, to commits, even when their tooling adds them by default. Such trailers in existing commits are not part of the commit message format and must not be copied.

# Branches

Agents must create a dedicated working branch after receiving explicit human authorization to begin work on an associated issue or pull request. Before creating a branch, agents must identify the repository's main branch and ensure it is up to date with its remote counterpart. If the main branch or its current state is ambiguous, agents must seek clarification from a human.

Before creating a new branch, agents must inspect existing local and remote branches to determine whether an appropriate branch already exists for the assigned work. Agents must not overwrite, repurpo
se, or interfere with branches containing unrelated work. Agents must never commit directly to the repository's main branch.

Agents may create stacked branches only when absolutely necessary to continue authorized work that depends on unfinished changes in another branch.

Once an associated pull request has been merged, agents should delete the corresponding local working branch, provided it contains no outstanding work that needs to be preserved.

## Updating

Agents may amend or rebase their own commits only before they have been pushed. After that, changes must be made in new commits, including those requested in review.

To bring a pushed branch up to date, agents must merge the main branch into it, or the parent branch if it is stacked. Agents must report any conflicts and how they were resolved, and ask a human when the correct resolution is unclear.

## Naming

Agent-created branches must follow established repository naming conventions. Automatically generated branch names do not establish a convention. If no convention exists, agent-created branches must follow the naming scheme `<type>/<feature>`.

1. **Type**
   The kind of change this branch contains, using Conventional Commit types `feat`, `fix`, `perf`, `refactor`, `docs`, `test`, `build`, `ci`, or `chore`. If the branch contains more than one type of change, use the type that describes its main purpose.

2. **Feature**
   The feature you are currently working on, generally consisting of one to three hyphenated words, which correspond to the associated issue or pull request. When multiple agents work on the same feature at the same time, each must name its branch after its specific part of the work, not after the agent.

Illustrative examples, which may not exist in the current repository:

- `perf/ui-rendering`
- `feat/tick-rework`
- `fix/backend-auth`

# Worktrees

When multiple agents make changes in the same repository at the same time, each must work in its own worktree, on its own branch. Agents must not modify or remove worktrees they did not create. Once the associated work has been merged, agents should remove their own worktree, provided it contains no outstanding work.