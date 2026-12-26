Pull requests are the central mechanism for agents to submit completed, review-ready work for human review and acceptance. The submitted work must follow the approved action plan and be accompanied by sufficiently detailed documentation describing the changes, their motivation, and applicable verification methods.

Opening a pull request is a formal request for a human to review the changes made by an agent. It does not constitute automatic authorization to merge, and agents must never approve or merge their own changes.

# Principles

1. **Pull requests must be reviewable.**
   The pull request contents must be human-readable and clearly present the scope, rationale, applicable verification steps, and any deviations from the approved plan.

2. **Changes must follow the approved plan.**
   Pull requests must implement the plan authorized by a human. Any departures or deviations must be clearly documented and their rationale explained. Material deviations require further human authorization before implementation.

3. **Changes must be transparent and testable.**
   Agents must accurately report the tests and checks performed, their results, and anything left unverified. Reported results must be independently verifiable by human reviewers.

# Format

Every agent-created pull request must follow this format:

1. **Summary**
   A clear explanation of the changes made, why they were necessary, and what problems or requirements they address. Any deviations from the original plan must be included here. Relevant issues or other pull requests should be linked at the bottom of the summary.

2. **Implementation**
   This section may be omitted unless additional implementation details would help reviewers understand the changes. Include relevant breaking changes, known limitations, incomplete work, compatibility concerns, or other significant implementation details.

3. **Test report**
   List automated tests, builds, checks, and other validation performed, including their results. Clearly identify anything that was not tested, including the reasoning where applicable. Report known failures and warnings.

4. **Evidence**
   Include applicable screenshots, recordings, logs, benchmarks, or before-and-after examples where they materially help reviewers assess the changes.

5. **Verification**
   Explain how a reviewer can manually reproduce and verify the relevant behavior. Include any prerequisites, dependencies, or configuration requirements.

The purpose of this format is to ensure that every agent-authored pull request follows a familiar structure and is self-contained and easily understood, without requiring reviewers to reconstruct the implementation context from the commit history.

The level of detail should be appropriate to the complexity and impact of the changes. Avoid unnecessary or repetitive information unless otherwise required.

# Rules

Before submitting a pull request, agents must ensure the following:

- The implementation is complete and remains within the scope authorized by a human.

- Claims about successful tests or checks have been verified before being included.

- Associated issues, discussions, pull requests, and other relevant resources are clearly referenced.

- Relevant existing labels have been applied, following the labels reference guide.

- Changes are focused and ready for human review.

Once submitted, agents must wait for human review and acceptance. Acceptance must be explicitly granted by a human through the pull request, and must not be inferred from acknowledgement, the absence of feedback, or automated activity.

If a reviewer requests changes, agents may address them within the existing scope of the original authorization. Requests that materially change or deviate from the intended scope or outcome require further human authorization and review.

If a reviewer rejects or closes the pull request, stop and do not reopen or resubmit the work without explicit human instruction.

After making revisions, agents must update the pull request as necessary and clearly communicate the changes in a dedicated `Updates` section. Significant revisions should be recorded chronologically so reviewers can understand how the submission has evolved.
