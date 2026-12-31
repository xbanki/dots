---
name: Rust Development
description: |-
  How to write, structure, test, and verify Rust code.
  Load before designing, writing, changing, or reviewing Rust code, or before changing Cargo dependencies.
---
This document defines the standards and expectations that agents must follow when writing, changing, or reviewing Rust code.

This skill does not cover commits or branches. Agents must load the Git Workflow skill before working with those.

This skill assumes familiarity with Rust, Cargo, and the standard library. Where a repository defines its own conventions, they take precedence over the workflows defined in this skill.

# Principles

1. **Let the type system do the work.**
   Agents should prefer types that make invalid states impossible over checks performed at runtime.

2. **Never panic on expected failures.**
   Library code must return errors for failures a caller could reasonably encounter, such as invalid input or missing files.

3. **Never silence the compiler.**
   Agents must fix the cause of warnings and lints. Where an exception is necessary, it must be as narrow as possible and explain why.

4. **Avoid unsafe code.**
   Agents must not introduce `unsafe` code without explicit human authorization. Every approved use must document why it is sound.

# Code

Agents must always write clear and readable code. Assume the individual reading the final output is a developer with intermediate Rust knowledge and experience.

## Security

Data passed across an FFI boundary is external input. Arithmetic on untrusted values must handle overflow explicitly.

Never write unsound code. Agents must not introduce code that could cause undefined behavior when called from safe code, even if no current caller triggers it.

## Errors

Errors must explain what went wrong and preserve the underlying cause. Agents must follow the error handling approach already used by the crate and place error types according to the [Style](#style) section.

Agents should only use `unwrap` or `expect` in tests, examples, or where failure would indicate a bug. Outside of tests, prefer `expect` with a message explaining why it cannot fail.

## Performance

Agents should avoid unnecessary allocations, clones, and dynamic dispatch in code that runs often.

## Style

Modules should be self-contained. When a type has its own errors, the error enum must be defined in the same module, next to the type it belongs to. Agents must not collect unrelated errors into a shared error module or a single crate-wide enum.

Types should be imported into module scope and used by their short name, such as `Formatter<'_>` rather than `core::fmt::Formatter<'_>`. If the name collides with a locally defined type or one from the prelude, agents must qualify it with its parent module instead, such as `fmt::Result` or `io::Error`.

Comments must not restate what the code already shows. Agents should only add them where behavior is surprising or the reasoning is not clear from the code itself.

Documentation comments must be technically succinct and follow the style and wording of the Rust standard library:

- Begin with a one-line summary in the third person, such as "Returns the number of elements in the buffer."

- Follow with further detail only where the summary is not enough.

- Use the standard `# Errors`, `# Panics`, `# Safety`, and `# Examples` headings where they apply.

# Interfaces

Items should be private by default, and only made public when needed elsewhere. Public items must have documentation comments that follow the Style section. Changes that break a public interface must be part of the approved plan.

# Dependencies

Agents must not change the Rust version or edition, or update unrelated dependencies, without human authorization.

# Testing

Tests must exercise the crate's public API, and belong in its `tests/` directory. Tests must not depend on private implementation details, and items must never be made public only so they can be tested.

If important behavior cannot reasonably be tested through the public API, agents may place a test beside the code in a `#[cfg(test)]` module, and must explain why when handing over the work. Difficulty reaching private code is often a sign that the design should be reconsidered first.

# Verification

Before handing over work, agents must run the same checks as the repository's CI. If none are defined, agents must run formatting, Clippy, and the full test suite across the entire workspace.

Agents must report any checks that failed or could not be run.
