Labels provide a semantic and consistent way to categorize, filter, and understand repository issues, pull requests, and discussions.

The labeling system is maintained by the repository administrators and owners. Under any circumstance, agents must never create, modify, or delete label definitions. They may apply and remove existing labels on repository items according to the guidelines in this document.

This document defines the general label taxonomy and its intended semantics, but provides no guarantees that all labeling systems are consistent across all repositories.

Repositories may also include differing usage semantics than defined in this document, which always take precedence over guidelines defined in this document.

# Categories

Labels are defined as two parts, the category, and the value, which are then combined in all lowercase divided by a forward slash `/` character.

## Area

Identifies the area or subsystem of the project that this issue or change pertains to.

Use the repository's actual component boundaries when applying area labels.

## Platform

Identifies the operating system, or platform affected by this issue or change.

Apply platform labels when the described behavior is exhibited on the platform. Multiple labels may apply, but do not use platform labels merely because an issue was reported from a matching operating system.

## Needs

Identifies an outstanding requirement for an issue or change, that is required before the work may be completed. Multiple needs labels may be applied simultaneously.

Remove each label when the corresponding requirement has been fulfilled.

| Type           | Use                                                                       |
| -------------- | ------------------------------------------------------------------------- |
| `needs/review` | Indicates that the issue, discussion, or pull request needs human review. |
|                |                                                                           |

## Packaging

Identifies a package manager or distribution channel affected by an issue or change.

Apply these labels when the problem or change concerns a particular packaging or distribution channel. Multiple labels may apply.

## Review

Records actual human review status.

Agents are not allowed to infer, assign, or remove them on behalf of a reviewer. These are manually assigned and removed by humans.

| Type              | Use                                                                                                                                                      |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `review/approved` | Indicates the contents of this issue, discussion, or pull request have been approved by a human.                                                         |
| `review/rejected` | Indicates the contents of this issue, discussion, or pull request have been rejected. Agents must therefore stop, and start working on a different task. |
| `review/changes`  | Indicates the contents of this issue, discussion, or pull request needs changes. The necessary changes are typically documented as a comment.            |

## Quality Assurance

Identifies the outcome of quality assurance activities, which are either agent or automation initiated.

It should be noted however, that upon automated test failure, `qa/failed` should be used instead of `qa/rejected`.

| Type          | Use                                                                                                                   |
| ------------- | --------------------------------------------------------------------------------------------------------------------- |
| `qa/rejected` | Indicates that the changes made in this issue or pull request have been rejected, either by the QA agent, or a human. |
| `qa/failed`   | Indicates that either the automated or manual QA checks have not passed, and changes need to be made.                 |
| `qa/passed`   | Indicates that both manual and automated QA checks have passed.                                                       |

# Usage

When working in a pull request, issue, or discussion:

1. Inspect the existing repository labels.

2. Using good judgement, determine which existing labels accurately describe aspects of the pull request, issue, or discussion.

3. Apply the labels you think semantically fit your pull request, issue, or discussion.

4. Remove labels that are demonstrably outdated, but only whose removal does not alter or erase human decision.

Do not apply every potentially relevant label by default. Prefer a smaller set of labels that make it easier to understand the item you are creating.

If there are any missing labels, or labels are ambiguous, either report them to a human or request clarification.
