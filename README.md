# stryker-abap example

Mutation testing of ABAP classes with [stryker-abap](https://github.com/tobiashofmann/stryker-abap): it changes the ABAP code in
small ways (`>` to `>=`, a statement removed, a literal emptied) and runs the ABAP Unit tests against every change. A
change that no test notices, a _surviving mutant_, shows a gap in the tests or code that does not matter.

`src/` holds 26 small classes in abapGit format, one per ABAP statement or expression (`IF`, `LOOP`, `READ TABLE`,
`TRY`, `COND`, …), each with local test classes. Everything runs on Node.js.

## Run it

Requires Node.js 24 or later.

```sh
npm ci
npx stryker-abap run
```

**Result**

338 mutants, score 98.5 %, 5 survived. The console shows a table per file and per mutator. The report with the ABAP source and its mutants is `reports/mutation/mutation.html`. The report of the latest run on `main` is [online](https://tobiashofmann.github.io/stryker-abap-example/).

**Configuration**

The configuration is [`stryker.config.mjs`](stryker.config.mjs):

```js
import { defineAbapConfig } from '@abap/stryker-config';

export default defineAbapConfig({
  reporters: ['abap-html', 'abap-json', 'abap-clear-text', 'progress'],
  abap: { sourceDirs: ['src'] },
});
```

## Mutant survivors

Look at the survivors.

```sh
npx stryker-abap survivors           # each surviving mutant: change, place, covering tests
npx stryker-abap explain 3045e4c0385f
```

[`examples/weak-test.md`](examples/weak-test.md) shows step by step how surviving mutants reveal a weak test and how better test values kill them.

## AI skill

Let a coding assistant analyse the findings. The skill `abap-survivor-analysis` decides per surviving mutant whether it can be killed and how: by a sharper test, by changing the code, or, when the mutant cannot change the behavior (equivalent), by a `Stryker disable` comment.

It writes `reports/mutation/survivor-analysis.md` and does not change code unless asked.

This repository has the skill in [`.claude/skills/`](.claude/skills/abap-survivor-analysis). In your own project:

```sh
npx stryker-abap install-skill                                    # from the installed package
npx skills add tobiashofmann/stryker-abap --skill abap-survivor-analysis   # from GitHub
```

Then ask the assistant, e.g. "analyse the surviving mutants". The result for this repository is in [`examples/survivor-analysis.md`](examples/survivor-analysis.md):

4 equivalent mutants, 1 code simplification. With these changes applied the score is 100 %.

## Add your own example

1. Create `src/zcl_stmt_<name>.clas.abap` with one small class per statement or expression. Two `"!` lines above `CLASS` say what the class shows and which test checks which boundary.
2. Create `src/zcl_stmt_<name>.clas.testclasses.abap` with the test class `ltc_stmt_<name>`. `setup` creates the object under test as `mo_cut`; each test method checks one behavior, and its name says which.
3. Write 2 to 5 tests, a few more if the class has several methods. For each comparison, test the last value before the boundary and the first one after it ([why](examples/weak-test.md)); add the empty table or text where it matters.
4. Run `npx stryker-abap run` and `npx stryker-abap survivors`. Every new survivor needs a sharper test, simpler code or, if it is equivalent, a reason.

[`zcl_stmt_logic`](src/zcl_stmt_logic.clas.abap) and its
[tests](src/zcl_stmt_logic.clas.testclasses.abap) are a good template.

## GitHub CI pipeline

[`.github/workflows/mutation.yml`](.github/workflows/mutation.yml) runs the mutation test on every push and pull request, lists the survivors in the log and uploads `reports/mutation/` as artifact `mutation-report`.

On every push to `main` it also publishes the HTML report to [GitHub Pages](https://tobiashofmann.github.io/stryker-abap-example/). This needs one setting in the repository:
Settings > Pages > Source: "GitHub Actions".

## Dependencies

The stryker-abap packages come from npm, pinned to an exact version in `package.json`. To update them:

```sh
npm i -D -E @abap/stryker-cli@latest @abap/stryker-config@latest
```

## License

[Apache License 2.0](LICENSE), like stryker-abap.
