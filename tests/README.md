# Tests

This folder holds test cases for `claude plugin eval`: a prompt (`prompt.md`) and graders (`graders/*.md`) per case. The current cases check that the agent picks the right format, HTML5 web app or Showpad App v2.

```bash
tests/run-tests.sh                                  # every case, 3 runs each
tests/run-tests.sh --case 02-shared-html --runs 1   # one case, one run
```

The script runs the cases against the skills in this repo, not the version installed from the marketplace. Results and an HTML report go to `tests/results/`, which git ignores. To try the local skills by hand instead, run `claude --plugin-dir <path-to-this-repo>` after disabling the installed `showpad-apps` and `showpad-sdks` plugins.
