---
description: Create, analyse, list, switch or test writing voice profiles
argument-hint: "[create | analyze <file or url> | list | switch <name> | show [name] | test [name]]"
disable-model-invocation: true
---

Manage voice profiles: $ARGUMENTS

Profiles are YAML files in `voices/`. The file `voices/.active` holds the filename of the one in use. If the active profile is still the untouched template (named "My Voice", with no examples), say that it is generic and offer `create`.

Keep voices separate: load only the active one, and never blend two unless I ask.

## create (default)
Start from writing, not from adjectives. Ask for 3-5 pieces I wrote and still like, ideally of different kinds, and accept pasted text, files or links. Then ask in one message only what the samples can't show: the voice's name, who it talks to, what it must never say or claim.

If I have no samples, write the same short paragraph in three clearly different ways, let me pick and correct, and build the profile from my corrections.

Save to `voices/<kebab-case-name>.yaml`:

```yaml
name: "[Voice Name]"
tone: [3-5 adjectives]
perspective: [first/second/third person]
audience: [description]
vocabulary:
  prefer: [words and phrases that really occur in the samples]
  avoid: [words and phrases]
sentence_style: [rhythm and length, with measured averages]
hooks: [how pieces open]
paragraph_style: [length and structure]
endings: [how pieces close]
beliefs: [positions this voice holds and argues from]
never: [claims, topics or tricks that are off limits]
pairs:                      # the most useful part
  - generic: "[a flat sentence]"
    voice: "[the same thought as this voice would put it]"
examples:
  - [file paths in references/]
```

Include 4-6 `pairs`. Older profiles without the newer fields still work.

Finish with `test`, then ask whether to make it active.

## analyze <file or url>
Measure what can be measured with a script: average sentence length and its spread, paragraph length, share of questions, person, most frequent distinctive words. Then describe what can't be: how it opens and ends, how it argues, what it finds funny, what it refuses to do. Quote a line as evidence for each trait.

Separate the habits of the writer from the habits of the genre. Offer to save the result as a new profile or merge chosen traits into an existing one. If the writing isn't mine, take the technique and not the phrases, and don't name the profile after a living person.

## list
Name, tone and audience for each profile, with the active one marked.

## switch <name>
Check that the profile exists, write its filename to `voices/.active`, and confirm with one sentence written in that voice.

## show [name]
The full profile, for the named voice or the active one.

## test [name]
Write one paragraph of about 100 words on an everyday subject, first with no profile and then with it. Put the second next to a real passage from the examples and say honestly where it still doesn't match. Propose changes to the profile, and new `pairs` from anything I correct.
