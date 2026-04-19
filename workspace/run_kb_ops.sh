#!/bin/bash
cd /home/gem/workspace/agent/workspace
export KB_ROOT=/home/gem/workspace/agent/workspace
exec python3 /home/gem/.openclaw/workspace/skills/knowledge-kb/scripts/knowledge_ops.py "$@"
