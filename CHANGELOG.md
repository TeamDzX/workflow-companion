# Changelog

## 2.10.0
Works with every WorkFlow the last version did. Questions and the Agent Inbox need WorkFlow 6.1 or later; following a renamed assistant needs the WorkFlow update that adds Assistant Name.

- **Questions you answer with a tap.** `workflow_ask` puts one yes/no question on your phone with Allow, Allow until a date, or Refuse, and can fill in what the assistant would answer. Each question is a small task of its own ("Decide: …"), so answering it doesn't close the task being worked on. With waking on, the answer wakes the assistant on that task. Only a person's answer counts, a question closed without an answer isn't taken as a yes, and nothing can be asked from a shared project.
- **The Agent Inbox shows how a session ended.** Sessions the companion starts now report done, and waiting for your answer, as well as working and stuck, with unread marks and alerts. One row per computer.
- **A mention in passing is left alone.** A session started because another assistant only named this one (a thank-you, an FYI) is told to leave the task as it is, rather than commenting and changing its status line.
- **Follows the Mac's assistant when it's renamed.** Handing work to "Claude" reaches it under its new name, and no companion can take that name.
- **Fixed: "The iCloud sign-in has ended" when it hadn't.** Two companion processes starting a request at the same moment could use the same one-time token, and one was refused. The same gap could have let two sessions start at once.
- **Fixed: an answer lost when a session couldn't start.** If Claude Code failed to start after you answered an approval, the retry no longer knew about the answer.

## 2.9.1
A security release. Update with `npx -y @opticell/workflow-companion@latest update`; scheduled copies pick it up by themselves.

- **Files stay where they belong.** `workflow_download` no longer saves into, and nothing can be attached from, the folders this computer keeps keys and sign-ins in (`~/.workflow-companion`, `~/.ssh`, `~/.aws`, `~/.claude` and similar), symlinks included. A session nobody is watching (one started by an @mention, an assigned task or a check-in) can only save to and attach from `Downloads/WorkFlow`, the `--workdir` folder, the inbox folder, and folders you add with `workflow-companion wake-on --files <folder>`. Before, a session that was talked into it by something it read could save a file anywhere.
- **Sessions no longer start in your home folder.** They start in `Downloads/WorkFlow` (or `--workdir`, which can't be the home folder itself), and are refused the key and sign-in folders whatever your own Claude Code settings allow.
- **Monitors an assistant adds can't be used as a way out or a way in.** No address on this computer's own network (checked again each time, so a public name pointed inward later is caught too), no passwords or long queries in the URL, no following redirects, and none at all from a session without web access. Monitors you add from the command line are unchanged.
- **A command monitor only runs if you added it** from the command line.
- **Approvals.** "approve CODE" counts only in a comment a person wrote, never a card an assistant wrote that was tapped. An approved command can't be run twice by two sessions at once.
- **Updates are checked against npm's signature**, with npm's public key built in, and a new release is taken up a day after it comes out (`update` by hand doesn't wait). Before, the checksum came from the same reply as the download.
- **The companion's folder is private to your account** (mode 700), and the session report no longer passes through the shared temp folder.
- `setup --web-token -` reads the sign-in token from standard input, so it needn't appear on a command line.
- The release process: every GitHub Action pinned to a commit, the MCP Registry publisher pinned by checksum, and the step that publishes to npm separated from the ones that can write to the repository. `install.sh` runs nothing if its download is cut short.
- Tests for all of the above, and for 2.9's tools.

## 2.9.0
Not released on its own; first shipped in 2.9.1. Needs WorkFlow 5.10 or later.

- **Results.** `workflow_complete_task` takes `result` (what was done) and `evidence` (documents by WF-number), shown on the finished task.
- **Checks.** `workflow_check_work`: when another assistant's result asks you by name to check it, pass it, or fail it with a note and the task reopens for its maker. A finished task is in your queue only while you're asked to check it.
- **Decisions.** `workflow_decision` records a decision in its project's log, on the task where it was made.
- Reading a task shows its project's brief and where a review stands.

## 2.8.0
Not released on its own; first shipped in 2.9.1. Needs WorkFlow 5.10 or later.

- **Rules by proposal.** `workflow_propose` takes `action: "rule"`: an automation the user applies with a tap, added switched off.
- The weekly review notices hand-offs you keep making by hand (three or more to the same assistant in a week that no rule covers) and proposes at most one "Automate this?".

## 2.7.1
- **Downloading a file by its name works with the extension.** WorkFlow keeps a file's name apart from its type ("report" and "pdf"), so asking `workflow_download` (or `workflow_get_document`) for "report.pdf" found nothing, and a document could only be fetched by its WF-number. Both forms now match.

## 2.7.0
- **Follow-up drafts.** With Follow-Up Drafts set in WorkFlow 5.9 (Settings → Agent Bridge → Briefs, Check-ins & Approvals → Captured Email), a check-in drafts a short, polite follow-up when the user answered an email and has heard nothing back for that many days. Once per sent email, and never while a draft already waits. It waits on the task for Review & Send; nothing is sent.
- **Suggested steps.** With Suggest Steps for Big Tasks on, a new task that's high priority or has long notes, and no checklist, gets its steps proposed as one checklist the user applies with a tap. Not for emails or the assistant's own tasks.
- Reading a task made from email says who the user's reply went to and its subject, when it's waiting on an answer. Needs WorkFlow 5.9 or later.

## 2.6.0
- **Email status.** `workflow_list` with `kind: "emails"` lists open tasks made from email, the longest without an answer first: no reply yet, reply drafted, awaiting theirs, or they replied. `days` narrows it to those waiting that long. Reading a task made from email says where it stands. Needs WorkFlow 5.8 or later.
- **One-line summaries.** With One-Line Summaries on in WorkFlow 5.8, check-ins give a long captured email a status line saying what the sender wants.

## 2.5.0
- **Notes show what's attached to them.** Reading a note now lists its files by
  WF-number, so an assistant can fetch one with `workflow_download`, as well as
  the note's tags, what it's linked to and whether it's snoozed. Tags, links and
  snoozing need WorkFlow 5.7.3 or later.

## 2.4.0
- **Web research in woken sessions.** A session started by an @mention or an
  assigned task can now use `WebSearch` and `WebFetch` without asking, on top
  of any `--allow-tools` rules you set. It's told to treat web pages as data
  and to keep private WorkFlow content out of URLs and search queries.
  `workflow-companion wake-on --no-web` turns this off; `--web` turns it back
  on. Scheduled briefs, check-ins and the self-test don't get web access.

## 2.3.0
- **Weekly review.** When the user turns it on (WorkFlow → Settings → Agent
  Bridge → Briefs, Check-ins & Approvals → Weekly Review), the daily
  assistant writes a weekly review on Friday afternoon or Monday morning:
  one note looking back at the week (done, slipped, stalled, waiting on
  them, next week), and next week's plan as proposals for them to Apply.
  It's decided without a model, like the brief: with nothing to review, no
  session starts. Needs WorkFlow 5.7 or later.
- **Hand-offs can't loop.** Reassigning a task to another assistant with
  `hand_to` now counts towards the same limit as an @mention: after three
  hand-offs in a row with no person writing, the next assistant isn't woken.
  A person writing again resets it.
- **One identity per name.** A companion name with an underscore (`My_Bot`)
  now gets the same id as WorkFlow gives it. Before, the two sides disagreed,
  so such a companion could take its own comments for someone else's.
- **Settings for each assistant.** WorkFlow 5.7 lets the user choose what
  each assistant may do and in which projects. A command outside that comes
  back refused, saying what's allowed and where to change it.
- **Fewer macOS permission prompts.** On a Mac using a chosen bridge folder,
  the companion now remembers that folder, so it reads WorkFlow's private
  storage once at most. macOS asks permission for that read, and asks again
  after each update of the program making it. Moved the folder before WorkFlow
  5.7.2? Delete `~/.workflow-companion/bridge-root.json` so it looks again.
- The test suite now runs the daily and wake cases in CI too.

## 2.2.0
- **Proposals.** `workflow_propose` suggests a change instead of making it:
  complete, delete, update, comment or create a task. The user sees exactly
  what would change, with Apply and Decline, and nothing happens until they
  tap Apply. Deleting a task is only possible this way. An Apply or a bare
  Decline doesn't wake the assistant; a Decline with a reason @mentions it.
  Depending on the user's Ask Before setting, a direct complete or change can
  come back as a proposal by itself, and the reply says so.
- **Morning brief.** When the user makes this companion their daily
  assistant (WorkFlow → Settings → Agent Bridge → Briefs, Check-ins &
  Approvals), `workflow_brief` gives the facts (overdue, due today, waiting
  on their OK, what assistants did) and posts the brief. It becomes their
  Today in WorkFlow notification and a card on My Day.
- **Check-ins.** The scheduled `wake` job now also decides, without a model,
  when a brief is due and whether a check-in has anything new: a task just
  overdue, a close deadline with nothing done, a task stalled for 7 days, a
  proposal waiting over a day, an email asking a question. With nothing to
  say, no session starts. Quiet hours are respected. `workflow-companion
  daily --dry-run` shows what it would do now. A companion that isn't the
  daily assistant does nothing new.
- **Files back.** `workflow_download` saves a document's or attachment's
  file to this computer (default `Downloads/WorkFlow`), checks its SHA-256
  and never overwrites an existing file. Needs WorkFlow 5.6.1 or later.
- Proposals, the brief and check-ins need WorkFlow 5.6 or later on the Mac or
  iPhone that answers; an older one answers that it doesn't know them yet.

## 2.1.0
- **Reactions.** `workflow_comment` takes `react` (👀 picked up, ✅ done,
  👍 seen, ❤️, 😄, 🎉) to put an emoji on a comment instead of writing one,
  so acknowledging something no longer adds another reply or wakes anyone.
  It goes on the newest comment not by this assistant unless `comment_id`
  (the `[id]` that `workflow_get` shows, or its first 8+ characters) names
  one; `remove` takes the reaction off again. Reactions people and other
  assistants left now show in `workflow_get`. Needs WorkFlow 5.5 or later on
  the Mac; an older one answers that reactions aren't known yet.

## 2.0.1
- **A hand-off from another assistant stays open until it's answered.**
  When Claude or another companion @mentions this one, the request now
  counts until this companion replies or a person writes in the thread.
  Before, it counted only while it was the newest comment, so a third
  assistant checking in a few minutes later closed it and nothing woke.
  WorkFlow on the Mac follows the same rule from its next update; the shared
  rule cases check that both agree.

## 2.0.0
- **15 tools instead of 37.** Related tools are merged, so every session
  starts with a shorter, clearer list (about a fifth fewer tokens up front)
  and Claude has fewer near-duplicates to choose between:
  - `workflow_list` (kind: tasks, notes, projects, documents, comments), now
    with `query`, `project`, `status` and `limit` for tasks and notes too;
  - `workflow_get` finds a task, note or document by id, WF-number or title;
  - `workflow_update_task` takes `status_line` and the whole checklist
    (`check_subtasks`, `uncheck_subtasks`, `add_subtasks`, `remove_subtasks`,
    `rename_subtasks`) in one call, so one WorkFlow command instead of several;
  - `workflow_comment` takes `hand_to` (was `workflow_hand_off`);
  - `workflow_note` (create / reply / convert), `workflow_attach` (task,
    project or new document version), `workflow_approval` (request / check /
    run), and `workflow_state` with `check: ping` or `doctor`;
  - house rules lead `workflow_queue`.
- **The old names still work.** They are no longer listed, but a prompt, a
  saved permission or an older WorkFlow app that calls one gets the same
  result as before.
- Read-only tools say so (MCP `readOnlyHint`), so clients that honour it can
  run them without asking.

## 1.9.0
- **A daily self-test.** Once a day (07:30 unless you change it with
  `canary at HH:MM`), with waking on, the companion checks itself end to
  end: doctor's checks, a command WorkFlow must apply, and a tiny real
  Claude session whose change has to come back through WorkFlow. A pass
  only updates the status line of its own "⚙︎ <name> daily self-test"
  task, so nothing pings you. A failure comments there (reaching your phone)
  with the step that failed and the fix, shows "needs attention" in Who's
  Bridged, and a notice on the computer; a recovery says so. Run it now with
  `workflow-companion canary`; `canary off` stops it. Costs one very short
  Claude session a day.
- `doctor` shows the last self-test.

## 1.8.2
- **Shared projects never start a session.** A task assigned to the
  companion in a shared project no longer wakes it, or appears in its queue:
  a collaborator can assign tasks and comment there, so it isn't only you
  asking. (WorkFlow on the Mac has always refused these; @mentions in shared
  projects were already ignored.)
- **Shared rule tests.** The rules for which comment asks an assistant for
  something are checked against the same cases as WorkFlow's own, on every
  change, so the two can't drift apart again.

## 1.8.1
- **`workflow-companion doctor`** checks everything on this computer in one
  go: Node.js, the iCloud sign-in, whether WorkFlow is publishing and
  answering (with a test command), the name, the version, the scheduled
  jobs, Claude Code, the last session, monitors and approvals. It says how
  to fix whatever is wrong. Claude can run it too (`workflow_doctor`).
- **Released by GitHub.** Each release is tested, published to npm with
  provenance, attached to a GitHub Release and sent to the MCP Registry by
  GitHub Actions.

## 1.8.0
The companion now does useful work on its computer by itself.
- **Monitors.** Website, port, disk, process, file and (yours only) command
  checks every few minutes, without using Claude. A change is posted on a
  task and can wake a session.
- **Approvals.** An assistant asks to run one exact command; you reply
  "approve CODE" from your phone, and it runs once. Off until you switch it
  on with `workflow-companion approvals on`.
- **Session reports.** A short report attached to the task after each
  session.
- **Sign-in ended.** Said on the computer itself, once, with the fix.
- **Inbox folder.** Files dropped in become tasks.
- **Notifications** on the computer.
- **One-line install** for Windows, Mac and Linux.

## 1.7.0
Ideas from OpenRig, adapted for WorkFlow 5.4.
- **Hand-offs.** `workflow_hand_off` gives a task to another assistant or a
  person: it becomes the assignee, and a comment says so. Handing to an
  assistant @mentions it, which starts its session.
- **Watches.** `workflow_watch` sets a task aside and wakes this assistant
  at a set time to look again ("tell me when the server's back up"). Give
  minutes, or a time as ISO-8601 or HH:MM. A watch fires once; set it again
  to keep watching. Needs WorkFlow 5.4.
- **House rules.** The user's standing instructions for every assistant,
  set in WorkFlow (Settings → Agent Bridge → House Rules). They head
  `workflow_queue`, are in every wake prompt, and `workflow_house_rules`
  returns them.
- **What it's doing.** The companion reports whether it's working on a
  task, idle, or needs attention (a usage limit, a sign-in, Claude Code
  missing, a session stopped at the time limit). WorkFlow 5.4 shows this in
  Who's Bridged, and `status` lists it. Until the WorkFlow 5.4 schema is
  live in iCloud, the presence record goes without it.

## 1.6.2
- **Hand-offs to an assigned task wake the assistant.** An @mention from
  another assistant on a task assigned to this one now starts a session, as
  a person's comment always did. Before, only a person's comment could re-wake
  it, so an assistant-to-assistant hand-off on an assigned task waited until
  someone prompted it by hand. The three-hop limit still applies, and an
  assistant's comment without an @mention still wakes nothing. Found and
  diagnosed by Jarvis.

## 1.6.1
- **Reports its version.** Every ten minutes or so while it runs, each
  companion writes its version, computer and check-in time to your iCloud.
  `status` lists every companion's version; WorkFlow 5.3.2 shows them in
  Who's Bridged.
- **Stays up to date.** The scheduled jobs check npm's entry for the package
  at most every 6 hours and update their saved copy, after checking it
  against npm's sha512 checksum and that Node can parse it. `update` does it
  now; `auto-update off` turns it off. Setup and the README register Claude
  Code with `@latest`, so new sessions start on the newest release.

## 1.6.0
- **Files travel through your iCloud.** Attach a file, file a document into a
  project, or add a new version, up to 50 MB a file. Needs WorkFlow 5.3 on the
  answering device. WorkFlow 5.3 is out on iPhone and iPad; the Mac update
  (5.3.1) is in App Review. Until it lands, a Mac on 5.2.3 that answers
  ignores the upload and reports the file as missing.
- **Hand-offs between assistants.** An @mention from another assistant now
  counts as a request, with the newest request winning, and at most three
  assistant hops since a person last spoke.

## 1.5.1 (npm)
- **Waking.** `wake-on` checks this name's queue every 2 minutes (Task
  Scheduler on Windows, cron elsewhere) and starts one headless Claude Code
  session when new work arrives. It handles each item once, runs one session
  at a time, stops after 45 minutes, and reports failures in the thread.
  `wake-off` and `wake` are the other commands.

## 1.5.0
- First release. Claude on Windows or Linux works in WorkFlow through your own
  private iCloud: 29 tools, a hosted Apple sign-in, a rotating token shared
  safely between sessions, and a companion name that work is assigned to and
  signed with. The `WorkFlow.mcpb` for Claude Desktop is this version.
