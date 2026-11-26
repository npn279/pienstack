# Test-first exceptions

Read this when a slice is one of the changes below. Name the exception in the report and verify
this way instead:

- **Configuration or wiring only**: run the real entry point (the "Run the app" steps in the
  project facts when they exist) and show the changed behavior.
- **Schema migrations**: run the migration and the tests the facts require against a disposable
  database; run it twice to show it is idempotent, and run the rollback when one exists.
- **A throwaway spike or experiment**: delete it, or rebuild it test-first before it stays.
- **Visual-only UI changes**: check the rendered result (a screenshot or the driven page), at the
  sizes and themes the project supports.
