#!/bin/bash
# Fetches the MCP Registry's publisher: one named version, checked against the
# checksum recorded here, so a changed download is refused, not run.
# To move to a newer one: change both lines, from
#   https://github.com/modelcontextprotocol/registry/releases
set -euo pipefail
VERSION="v1.8.21"
SHA256="ca2e5b24e8fc2718be4bb58ab086b39b7d60c79840c24b2057bc3f36d6ab2a59"
curl -fsSL -o mcp-publisher.tar.gz "https://github.com/modelcontextprotocol/registry/releases/download/$VERSION/mcp-publisher_linux_amd64.tar.gz"
echo "$SHA256  mcp-publisher.tar.gz" | sha256sum -c -
tar xzf mcp-publisher.tar.gz mcp-publisher
rm mcp-publisher.tar.gz
