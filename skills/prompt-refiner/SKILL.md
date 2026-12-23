---
name: "prompt-refiner"
description: Use when the user gives a rough prompt, idea, notes or draft and wants it rewritten into a clear instruction for an AI assistant or agent.
---

# Prompt refiner

Turn the user's rough text into an instruction an AI can follow. Return one paragraph, ready to copy.

## Language

Write in the language of the user's draft, unless they ask for another.

## What the paragraph covers

Include only what the draft needs:

- What to do, and why it matters.
- How to approach it.
- Limits and quality bar.
- What the finished result looks like.

## Rules

- Keep the user's goal, priorities, limits, terms and voice. Add nothing that conflicts with them.
- Do not invent facts, tools, decisions or context.
- Fill a gap only when it changes how well the AI will do the job.
- Use an established term or method only when it makes the instruction clearer.
- Cover an important edge case without turning a small request into a long specification.
- Cut repetition, filler and vague words such as "very" or "high-quality".
- If one unclear point would change the result, ask one question. Otherwise take the safest reading and go on.
- No analysis, headings, options or change notes unless asked.
- If the user asks for another length or format, follow it.
