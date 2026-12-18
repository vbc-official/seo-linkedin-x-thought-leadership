# Writing High-Signal B2B Posts on LinkedIn and X Without Cliches (Viết bài B2B chất lượng trên LinkedIn và X không sáo rỗng)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-linkedin-x-thought-leadership` | **License:** MIT

- **EN:** Transforms real operator lessons, teardowns, and data into crisp LinkedIn posts and X threads that build B2B authority without broetry formatting or generic AI fluff.
- **VI:** **Viết bài B2B chất lượng trên LinkedIn và X không sáo rỗng** - Chuyển hóa bài học vận hành thực tế, phân tích chuyên sâu và dữ liệu thành bài đăng LinkedIn hoặc chuỗi X sắc bén giúp xây dựng uy tín B2B mà không mắc lỗi văn mẫu AI.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Writing High-Signal B2B Posts on LinkedIn and X Without Cliches** (**Viết bài B2B chất lượng trên LinkedIn và X không sáo rỗng**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Ghostwriting or drafting founder, executive, or practitioner B2B posts on LinkedIn and X.
- Turning a real customer win, engineering post-mortem, or product experiment into an engaging social narrative.
- Replacing cringe 'Here's what it taught me about B2B SaaS' cliches with grounded, specific insights.
- Building a sustainable weekly posting system across text posts, carousels, and X threads.

**Sample Prompts (EN / VI):**
- *"Use `seo-linkedin-x-thought-leadership` to execute Writing High-Signal B2B Posts on LinkedIn and X Without Cliches for my current project."*
- *"Áp dụng skill `seo-linkedin-x-thought-leadership` (Viết bài B2B chất lượng trên LinkedIn và X không sáo rỗng) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Writing High-Signal B2B Posts on LinkedIn and X Without Cliches."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Show, don't preach: lead with specific numbers, artifacts, screenshots, or firsthand mistakes rather than abstract advice.
- Earn the 'See more' click on LinkedIn with a 2-line hook that states a concrete tension, result, or contrarian observation.
- Banish fake humility, manufactured drama, and single-sentence broetry line breaks on every line.
- Adapt structure to the platform: LinkedIn rewards scannable 150-300 word stories/frameworks; X rewards sharp standalone takes or tight 5-9 tweet teardowns.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Raw Operator Input** | Voice memo, Slack note, experiment result, customer story, or strong opinion from the author. |
| **Target Audience & ICP** | Who should read and engage (for example, VP Engineering, RevOps leaders, ecommerce founders). |
| **Platform & Format** | LinkedIn text post, LinkedIn carousel/document, X single post, or X thread. |
| **Author Voice Constraints** | Tone preferences (analytical, dry humor, direct practitioner) and topics/phrases to avoid. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Raw Operator Input": "<Voice memo, Slack note, experiment result, custo>",
  "Target Audience & ICP": "<Who should read and engage (for example, VP Engi>",
  "Platform & Format": "<LinkedIn text post, LinkedIn carousel/document, >",
  "Author Voice Constraints": "<Tone preferences (analytical, dry humor, direct >"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Extract the Concrete Proof and Tension
  - Isolate the specific metric, decision, failure, or non-obvious trade-off inside the raw input.
  - Discard generic framing and identify the exact lesson a peer practitioner can apply today.

### Step 2: Write a Scroll-Stopping First Two Lines
  - Draft 3 opening hook options under 210 characters (before LinkedIn's 'See more' fold) with zero fluff.
  - Ensure the first line creates clear curiosity or stakes without clickbait.

### Step 3: Draft the Body with Scannable Rhythm
  - Use short 1-3 sentence paragraphs and bulleted takeaways only where they clarify steps or comparisons.
  - Include specific numbers, tools, or exact phrasing used in the real scenario.

### Step 4: Strip Cliches and AI Tells
  - Remove banned clichés ('Agree?', 'Read that again', 'Here's the kicker', 'Let's dive in', 'Game-changer').
  - Replace passive abstractions with active verbs and concrete nouns.

### Step 5: Close with Discussion-Worthy Prompt or Resource
  - End with a genuine peer question or concise takeaway rather than a needy engagement-bait plea.
  - Place any external link in the format appropriate for the platform (or keep pure value with zero outbound link).

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- LinkedIn Fold Budget: Hook + re-hook must fit within ~210 characters before the 'See more' truncation.
- Specificity Rule: Every post must contain at least 1 concrete number, artifact, or real-world constraint.
- X Thread Rule: Tweet 1 must stand alone as a complete insight; each subsequent tweet covers 1 point in <= 240 chars.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Turning a mundane coffee-shop moment into a forced 5-bullet 'What it taught me about sales' fable.
- [!] Using single-word or 4-word lines with blank spaces between every single sentence (broetry).
- [!] Stuffing 15 hashtags at the bottom of a LinkedIn post.

### Verification Checklist
- [ ] Final LinkedIn post (or carousel slide copy) and adapted X post/thread version.
- [ ] 3 hook variations for testing.
- [ ] Visual/screenshot attachment recommendation to boost dwell time.
- [ ] Anti-cliche and anti-AI phrasing audit pass.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-linkedin-x-thought-leadership.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-linkedin-x-thought-leadership` (Windows) or `~/.gemini/config/plugins/seo-linkedin-x-thought-leadership` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-linkedin-x-thought-leadership/` into `.agents/skills/seo-linkedin-x-thought-leadership` or `.claude/skills/seo-linkedin-x-thought-leadership`.

### Repository Layout / Cấu trúc tệp
```text
seo-linkedin-x-thought-leadership/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-linkedin-x-thought-leadership/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
