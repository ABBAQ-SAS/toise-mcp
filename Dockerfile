# Remote MCP server: this image bridges stdio to the hosted endpoint for introspection.
FROM node:22-alpine
RUN npm install -g mcp-remote@0.1.29
ENTRYPOINT ["mcp-remote", "https://mcp.toiseai.com/mcp"]
