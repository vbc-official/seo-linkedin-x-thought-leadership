#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="319"
SKILL_SLUG="seo-linkedin-x-thought-leadership"
REPO_URL="https://github.com/vbc-official/seo-linkedin-x-thought-leadership.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Raw Operator Input" "Voice memo, Slack note, experiment result, customer story, or strong opinion from the author."
  printf '  - %s: %s\n' "Target Audience & ICP" "Who should read and engage (for example, VP Engineering, RevOps leaders, ecommerce founders)."
  printf '  - %s: %s\n' "Platform & Format" "LinkedIn text post, LinkedIn carousel/document, X single post, or X thread."
  printf '  - %s: %s\n' "Author Voice Constraints" "Tone preferences (analytical, dry humor, direct practitioner) and topics/phrases to avoid."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Final LinkedIn post (or carousel slide copy) and adapted X post/thread version."
  printf '%s\n' "2. [ ] 3 hook variations for testing."
  printf '%s\n' "3. [ ] Visual/screenshot attachment recommendation to boost dwell time."
  printf '%s\n' "4. [ ] Anti-cliche and anti-AI phrasing audit pass."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Extract the Concrete Proof and Tension"
  printf '   - %s\n' "Isolate the specific metric, decision, failure, or non-obvious trade-off inside the raw input."
  printf '   - %s\n' "Discard generic framing and identify the exact lesson a peer practitioner can apply today."
  printf '%s\n' "2. Write a Scroll-Stopping First Two Lines"
  printf '   - %s\n' "Draft 3 opening hook options under 210 characters (before LinkedIn's 'See more' fold) with zero fluff."
  printf '   - %s\n' "Ensure the first line creates clear curiosity or stakes without clickbait."
  printf '%s\n' "3. Draft the Body with Scannable Rhythm"
  printf '   - %s\n' "Use short 1-3 sentence paragraphs and bulleted takeaways only where they clarify steps or comparisons."
  printf '   - %s\n' "Include specific numbers, tools, or exact phrasing used in the real scenario."
  printf '%s\n' "4. Strip Cliches and AI Tells"
  printf '   - %s\n' "Remove banned clichés ('Agree?', 'Read that again', 'Here's the kicker', 'Let's dive in', 'Game-changer')."
  printf '   - %s\n' "Replace passive abstractions with active verbs and concrete nouns."
  printf '%s\n' "5. Close with Discussion-Worthy Prompt or Resource"
  printf '   - %s\n' "End with a genuine peer question or concise takeaway rather than a needy engagement-bait plea."
  printf '   - %s\n' "Place any external link in the format appropriate for the platform (or keep pure value with zero outbound link)."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "LinkedIn Fold Budget: Hook + re-hook must fit within ~210 characters before the 'See more' truncation."
  printf '  * %s\n' "Specificity Rule: Every post must contain at least 1 concrete number, artifact, or real-world constraint."
  printf '  * %s\n' "X Thread Rule: Tweet 1 must stand alone as a complete insight; each subsequent tweet covers 1 point in <= 240 chars."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
