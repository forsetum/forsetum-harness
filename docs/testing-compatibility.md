# Testing Compatibility

The public package includes 27 modules in English and Indonesian and one
self-contained skill runtime. Run its smoke gate from any working directory:

```bash
bash /path/to/forsetum-harness/scripts/test-compatibility.sh
```

On Windows PowerShell 5.1 or PowerShell 7:

```powershell
& C:\path\to\forsetum-harness\scripts\test-compatibility.ps1
```

The gate checks exact module inventory, complete metadata fields, runtime
parity, and all 54 language/module combinations with actual initializer and
directory bundler executions. It also checks installed handoff cancellation,
complete inventory approvals, inventoried reviewed merge results, file-level
backup and partial rollback, readiness status evidence, and rejection of
incomplete approval without changing the
target. All targets are isolated temporary fixtures, including paths with
spaces.

GitHub Actions runs the four supported environments: Ubuntu Bash, Windows Git
Bash, Windows PowerShell 5.1, and Windows PowerShell 7. macOS is outside the
supported product scope. The workflow requires all four jobs to pass and
uploads OS/shell versions, commit IDs, and logs even after a failure. Pull
request source CI also checks that CLI/skill changes update their
required documentation, that template paths change in both languages, and that
readiness and workflow fixtures pass. Source-maintainer CI additionally checks
exporter private boundaries; the public package tests itself without depending
on that private exporter.

A passing job proves the covered checks on its recorded OS/shell version.
Windows Server runner evidence does not establish Windows desktop 10/11
compatibility. These deterministic fixtures do not establish conversational
agent approval UX or guarantee behavior across untested agent configurations.

## Discovery and persona flow evidence

On 2026-12-10, the source skill contract, bilingual persona catalog, public
package mapping, readiness fixtures, and installed-package cancellation path
were checked locally. Bash template validation passed across both 27-module
catalogs. The Windows PowerShell 5.1 CI job remains the platform evidence for
that shell. PowerShell 7.6.9 on Linux passed the local 54 language/module
initializer and bundler cases.

These checks prove packaged persona references are present and readiness
records are parsed as specified. A live conversational agent comparison for
the three discovery briefs was not completed because no local model service was
available. Token savings and whether agents consistently follow persona
selection therefore remain to be measured in a runtime pilot.
