FROM node:24-alpine

WORKDIR /app

RUN npm install -g grade-analysis-student-comments-gradenote-mcp@latest

ENTRYPOINT ["gradenote", "mcp"]
