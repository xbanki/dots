---
subagent: false
agent: architect
description: Write a design document from the current discussion
---
Write a design document based on our discussion. Additional instructions, if any: $ARGUMENTS

Follow the repository's existing location and format for design documents. If there is none, save it as `docs/design/<short-name>.md` with the name being in title case using this format:

1. **Summary**
   What was decided, in a few sentences.

2. **Context**
   The problem, why it matters, and any constraints.

3. **Design**
   How it works, in enough detail for a developer who was not part of the discussion.

4. **Alternatives**
   The options that were considered, and why each was rejected.

5. **Consequences**
   The trade-offs, risks, and limitations being accepted.

6. **Open Questions**
   Anything unresolved. Omit this section if there is nothing.

Record only what was discussed and decided. Do not invent decisions, or fill gaps with assumptions. List them under Open Questions instead. If a gap makes the document impossible to write, ask before writing it.

If a document on this subject already exists, update it instead of creating another. Do not commit the document unless asked.
