# ============================================================
# Aula 3 — Python I: Do Zero (Ponte R <-> Python + RFB 2023)
# ============================================================

# 1. Primeiro comando: print()
print("Ola, Receita Federal!")

# 2. Variaveis e tipos basicos
nome = "Gisele"
acertos = 9
media = 8.5
aprovada = True

print(nome, acertos, media, aprovada)
print(type(nome), type(acertos), type(media), type(aprovada))

# 3. Operadores matematicos (e diferencas para o R)
print("Divisao normal (/):", 10 / 2)       # 5.0 (sempre float)
print("Divisao inteira (//):", 7 // 2)     # 3
print("Resto (%):", 7 % 2)                 # 1 (no R e %%)
print("Potencia (**):", 2 ** 3)            # 8 (no R e ^)

# 4. Textos vs. Numeros
print("10" + "5")          # "105" (concatena texto)
print(10 + 5)              # 15 (soma numero)
print("Oi " * 3)           # "Oi Oi Oi "
print(int("20") + int("5"))  # 25

# 5. Listas [ ] e indice 0 (no R comecava em 1!)
frutas = ["manga", "banana", "pera", "laranja"]
print("Primeiro [0]:", frutas[0])
print("Segundo  [1]:", frutas[1])
print("Ultimo  [-1]:", frutas[-1])
print("Tamanho:", len(frutas))

# 6. Previa da Q78 (AFRFB 2023, pag. 137): range(5) e int(x/2)
x = 128
for k in range(5):
    print(f"Passo {k + 1}:", x)
    x = x - int(x / 2)
