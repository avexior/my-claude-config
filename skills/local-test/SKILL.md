---
name: local-test
description: Test a module locally through its real API with curl, on the shared Docker Postgres and Redis. Use after writing or changing a module, or when the user asks to test one.
argument-hint: "the module to test"
---

# Local test

Run the real app against a fresh test database and check a module the way a client uses it. All test files live in one place and are committed, so the next change to the module updates and reruns them:

```
test/local/
├── test.env          fake values only
├── run.sh            run.sh <module>: prepares everything and runs the cases
├── lib.sh            curl and check helpers
└── <module>/
    ├── seed.sql      the rows this module's cases need
    ├── test.sh       the curl cases
    └── logic_test.*  only when needed (step 4)
```

Put no test files in the module folders. Leave tests that already exist where they are, and keep them passing.

## Shared services

Three containers serve every project: `postgres` (5432), `redis` (6379) and `minio` (9000, only for modules with files).

- **Postgres**: one database per project, `<project>_test`.
- **Redis**: an app that expects two instances (cache and queue) gets this one for both.
- **MinIO**: one bucket per project, `<project>-test`. It stands in for R2 and S3.

Start a container if it is stopped. Do not create another one, and do not use the project's own compose file for this. If a shared one is missing or cannot work (another major version, a missing extension), stop and ask.

## Safety

- Drop or recreate a database only when its name ends in `_test` and its host is localhost. Other databases in that container hold development data.
- Redis holds other projects' data. Delete only keys with this project's own prefixes (find them in the code), never `FLUSHALL` or `FLUSHDB`.
- `test.env` sets every variable listed in `.env.example`, the worker's too, secrets with made-up values. An app that loads `.env` by itself would otherwise fill a missing one with a real key.
- Turn off scheduled jobs that call outside services or change data the cases check.
- Never call a real SMS, payment, push, AI or storage service. Point it at a local stub, or skip the case and report it as not tested.

## Steps

1. Read `docs/api/<module>.md`, `docs/ai/modules/<module>.md` where they exist, and the changed code.
2. Write or update `seed.sql` and `test.sh`. Cover success, bad input, no token, wrong permission, a missing record, and each of the module's own rules. For money, coins or stock, also send the same request in parallel and again after it succeeded.
3. Take the expected values from the docs or the ticket, not from what the code returns. If neither says, ask.
4. Add a code test in the same folder only for a rule that curl cannot reach, such as a calculation with many edge cases.
5. If the project has no `run.sh` yet, write it, and copy [lib.sh](lib.sh) next to it. `run.sh` loads `test.env`, refuses a database that is not `*_test` on 127.0.0.1, recreates it, migrates, loads the seed, clears the project's Redis keys, starts the API on a free port and the worker if there is one, waits for the health route, runs `test.sh`, and stops what it started on every exit.
6. Run `test/local/run.sh <module>`. For each case check the status, the body, and for a write the rows in the database.
7. When a case fails, find the cause and fix the code. Change the case only when it contradicts the docs, and say so.
8. For money, coins, stock or permissions, prove that the cases can fail: break one rule in a temporary copy of the project, run them there, and delete the copy.
9. Check that no process you started is left. Leave the shared containers running.

`test.sh` uses `curl` and `jq`, prints one line per case and exits non-zero if any case failed. Keep it working in bash 3.2, the macOS version. Use `docker exec` for `psql` and `redis-cli`; they may not be installed on the host.

## Report

Give a table with the case, the expected result, the actual result and pass or fail. Below it, list what was not tested and why.
