# Grade Analysis & Student Comments · GradeNote

Grade analysis and student comments: import a class score sheet, get averages, pass rates, score bands and progress, and draft an end-of-term comment for each student from your keywords. Stats stay local; your model never sees names.

## MCP configuration

```json
{
  "mcpServers": {
    "gradenote": {
      "command": "npx",
      "args": ["-y", "grade-analysis-student-comments-gradenote-mcp@latest", "mcp"]
    }
  }
}
```

Node.js 24 or newer is required. The server runs on this computer and does not upload the files it reads.
