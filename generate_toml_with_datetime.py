import toml
import datetime
import random
import string

# Gerar um nome de arquivo aleatório
random_filename = ''.join(random.choices(string.ascii_lowercase + string.digits, k=10)) + '.toml'

# Criar um dicionário com um valor datetime
data = {
    'config': {
        'timestamp': datetime.datetime.now()
    }
}

# Escrever o dicionário em um arquivo TOML
with open(random_filename, 'w') as f:
    toml.dump(data, f)

print(f'Arquivo TOML criado: {random_filename}')