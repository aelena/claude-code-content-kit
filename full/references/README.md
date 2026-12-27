# References

This directory stores example content used for style guidance and few-shot prompting.

## How to Add References

### Manually
Drop any `.md` or `.txt` file into this directory. Then run `/reference add <filename>` to generate a style analysis.

### From a URL
```
/reference url https://example.com/article-you-admire
```
The command fetches the article, saves it here, and generates a style analysis.

### From a GitHub Repo
```
/reference repo https://github.com/user/blog-repo posts/*.md
```
Reads matching files from the repo and analyzes writing patterns across them.

## Linking to Voice Profiles

References can be linked to voice profiles. When writing commands run, they read linked references for style calibration.

Link your own writing. For someone else's, add the technique to the profile rather than the file, so the voice stays yours.

To link: use `/reference add <file>` and say yes when asked to link to a voice profile, or manually add the file path to the `examples:` list in your voice profile YAML.

## Files in This Directory

- `*-analysis.md` — Auto-generated style analysis (created by `/reference`)
- Everything else — Source content files
