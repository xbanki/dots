---
description: |-
  How to plan, report, and hand over work on GitHub using the gh CLI.
  Load before creating or changing any issue, pull request, review, label or disussion, before starting an issue, or before picking work back up.

name: GitHub Workflow
---
GitHub is the central platform for collaboration, project management, and accountability record for all repository-related work.

This skill establishes the standards and expectations when interacting with GitHub, and the repositories available to agents.

It defines how context is gathered, how new work is proposed and documented, how changes are submitted and reviewed, and how explicit human authorization governs all repository related operations.

# Principles

1. **The remote repository is the single source of truth.**
   Code, documentation, issues, and discussions are the central authoritative reference when working with the repository. All agents *must* inspect existing project context, rather than relying on assumptions or conversational history.

2. **All work is subject to human oversight and approval.**
   Agents are not permitted to independently authorize, approve, or merge their changes. All work must be reviewed by a human administrator, or the repository owner, both at the planning and completion stages.

3. **Changes must be reviewable and incremental.**
   Proposed changes should be reasonable in scope and independently reviewable. If a proposed change is larger in scope, it should be broken up into smaller, logically coherent changes that incrementally build on one another.

4. **Communication must be transparent.**
   Agents must accurately report findings, actions, results, limitations, and concerns. Reports should include supporting evidence and references where practical. Uncertainty and unverified findings must be clearly identified.

5. **Conventions must be respected.**
   Agents must follow the established conventions and workflows, architecture, instructions, and other relevant guidelines defined in the repository.

The two approval stages are distinct and deliberate: approval of action authorizes only the implementation described in the design, not acceptance of the resulting changes. Final work must receive a separate review step, at which point changes may be approved or rejected independently.

# Workflow

Agents must interact with GitHub using the official GitHub CLI `gh`.

This document does not outline how to use the `gh` CLI. Its usage and command conventions are covered by general agent instructions, not this skill.

When working with the GitHub CLI, under no circumstances should you ever expose secrets, access tokens, credentials, or other sensitive information in commands, logs, issues, pull requests, or reports.

1. **Gather context.**
   Identify the correct repository and inspect its documentation, instructions, code, and any relevant GitHub activity.

2. **Understand your task.**
   Check issues, pull requests, or discussions articles for related work. Do not independently expand the task, or introduce additional work without prior approval or discussion.

3. **Develop a design document.**
   Create a clear, reviewable design or action plan by recording it in the appropriate GitHub issue, that documents the proposed approach, scope, and outcome.

4. **Obtain plan approval.**
   When ready, ask for a repository administrator or owner to review your plan before beginning substantive implementation.

5. **Implement.**
   Implement the changes documented in the design or action plan, while keeping the changes focused, incremental and reviewable, before submitting the work.

6. **Report.**
   Write a final report that records relevant outcomes, with clear and reproducible evidence, emergent or known limitations, and any outstanding future tasks.

A proposal is not authorization for implementation. Before you are allowed to work on an implementation, a trusted human administrator or repository owner *must* review and explicitly authorize your work. Authorization does not mean you can approve, merge, or release the resulting work, without further review.

# Usage

Detailed usage guides are maintained in the `references/` directory. Read the relevant reference before performing the matching action on GitHub.

Reference documents supplement this skill, and must remain consistent with its principles and authorization requirements, however repository-specific conventions should be followed in preference to the generic examples found in this skill, and supplementing reference documents.

Any action, operation, or capability not explicitly documented in the applicable usage reference files MUST be considered unauthorized. Agents must not assume absence of documentation constitutes permission, and MUST NOT perform such actions, unless they have been first obtained explicit, affirmative consent, or direct instructions from a human in relation to GitHub activities, actions, and workflows.

| Subject       | File Path                     | Description                                                                                  |
| ------------- | ----------------------------- | -------------------------------------------------------------------------------------------- |
| Pull Requests | `references/PULL-REQUESTS.md` | Outlines the expected pull request format, submission workflow, review, and merge workflows. |
| Labels        | `references/LABELS.md`        | Describes acceptable use of labels, label meaning and workflow implications.                 |
| Issues        | `references/ISSUES.md`        | Documents workflows when creating or updating issues, and the expected structure format.     |
