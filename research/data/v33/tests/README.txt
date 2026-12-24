# bdc tests at the v33 landing tree (land4gh, 2026-12-23T07:09:20Z); worktree = origin/claude/research 5636d4ccfe + the landing patch.
pytest_bdc.txt: python3 -m pytest -q -rs bdc/ with <repo>/dynamatic linked and build/frontend = cloud/fixtures/frontend (as a
  farm task has it): 145 passed, 0 skipped, rc 0. (Without build/frontend: 144 passed, 1 skipped -- test_slack.py:254 needs
  build/frontend/single_loop, a kernel v33 does not change.)
Step tests: bdc/test_prefetch.py (new, 10 cases) and bdc/test_exitmerge.py (emland's, 8 cases): 18 passed.
They can fail (negtest/, a scratch tree of 5636d4ccfe's bdc + kernels):
  - test_prefetch.py on the candidate's code (fe_prefetch.patch e91ca190, opt-in frontend.sh): 3 failed / 7 passed
    (test_csrc_without_directory: os.listdir('') FileNotFoundError; test_removed_knob[0] / [no]: FE_PREFETCH not refused).
  - mutants of the landed fe_prefetch.py (one refusal disabled each, on the candidate's frontend.sh, whose 2 knob cases
    fail anyway): drop "C0 >= N" 3 failed; drop "N < 1" 4 failed; drop "N > dk" 3 failed; none dropped 2 failed. So each
    refusal case fails when its refusal is gone.
  - test_exitmerge.py with v32's frontend.sh (5636d4ccfe) and v33's fe_exitmerge.py: 4 failed / 4 passed (the removed-knob
    refusals and both A110 fallback cases); with v33's frontend.sh: 18 / 18 with test_prefetch.py.
Re-run on the final tree (after the comment-only edits, 08:28Z): pytest bdc/ 145 passed in 73 s, rc 0; the two step files
18 passed; checks/v33check_neg.sh f44179b926 (the landing head) prints exactly checks/v33check_neg.txt.
