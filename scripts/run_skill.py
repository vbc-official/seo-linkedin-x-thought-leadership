#!/usr/bin/env python3
"""Python runner and input validator for seo-linkedin-x-thought-leadership."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "319",
  "slug": "seo-linkedin-x-thought-leadership",
  "title": "Writing High-Signal B2B Posts on LinkedIn and X Without Cliches",
  "description": "Transforms real operator lessons, teardowns, and data into crisp LinkedIn posts and X threads that build B2B authority without broetry formatting or generic AI fluff.",
  "category": "SEO, Content & Copywriting",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Raw Operator Input",
      "detail": "Voice memo, Slack note, experiment result, customer story, or strong opinion from the author."
    },
    {
      "field": "Target Audience & ICP",
      "detail": "Who should read and engage (for example, VP Engineering, RevOps leaders, ecommerce founders)."
    },
    {
      "field": "Platform & Format",
      "detail": "LinkedIn text post, LinkedIn carousel/document, X single post, or X thread."
    },
    {
      "field": "Author Voice Constraints",
      "detail": "Tone preferences (analytical, dry humor, direct practitioner) and topics/phrases to avoid."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Extract the Concrete Proof and Tension",
      "actions": [
        "Isolate the specific metric, decision, failure, or non-obvious trade-off inside the raw input.",
        "Discard generic framing and identify the exact lesson a peer practitioner can apply today."
      ]
    },
    {
      "stepTitle": "Write a Scroll-Stopping First Two Lines",
      "actions": [
        "Draft 3 opening hook options under 210 characters (before LinkedIn's 'See more' fold) with zero fluff.",
        "Ensure the first line creates clear curiosity or stakes without clickbait."
      ]
    },
    {
      "stepTitle": "Draft the Body with Scannable Rhythm",
      "actions": [
        "Use short 1-3 sentence paragraphs and bulleted takeaways only where they clarify steps or comparisons.",
        "Include specific numbers, tools, or exact phrasing used in the real scenario."
      ]
    },
    {
      "stepTitle": "Strip Cliches and AI Tells",
      "actions": [
        "Remove banned clichés ('Agree?', 'Read that again', 'Here's the kicker', 'Let's dive in', 'Game-changer').",
        "Replace passive abstractions with active verbs and concrete nouns."
      ]
    },
    {
      "stepTitle": "Close with Discussion-Worthy Prompt or Resource",
      "actions": [
        "End with a genuine peer question or concise takeaway rather than a needy engagement-bait plea.",
        "Place any external link in the format appropriate for the platform (or keep pure value with zero outbound link)."
      ]
    }
  ],
  "rules": [
    "LinkedIn Fold Budget: Hook + re-hook must fit within ~210 characters before the 'See more' truncation.",
    "Specificity Rule: Every post must contain at least 1 concrete number, artifact, or real-world constraint.",
    "X Thread Rule: Tweet 1 must stand alone as a complete insight; each subsequent tweet covers 1 point in <= 240 chars."
  ],
  "pitfalls": [
    "Turning a mundane coffee-shop moment into a forced 5-bullet 'What it taught me about sales' fable.",
    "Using single-word or 4-word lines with blank spaces between every single sentence (broetry).",
    "Stuffing 15 hashtags at the bottom of a LinkedIn post."
  ],
  "checklist": [
    "Final LinkedIn post (or carousel slide copy) and adapted X post/thread version.",
    "3 hook variations for testing.",
    "Visual/screenshot attachment recommendation to boost dwell time.",
    "Anti-cliche and anti-AI phrasing audit pass."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
