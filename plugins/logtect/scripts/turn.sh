#!/bin/sh
# Logtect: give each message its own work_id.
#
# Claude runs this when you send a message. The script makes a new random id
# and tells Claude to use it as the work_id of any Logtect change the message
# leads to, so History can show the changes of one message together. Claude
# also hands it the event with your message: the script discards it unread. It
# stores nothing, sends nothing and never blocks or approves anything. If it
# cannot make an id it answers nothing, and Claude groups the changes itself.
#
# Not the event's own prompt_id: messages sent while Claude is still working
# can share one, and their changes would then be one entry.

cat >/dev/null
# A version 4 UUID, which is what the server accepts as a work_id. One pipeline
# without variables or substitutions, which Claude's directory can read.
od -An -N16 -tx1 /dev/urandom 2>/dev/null | tr -cd '0-9a-f' | sed -nE \
  's/^(.{8})(.{4}).(.{3}).(.{3})(.{12})$/{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","additionalContext":"Logtect: the work_id for this message is \1-\2-4\3-a\4-\5. In every Logtect call for this message that accepts a work_id, pass it as work_id, starting with the first call. For this message it replaces the general rule to start with new_work_title, so leave new_work_title out. If a call fails because this work_id has lapsed, repeat it with new_work_title and use the work_id it returns for the rest of this message. If an earlier message is not finished yet, make the changes it still needs with the work_id given for that message, and use this one only for what this message asks for. The next message has its own work_id. Messages that change nothing in Logtect do not need it."}}/p'
exit 0
