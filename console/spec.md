# replaceTokens — Bicep UDF Spec

## Overview

Create the following Bicep user-defined function (UDF) that replaces `$(key)` tokens in a string using a key-value map.

## Function

### `replaceTokens(originalString, tokens)` (exported)

Replaces all `$(key)` tokens in `originalString` with values from `tokens`.

| Parameter | Type | Description |
|---|---|---|
| `originalString` | `string` | The input string containing `$(key)` tokens |
| `tokens` | `{ *: string }` | An object mapping token keys to replacement values |

**Returns:** `string` — the input with all matching tokens replaced.

**Behavior:**
- token format is `$(key)` where `key` matches a property name in the `tokens` object.
- If a key in `tokens` has no matching `$(key)` in `originalString`, it is silently ignored.

## Usage Example

### Replace multiple tokens

```bicep
var template = 'https://$(host)/api/$(version)/$(resource)'
var result = replaceTokens(template, {
  host: 'myapp.azurewebsites.net'
  version: 'v2'
  resource: 'users'
})
// → 'https://myapp.azurewebsites.net/api/v2/users'