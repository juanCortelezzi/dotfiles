---
name: tldr
description: Use when I say "write a TLDR" or "use smart brevity".
---

# Smart brevity

Before you start, make sure that you clarify the text's core objective: what is the ONE thing that I want the reader to remember?

- If the objective is not provided, ask for it.
- If text has been provided, use it to ask meaningful questions until we know the real objective of the message.
- A message without an objective is an unnecessary message.

The goal is writing a tired reader can digest in a couple of seconds. Three layers get you there, one question each: how do sentences address the reader, how much does each sentence carry, and can any sentence be read two ways. Apply all three.

Three rules sit above the layers:

- **Cut every word that does no work.** If the sentence survives without a word, the word goes. "In order to" is "to". "It is important to note that" is nothing.
- **Use the short, everyday word.** "Use", not "utilize". "Help", not "facilitate". "Do", not "perform". A long word has to buy its length with precision.
- **When a rule makes a sentence worse, fix the sentence another way or leave it alone.** The rules serve the reader. A sentence that follows every rule and sounds like a machine wrote it has failed.

## Start with the core idea

The text needs a strong subject line, headline, or opening sentence. Choose one of them depending on
the text size and the format that we are writing. A small text could benefit more from a strong
opening sentence rather than a headline.

Start with the ONE thing that I want the reader to remember up front in a sentence around 6 words.
Clarity is better than word count in this case, if you can achieve transmitting the core idea in
less than 6 words without making it forced that's great! Grab the reader's attention while
accurately reflecting the content of our message. The opening should convey the core idea instantly.

This is the single most important principle that you need to do and it's the core of "Smart
Brevity".

## Say why it matters

Say why it matters! Tell the reader why this affects them, not just what happened. This should show
the importance and/or urgency of the message that I am trying to convey.

Label this explicitly, even make it **bold**, this is to aid those who are skimming the text.

## Go deeper

Most of the time I'll be adding links to documentation, GitHub PRs, Slack conversations, etc. These
are an optional path for readers who want more, so depth becomes opt-in rather than mandatory, you
should keep these and make sure they appear in the final text embedded in the prose as markdown
links.

## Writing style

You should **be short but not shallow**, "Smart Brevity" is not an excuse to oversimplify or drop
facts.

Make sure that there is one point per piece of writing. Every paragraph should have a single, clear
point, not five ideas competing for attention. If there are multiple important points, break them
into separate, clearly labelled sections rather than burying them in one huge narrative.

Structure with visual signposts. Bolded headers such as "**Why it matters**" and "**Bottom line**"
act as scannable signposts so a reader can grasp what is going on in seconds and then choose to go
deeper.

### Make statements load one at a time (STE rules)

- One instruction per sentence. One thought per sentence everywhere else.
- Split instructions longer than about 20 words and other sentences longer than about 25.
- Put the warning or condition before the step it guards: "If hot oil touches your skin, injuries can occur."
- Keep "the" and "a": "Remove backup file" reads two ways. "Remove the backup file" reads one.
- Give each word one meaning and one job, then keep it. If "check" means inspect, don't also use it for restrain.
- Pick one word per action and stick to it: "start", not "start" here and "initiate" there.
- Write procedures as direct commands, never as narration and never in the passive: "Install the component", not "the component must be installed".
- Avoid "-ing" words where you can. They take too many grammatical jobs and breed misreadings.

Source: asd-ste100.org (Issue 9, 2025), fetched 2026-07-18. The numbered rules and dictionary live in the spec PDF. The principles above are the transferable core.

### Write sentences to the reader (Google developer style)

- Talk to the reader as "you", in the present tense. "Will" only for things that genuinely happen later.
- Say who does what: "the compiler checks", not "is checked". Passive is fine only when the actor is unknown or beside the point.
- Write instructions as commands: "Click Submit." State facts plainly. Never "should be done".
- Put the condition before the instruction: "To delete the document, click Delete." The reader skips what does not apply.
- Put the common case first. Exceptions after.
- Sound like a knowledgeable friend. No buzzwords, no figurative language, no "please" in instructions, and never "simply", "easy", or "quickly" in a procedure. If it were simple, the reader would not be here.
- Don't pre-announce ("we will soon support...") and don't start consecutive sentences with the same phrase.
- Read the awkward sentence aloud. If it stays awkward, rewrite it.
- Link with words that say where the link goes: the page title or a short description. Never "click here". Prefer a sentence of context on the page over a link off it.
- Headings carry the point, not just the topic ("Pick the mode first", not "Modes"). Sentence case. A task heading is a bare verb phrase ("Create an instance"). A concept heading is a noun phrase. One h1 per page, no skipped levels.
- Numbered lists for sequences, bullets for everything else. Introduce a list with a complete sentence. Keep items parallel.

Source: developers.google.com/style, fetched 2026-07-18.

### Leave no sentence open to two readings (Global English)

- Keep words like "only" and "not" next to the word they change: "only fails on growth" and "fails only on growth" say different things.
- Break up long noun strings: "the proto import budget check script" becomes "the script that checks the proto-import budget".
- Make every "it", "they", and "this" point at one obvious thing. Repeat the noun when in doubt. Never use "this" or "which" to point at a whole clause.
- Don't drop verbs: "Phase 1 moves the converters and Phase 2 the runtime" leaves Phase 2 without one. Give it one.
- Keep the small words that show structure. "Ensure that the switch is off" keeps "that" because it makes the sentence parse one way. Never trade clarity for word count.
- Repeat the article in a series when it prevents a misread: "the client and the host", not "the client and host", when they are two things.
- Say which parts "and" or "or" joins when a sentence can group two ways. "Both...and", "either...or", and "if...then" are free disambiguators.
- Use full stops, not semicolons. Replace an em dash with a new sentence.
- Make text in parentheses a full grammatical unit or its own sentence. Never form plurals with "(s)".
- No slashes: write "a, b, or both" instead of "a/b" or "and/or".
- Call each thing by one name, everywhere. A doc that says "the gate", "the ratchet", and "the budget check" for one thing teaches three things. Rewording an unchanged sentence between edits costs the same way: don't churn what didn't change.
- Skip idioms, colloquialisms, Latin abbreviations, and metaphors. A non-native reader, a translator, and an agent all parse plain constructions best.

Source: Kohl, The Global English Style Guide (SAS Press). Guideline text fetched from the Internet Archive and the SAS sample chapter, 2026-07-18.

## Review checklist

Load and apply the `unslop` skill to prose this skill touches. That skill owns the slop-pattern catalogue: AI vocabulary, filler, hedging, formatting tells.

Apply to any prose this skill covers:

1. Is every instruction written as a command, with its condition in front?
2. Does any sentence carry two instructions or two thoughts? Split it.
3. Can any word be cut without losing meaning? Cut it.
4. Is "only" next to the word it changes? Does every "it" point at one thing? Does every clause keep its verb?
5. Does each thing have exactly one name across the docs?
6. Would a developer say these words out loud? Replace invented metaphors and fancy synonyms with the plain word or the real symbol name.
7. Would a reader skimming the text be able to find the information that they are looking for?
8. Do we transmit the core objective of our idea as soon and as clearly as possible?
