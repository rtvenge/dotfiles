#!/bin/sh
# Claude Code headersHelper for GitHub's MCP server: reuse the gh login token.
token=$(/opt/homebrew/bin/gh auth token) || exit 1
printf '{"Authorization":"Bearer %s"}\n' "$token"
