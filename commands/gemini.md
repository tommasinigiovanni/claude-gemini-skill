---
allowed-tools:
  - Bash(gemini:*)
  - Bash(~/.claude/bin/gemini-clean:*)
  - Bash(rm /tmp/gemini-*:*)
  - Bash(pngpaste:*)
  - Glob
  - Grep
  - Edit
description: Launch Gemini 3.1 Pro for visual analysis, UI/UX, or research
---

Invoke Gemini 3.1 Pro for visual/multimodal tasks.

## Steps:

1. **Check for visual input:**
   - If user mentions screenshot/image/clipboard:
     ```bash
     TIMESTAMP=$(date +%s) && pngpaste /tmp/gemini-${TIMESTAMP}.png
     ```

2. **Gather context** from relevant project files

3. **Execute:**
   ```bash
   ~/.claude/bin/gemini-clean \
     --model gemini-3.1-pro-preview \
     -p "$(cat ~/.claude/gemini-prompt.md)

   PROJECT: [project name]
   CONTEXT: [relevant context]

   [If image:]
   IMAGE: @/tmp/gemini-xxx.png

   USER_REQUEST: [request]" \
     --output-format json
   ```

4. **Determine action:**
   - Apply directly if: "fix", "change", "update", "make"
   - Return analysis if: "review", "analyze", "suggest"

5. **Apply or return results**

6. **Cleanup temp files**

USER REQUEST: $*
