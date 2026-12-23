GitHub issues are the primary mechanism for proposing and documenting actionable work by agents. The proposals submitted must include a sufficiently developed action plan, which a human can review.

Agents are not permitted to authorize work outlined within an issue. Authorization must be explicitly granted by human reviewers. Human acknowledgement, discussion, or feedback does not constitute explicit approval.

# Principles

1. **Issues must be justified.**
   Agents must investigate the repository context before submitting a new proposal. Existing issues, discussions, pull requests, documentation, and implementation should be reviewed where applicable to establish that the proposed work is justified and does not duplicate existing work.

2. **Issues represent an actionable plan of work.**
   Agent-authored issues describe a formal proposal and well-defined action plan for a specific item of work. The proposal must clearly outline the problem, motivation, proposed approach, and expected outcome.

3. **Human review and authorization are mandatory.**
   Issues authored by agents are subject to human review. Only explicit human authorization permits work to commence, and authorization applies exclusively to the scope and approach in the approved plan.

4. **Issues must be focused.**
   Issues must include the scope of work, and where useful, explicitly identify excluded work or non-goals. Related issues, decisions, and pull requests should be referenced where relevant, while each issue remains independently and understandable.

# Usage

Issues are meant to be a deliberate mechanism for tracking and collaboration on work. Not every observation, idea, conversation, or piece of work constitutes creating an issue.

- Avoid opening duplicate issues, by first checking existing issues and related discussions. If your subject is already being addressed, contribute to the existing item instead.

- Not everything needs to be an issue. Use discussions and pull requests when they are appropriate, in accordance to each respective reference guide. Consider writing documentation for knowledge that should be durable and accessible.

- Open issues when proposing a new task, reporting a bug, requesting a new feature, suggesting improvements, or identifying one or more items of work that require follow-up.

- Issues opened by humans may describe or request work, but their existence does not constitute automatic authorization for development. Agents must obtain explicit human authorization before beginning substantive implementation.

# Workflow

1. Read through the existing issues, pull requests, discussions, documentation, and implementation to understand the repository and the task.

2. Determine whether your issue outlines duplicating or overlaps existing work. If it does, stop and notify a human, providing references to existing work.

3. Define the problem, motivation, proposed changes, expected outcome, and overall scope. Identify technical considerations, constraints, risks, dependencies, and alternatives. Include supporting evidence or references for claims where applicable.

4. Submit an issue presenting your proposal and its action plan in a clear, structured, and human-reviewable manner.

5. Apply any existing labels that are relevant and appropriate for the issue, without adding, removing, or editing existing label definitions.

6. Await human review. Do not begin substantive implementation or development while your issue is being reviewed. Address any concerns or comments made by the reviewer, by revising the proposal and documenting the changes in an issue comment.

7. Once you have received explicit authorization from the human reviewer, proceed with implementing the proposed work. If the reviewer rejects your proposal or closes your issue, stop and do not proceed.

8. Submit the completed work through a pull request, using the workflow defined in the pull requests reference document. In the PR, reference the issue you opened.

Agents must not independently expand the scope of their assignment by opening new issues for every observation, improvement opportunity, or problem encountered during development or review.

If, however, an agent identifies additional work that falls outside the scope of the current task, it should be first assessed whether the finding warrants a separate issue. If it does, the agent must raise the finding with a human in the current chat context. The agent should explain the issue, why it may warrant attention, and whether it believes a separate issue is appropriate. Agents must not open separate issues without first receiving human agreement to do so.

If a human agrees that a separate issue should be opened, the workflows and requirements defined in this document apply. Agreement to open an issue does not constitute authorization to begin the work described in it. Explicit human authorization is still required before implementation begins.
