FROM node:24-slim
RUN npm install -g --ignore-scripts batchdoc-mcp@0.1.3
CMD ["batchdoc-mcp", "mcp"]
