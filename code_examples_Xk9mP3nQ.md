# Exemplos de Código com Destaque de Sintaxe

Aqui estão alguns exemplos de blocos de código com destaque de sintaxe em Markdown.

## Exemplo em Python

```python
def factorial(n):
    """
    Calcula o fatorial de um número recursivamente.
    """
    if n <= 1:
        return 1
    else:
        return n * factorial(n - 1)

# Exemplo de uso
print(factorial(5))  # Saída: 120
```

## Exemplo em JavaScript

```javascript
// Função para calcular o fatorial de um número
function factorial(n) {
    if (n <= 1) {
        return 1;
    } else {
        return n * factorial(n - 1);
    }
}

// Exemplo de uso
console.log(factorial(5));  // Saída: 120
```

## Exemplo em Java

```java
public class HelloWorld {
    public static void main(String[] args) {
        System.out.println("Hello, World!");
    }
}
```

## Exemplo em SQL

```sql
SELECT name, age
FROM users
WHERE age >= 18
ORDER BY name;
```

## Exemplo em HTML

```html
<!DOCTYPE html>
<html>
<head>
    <title>Exemplo de HTML</title>
</head>
<body>
    <h1>Olá, Mundo!</h1>
    <p>Este é um exemplo de código HTML.</p>
</body>
</html>
```

## Exemplo em CSS

```css
body {
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 20px;
    background-color: #f0f0f0;
}

h1 {
    color: #333;
    text-align: center;
}
```