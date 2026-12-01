# ============================================================
# Aula 3 - R: data.frame, Filtros, Agrupamentos e NA
# Base: R4DS Cap. 3 (Transformacao) + Cap. 12 (Logicos e NA)
# ============================================================

# 1. Operadores logicos e %in% (R4DS Cap. 12)
ufs <- c("SP", "RJ", "MG", "SP", "BA", "RJ")
ufs == "SP"
ufs %in% c("SP", "RJ")
sum(ufs %in% c("SP", "RJ"))

# 2. Armadilhas com NA
notas <- c(8.0, 9.5, NA, 7.0, NA)
is.na(notas)
sum(is.na(notas))           # Quantos NAs existem?
mean(notas)                 # Sem na.rm -> NA!
mean(notas, na.rm = TRUE)   # Ignorando NAs

# 3. Dataset fiscal de treino
auditorias <- data.frame(
  id        = 1:6,
  uf        = c("SP", "RJ", "SP", "MG", "RJ", "SP"),
  tributo   = c("IRPF", "ICMS", "IRPJ", "IRPF", "IRPJ", "IRPF"),
  valor_mil = c(40, 120, 85, NA, 60, 150),
  pago      = c(TRUE, FALSE, TRUE, FALSE, FALSE, TRUE)
)
auditorias
nrow(auditorias)
ncol(auditorias)
summary(auditorias)

# 4. Filtros (Base R subset() <-> dplyr::filter() <-> SQL WHERE)
subset(auditorias, uf == "SP" & valor_mil >= 80)
subset(auditorias, tributo %in% c("IRPF", "IRPJ") & !is.na(valor_mil))

# 5. Selecionar e criar colunas ($, transform, ifelse)
auditorias$multa <- ifelse(auditorias$pago, 0, auditorias$valor_mil * 0.75)
auditorias$faixa <- ifelse(
  is.na(auditorias$valor_mil),
  "Pendente",
  ifelse(auditorias$valor_mil >= 100, "Alto", "Normal")
)
auditorias[, c("uf", "tributo", "valor_mil", "multa", "faixa")]

# 6. Ordenacao: sort() vs order()
valores <- c(85, 40, 150)
sort(valores)   # valores ordenados
order(valores)  # indices ordenados!

sem_na <- subset(auditorias, !is.na(valor_mil))
sem_na[order(-sem_na$valor_mil), c("uf", "tributo", "valor_mil")]

# 7. Agrupamento e resumo (table, aggregate, tapply)
table(auditorias$uf)
table(auditorias$uf, auditorias$tributo)
aggregate(valor_mil ~ uf, data = auditorias, FUN = sum)
aggregate(valor_mil ~ tributo, data = auditorias, FUN = mean)

# 8. Pipe nativo |>
auditorias |>
  subset(!is.na(valor_mil) & pago == TRUE) |>
  transform(total_com_taxa = valor_mil * 1.10) |>
  (\(df) df[order(-df$total_com_taxa), c("uf", "tributo", "total_com_taxa")])()

# 9. Desafio FGV 1
x <- c(5, 12, NA, 20, 8, NA)
sum(is.na(x))
mean(x[x > 10], na.rm = TRUE)

# 10. Desafio FGV 2
df <- data.frame(
  setor = c("A", "B", "A", "B", "A"),
  valor = c(10, 30, 50, 20, 40)
)
df$status <- ifelse(df$valor >= 30, "Alto", "Baixo")
table(df$setor, df$status)
aggregate(valor ~ setor, data = df, FUN = sum)
