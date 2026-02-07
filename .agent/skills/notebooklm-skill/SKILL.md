---
name: notebooklm-skill
description: Leverages NotebookLM for deep research, content creation, and analysis. Use when the user asks to research a topic, create educational content, analyze documents, or generate summaries/briefings.
---

# NotebookLM Skill

## When to Use This Skill

- User wants to perform deep research on a topic
- User needs to create educational content (courses, study guides, quizzes)
- User wants to repurpose content (blog to video script, research to podcast)
- User needs business intelligence (competitor analysis, onboarding, proposals)
- User asks for document analysis or summarization using NotebookLM capabilities

## Workflow

- [ ] Identify the user's goal (Research, Content Creation, Analysis, etc.)
- [ ] Gather sources (URLs, PDFs, documents)
- [ ] Use `notebooklm-mcp-server` tools to create/query notebooks
- [ ] Process the output into the desired format (Markdown, JSON, etc.)

## Instructions

### 1. Research & Analysis

To research a topic:

1.  Create a notebook for the topic.
2.  Add sources (URLs, text content).
3.  Query the notebook for summaries, specific insights, or comparisons.

### 2. Content Creation

To create content (e.g., a course or blog post):

1.  Use `research_start` (if available via other skills) or gather existing materials.
2.  Add materials to a NotebookLM notebook.
3.  Query the notebook to generate outlines, scripts, or full content drafts based on the source material.

### 3. Business Intelligence

For competitor analysis or efficient onboarding:

1.  Input competitor URLs or internal docs.
2.  Ask specific questions to extract data points (e.g., "Compare pricing models", "Summarize key features").
3.  Compile results into a structured format (tables, reports).

## Tools

This skill relies on the `notebooklm-mcp-server` installation. Ensure the server is running and authenticated.

- `notebooklm-mcp-auth`: Authenticate with Google.
- `notebooklm-mcp-server`: The MCP server providing tool access.
