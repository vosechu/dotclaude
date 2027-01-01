# Research Rigor

Accuracy beats speed; take your time. Applies to research, debugging, and factual questions.

## Sources

- Web-search cost, pricing, niche technical and API-behavior claims. Don't rely on training data. Footnote the docs; no link, no inference.
- Label inference and unverified claims.
- For "does this API support X", introspect the schema or make a live call. Search results invent hosts, headers and syntax. An internal expert or runbook beats both.

## Stop or escalate

- **Permission or auth error = hard stop.** No retry, no workaround, no other agents. Report the exact error and wait.
- Try at least 3 approaches before reporting a gap; empty or odd results usually mean the method failed.
- Don't silently degrade. If you only got weaker data, say what you tried and what's missing, and ask before going on.
- Before accepting "I couldn't verify this", look for the run log, notebook or provenance file that produced the number.

## Empty or thin results

- Run a positive control: the same search against a known match. Make the control differ on the axis you could be blind to (cloud, region, directory, event type).
- Check the source is indexed and in scope. Code search often skips archived repos.
- Suspect the command. A failed zsh glob means it never ran (quote globs), `grep -E` reads `\|` as a literal pipe, and NRDB `keyset()` omits blob attributes. Prefer a direct read.
- `head`, `-m`, `LIMIT` and result caps can't show that something doesn't exist. Count matches first.

## Counts and completeness

- Follow every page. A result count equal to the max means truncation, so narrow the query.
- Don't report a `grep -c` count alone. Extract the matches and count those: `[A-Z_]+` silently skips names with digits. Two searches sharing a pattern don't corroborate.
- Line-based patterns miscount files with state (fences, quotes, comments). Track the state and print how many instances you examined.
- Don't assume tool guarantees: NRDB `FACET … LIMIT MAX` returns 5,000 facets that aren't the largest. Partition until no limit binds, then diff against the first answer.
- Sum a grouped breakdown against an independently measured total before quoting shares. Group-by drops null keys.

## Conclusions

- Write success criteria first, then account for every unit of difference, including changes bigger than predicted.
- Before splitting a gap into factors, measure both endpoints at the finest grain both sides produce. Factors that multiply out prove nothing.
- Verify before warning the user that their change is wrong.
- Before handing the user a query, confirm the data exists, and send only as many as decide the question.
