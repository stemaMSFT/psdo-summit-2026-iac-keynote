@export()
func replaceTokens(originalString string, tokens { *: string }) string =>
  reduce(
    items(tokens),
    originalString,
    (current, token) => replace(current, '$(${token.key})', token.value)
  )
