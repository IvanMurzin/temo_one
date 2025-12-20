# Agent Task Template (copy/paste)

## TASK
<One-sentence goal>

## CONTEXT
- Project: temo_one (Flutter virtual pet)
- Stack: flutter_bloc (Cubit), get_it+injectable, freezed/json_serializable, build_runner
- Hard rules: determinism (seed->pet), time via Clock, save compatibility via schemaVersion+migrations
- Follow .cursorrules strictly

## SCOPE
### Files to touch (explicit)
- <path1>
- <path2>

### Files NOT to touch
- Anything else outside the list above
- Generated files: **/*.g.dart, **/*.freezed.dart, **/*.config.dart

## REQUIREMENTS
- Keep diff small and focused
- No new dependencies unless explicitly justified
- Add/adjust unit tests for any pure logic change
- Do not break determinism or save compatibility

## DEFINITION OF DONE
- flutter pub get
- (if applicable) dart run build_runner build --delete-conflicting-outputs
- dart format --set-exit-if-changed .
- flutter analyze
- flutter test

## OUTPUT FORMAT (in your final response)
- Summary (3-6 bullets)
- Files changed (list)
- How to verify (commands)
- Notes: determinism/save/schema impact
