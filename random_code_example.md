# Random Code Example

Here's a sample Markdown file with syntax-highlighted code blocks.

## Python Code

```python
def fibonacci(n):
    """Generate Fibonacci sequence up to n terms."""
    a, b = 0, 1
    sequence = []
    for _ in range(n):
        sequence.append(a)
        a, b = b, a + b
    return sequence

# Example usage
result = fibonacci(10)
print(result)
```

## JavaScript Code

```javascript
function greetUser(name) {
    return `Hello, ${name}! Welcome to our application.`;
}

const userName = "Alice";
console.log(greetUser(userName));
```

## HTML Code

```html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sample Page</title>
</head>
<body>
    <h1>Welcome to Our Site</h1>
    <p>This is a sample paragraph.</p>
</body>
</html>
```

## CSS Code

```css
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
    background-color: #f5f5f5;
}

h1 {
    color: #333;
    text-align: center;
}
```