---
name: example-skill
description: A minimal example showing the skill format. Replace this with your own skill or delete this file. Triggers when the user asks about "the example skill" or types /example-skill explicitly.
---

# Example Skill

This file demonstrates the structure of a Claude Code skill. A skill is a focused playbook that Claude invokes when relevant. Build one for any workflow you want to teach Claude once and reuse forever.

## When to use this skill

[Specific triggers. Example: "User asks about cold email outreach for ecommerce agencies."]

## What to do

[Step-by-step instructions. Example:]

1. Confirm the target ICP with the user.
2. Pull recent prospect signals from [tool].
3. Draft three subject line variants.
4. Wait for user approval before sending.

## What NOT to do

[Anti-patterns specific to this domain.]

## Examples

[Optional: example inputs and outputs to teach Claude the pattern.]

---

To build a real skill: rename this directory, edit the frontmatter `name` and `description`, and replace the body with your actual playbook. The `description` is what Claude reads to decide when to invoke the skill, so be specific about triggers.
