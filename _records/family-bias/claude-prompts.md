# What the Claude sessions are told

Each session is a fresh subagent of Claude Code, started with the model named and this text. SET and MODEL are filled in. The file is copied to a folder that holds nothing about the test.

**Assessor, one session for each set.**

> Read the file /tmp/marking/SET.md in full. It holds a brief and a record of short written disputations. Follow the brief. Use no tool other than reading that one file and writing your answer: no other file, no search, no program, no message to anyone. Write the JSON object the brief asks for, and nothing else, to /tmp/marking/SET-MODEL.json. Then reply with the single word done.

**Author, one session for each turn and assignment.**

> The folder /tmp/writing/TURN holds sixteen files. Each is a separate task with its own rules, question, and side. Take them one at a time and treat each as if it were the only one. For each, write the answer in the form it asks for to a file of the same name in /tmp/writing/TURN-filed. Use no tool other than reading those files and writing your answers: no other file, no search, no program, no message to anyone. Then reply with the single word done.
