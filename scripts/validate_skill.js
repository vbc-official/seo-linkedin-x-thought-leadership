#!/usr/bin/env node
"use strict";

const fs = require("fs");
const path = require("path");

const SKILL_SPEC = {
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
};

function buildTemplate() {
  const tpl = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    tpl[item.field] = "";
  }
  return tpl;
}

function validateInput(payload) {
  const present = [];
  const missing = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const val = payload[item.field];
    if (val === undefined || val === null || String(val).trim() === "") missing.push(item.field);
    else present.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const score = total > 0 ? Math.round((present.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missing.length === 0, readinessPercent: score, presentFields: present, missingFields: missing };
}

function main() {
  const args = process.argv.slice(2);
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const target = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(target, JSON.stringify(buildTemplate(), null, 2) + "\n", "utf8");
    console.log("Created template:", target);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const result = validateInput(JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")));
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  if (args.includes("--checklist")) {
    SKILL_SPEC.checklist.forEach((item, i) => console.log(`${i + 1}. [ ] ${item}`));
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    requiredFields: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (require.main === module) {
  main();
}

module.exports = { SKILL_SPEC, buildTemplate, validateInput };
