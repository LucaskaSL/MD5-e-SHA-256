import hashlib
#Para executar use: python .SHA-256.py

senha = input("Digite sua senha: ")

hash_obj = hashlib.sha256(senha.encode()).hexdigest()
print("Senha original: ", senha)
print("Senha com SHA-256: ",hash_obj)
