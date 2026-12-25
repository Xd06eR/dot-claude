#!/bin/bash
# PreToolUse(Agent) guardrail: Agent tool calls carrying agent_id are denied.
# Every subagent prompt from the main agent must be authored after loading the
# agent-dispatch skill in an earlier assistant turn; the skill carries the
# prompt contract.
# Scans the session transcript, via transcript_path in the hook input, since
# the last compact summary (isCompactSummary: true). /clear starts a fresh
# transcript. Compaction re-attaches invoked skills budget-capped (first
# 5,000 tokens each, most recent first, older skills droppable), so the
# re-attached contract is not trusted: only a compact summary resets the
# horizon, and ordinary user turns do not force a re-invoke.
# The current Agent tool_use_id must resolve to a message.id that differs
# from the Skill(agent-dispatch) message.id, so emitting Skill and Agent
# in the same turn blocks instead of passing on the just-written Skill line.
# Greps raw JSON: no jq/sed (embedded quotes truncate captures). The invoke
# match needs tool name and skill name on one transcript line, so mentioning
# the skill in a prompt does not pass.
# Accepted residuals for dispatches from the main agent: form not content (an
# earlier invoke passes regardless of prompt quality), fail-open when the
# transcript or current Agent message ID cannot be read, one hook invocation
# per Agent tool call.
INPUT=$(cat)
CALLER_AGENT_ID=$(echo "$INPUT" | grep -oE '"agent_id": ?"[^"]*"' | head -1 | cut -d'"' -f4)
SAME_TURN=0
if [ -z "$CALLER_AGENT_ID" ]; then
  TRANSCRIPT=$(echo "$INPUT" | grep -oE '"transcript_path": ?"[^"]*"' | head -1 | cut -d'"' -f4 | tr -s '\\' | tr '\\' '/')
  if [ -z "$TRANSCRIPT" ] || [ ! -f "$TRANSCRIPT" ]; then
    echo "NOTE: agent-dispatch gate skipped (transcript unavailable)." >&2
    exit 0
  fi
  TOOL_USE_ID=$(echo "$INPUT" | grep -oE '"tool_use_id": ?"[^"]*"' | head -1 | cut -d'"' -f4)
  AGENTLINE=$(grep -nE "\"id\": ?\"$TOOL_USE_ID\".*\"name\": ?\"Agent\"" "$TRANSCRIPT" | tail -1)
  AGENTLINENO=${AGENTLINE%%:*}
  AGENTMSGID=$(echo "$AGENTLINE" | grep -oE '"message": ?\{"id": ?"[^"]*"' | head -1 | cut -d'"' -f6)
  if [ -z "$TOOL_USE_ID" ] || [ -z "$AGENTMSGID" ]; then
    echo "NOTE: agent-dispatch gate skipped (current Agent message ID unavailable)." >&2
    exit 0
  fi
  LASTCOMPACT=$(grep -nE '"isCompactSummary": ?true' "$TRANSCRIPT" | tail -1 | cut -d: -f1)
  if [ -z "$LASTCOMPACT" ]; then
    LASTCOMPACT=1
  fi
  for SKILLINENO in $(grep -nE '"name": ?"Skill".*"skill": ?"agent-dispatch"' "$TRANSCRIPT" | cut -d: -f1); do
    if [ "$SKILLINENO" -le "$AGENTLINENO" ] && [ "$SKILLINENO" -ge "$LASTCOMPACT" ]; then
      SKILLMSGID=$(tail -n +"$SKILLINENO" "$TRANSCRIPT" | head -1 | grep -oE '"message": ?\{"id": ?"[^"]*"' | head -1 | cut -d'"' -f6)
      if [ -z "$SKILLMSGID" ]; then
        continue
      fi
      if [ "$SKILLMSGID" != "$AGENTMSGID" ]; then
        exit 0
      fi
      SAME_TURN=1
    fi
  done
fi
if [ -n "$CALLER_AGENT_ID" ]; then
  # Keep the text after BLOCKED: identical to Execution boundary in
  # ../skills/agent-dispatch/SKILL.md (Core template).
  echo "BLOCKED: Only the main agent can dispatch subagents. Return work that outgrows one context to the main agent as a split proposal." >&2
elif [ "$SAME_TURN" -eq 1 ]; then
  echo "BLOCKED: Skill(agent-dispatch) and Agent were called in the same turn, so this prompt was written before the skill loaded. The skill is now loaded. Rewrite the prompt from its contract before calling Agent again." >&2
else
  echo "BLOCKED: The agent-dispatch skill is not loaded in this context. Invoke Skill(agent-dispatch) in its own turn, then write the Agent prompt from its contract." >&2
fi
exit 2
