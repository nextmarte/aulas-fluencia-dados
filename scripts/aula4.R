# ============================================================
# Aula 4 - R: Qualidade de Dados, Analytics, Visualizacao e Projecoes
# Alinhada ao Conteudo Programatico AFRFB:
#   Fluencia em Dados: 1.1, 1.2, 2.1, 2.3, 2.4, 3.1, 3.2, 5.1, 5.2, 7.3
#   Estatistica: 2.1 (Descritiva) e 2.4 (Correlacao e Regressao Linear)
# ============================================================

# 1. Qualidade de Dados (Edital 5.2): Completude, Unicidade e Validade
bruto <- data.frame(
  id        = c(101, 102, 102, 103, 104, 105),
  uf        = c("SP", "RJ", "RJ", "MG", "SP", "BA"),
  valor_mil = c(50, 80, 80, NA, -20, 110)
)
bruto

# Unicidade: detectar e remover duplicatas
duplicated(bruto)
sem_dup <- bruto[!duplicated(bruto), ]

# Completude (!is.na) + Validade (valor_mil > 0)
limpo <- subset(sem_dup, !is.na(valor_mil) & valor_mil > 0)
limpo

# 2. Estatistica Descritiva (Edital Estatistica 2.1.3 - 2.1.5)
normal   <- c(40, 45, 50, 55, 60)
com_out  <- c(40, 45, 50, 55, 500)

c(media_normal = mean(normal), mediana_normal = median(normal))
c(media_out = mean(com_out), mediana_out = median(com_out))

# Dispersao e Posicao (quartis e IQR)
sd(normal)
quantile(normal)
IQR(normal)

# 3. Tendencia, Correlacao e Projecao (Edital 2.3, 2.4 + Estatistica 2.4)
serie <- data.frame(
  mes         = 1:6,
  fiscaliz    = c(10, 12, 15, 18, 20, 24),
  arrecad_mi  = c(22, 25, 31, 38, 41, 50)
)

# Correlacao de Pearson (-1 a +1)
cor(serie$fiscaliz, serie$arrecad_mi)

# Regressao linear simples: arrecad_mi em funcao de fiscaliz
modelo <- lm(arrecad_mi ~ fiscaliz, data = serie)
coef(modelo)

# Projecao para 30 fiscalizacoes
predict(modelo, newdata = data.frame(fiscaliz = 30))

# 4. Mini-pipeline de Analytics (Limpar -> Resumir -> Projetar)
vendas <- data.frame(
  mes = c(1, 2, 2, 3, 4, 5),
  rec = c(100, 120, 120, NA, 160, 180)
)
vendas_ok <- vendas[!duplicated(vendas) & !is.na(vendas$rec), ]
vendas_ok
median(vendas_ok$rec)
m <- lm(rec ~ mes, data = vendas_ok)
predict(m, newdata = data.frame(mes = 6))

# 5. Desafio FGV 1 (Qualidade de Dados + R)
dados <- data.frame(
  cod = c(1, 2, 2, 3, 4),
  val = c(10, 20, 20, NA, 40)
)
limpos <- dados[!duplicated(dados) & !is.na(dados$val), ]
c(linhas = nrow(limpos), soma = sum(limpos$val))

# 6. Desafio FGV 2 (Correlacao + Projecao Linear)
df2 <- data.frame(x = c(1, 2, 3, 4), y = c(10, 20, 30, 40))
cor(df2$x, df2$y)
mod2 <- lm(y ~ x, data = df2)
predict(mod2, newdata = data.frame(x = 6))
