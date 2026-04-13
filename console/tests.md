# Bicep Console Tests

## String Functions

toUpper('6,7,8, bicep is great')

replace('I love ARM templates!', 'ARM templates', 'Bicep')

## Array / Object

var pets = [
    {
        name: 'Rex'
        animal: 'dog'
        age: '10'
    }
    {
        name: 'Robert'
        animal: 'cat'
        age: '5'
    }
    {
        name: 'Tweety'
        animal: 'bird'
        age: '1'
    }
]

pets[0]

## Ternary Operator

var environment string = 'prod'

environment == 'prod' ? 'yes' : 'no'

## UDF

func getPetGreeting(name string, animal string) string => 'Hello, I am ${name} the ${animal}!'

getPetGreeting(pets[0].name,pets[0].animal)

## replaceTokens UDF

// Basic: replace multiple tokens
func replaceTokens(originalString string, tokens { *: string }) string =>
  reduce(items(tokens), originalString, (current, token) => replace(current, '$(${token.key})', token.value))

replaceTokens('https://$(host)/api/$(version)/$(resource)', {
  host: 'myapp.azurewebsites.net'
  version: 'v2'
  resource: 'users'
})
// → 'https://myapp.azurewebsites.net/api/v2/users'

// Extra key not in string — silently ignored
replaceTokens('Hello $(name)!', {
  name: 'Stephanie'
  unused: 'ignored'
})
// → 'Hello Stephanie!'

// No tokens match — string returned unchanged
replaceTokens('no tokens here', {
  host: 'example.com'
})
// → 'no tokens here'

// Single token used twice
replaceTokens('$(env)-storage-$(env)', {
  env: 'prod'
})
// → 'prod-storage-prod'