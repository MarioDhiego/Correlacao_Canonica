############################################################
# 1. INSTALAR E CARREGAR PACOTES
############################################################


#install.packages(c("haven","CCA","yacca","psych","CCP","tidyverse"))

# Carregar pacotes
library(haven)
library(CCA)
library(yacca)
library(psych)
library(CCP)
library(tidyverse)

############################################################
# 2. IMPORTAR BANCO DO SPSS
############################################################

# Defina o caminho do arquivo
dados <- read_sav("Banco_Adriane_Stm_Correlação_n=223.sav")

# Visualizar estrutura
str(dados)

############################################################
# 3. DEFINIR OS BLOCOS DE VARIÁVEIS
############################################################

# BLOCO 1 – PRÁTICAS PARENTAIS
# (IEP Materno + IEP Paterno + ECP)

parental <- dados %>%
  select(starts_with("IEP_M"),   # itens maternos
         starts_with("IEP_P"),   # itens paternos
         starts_with("ECP_P"))   # escala ECP


# BLOCO 2 – HABILIDADES SOCIAIS
# (Itens do IHS Del-Prette)

social <- dados %>%
  select(starts_with("IHS"))


############################################################
# 4. TRATAR VALORES AUSENTES
############################################################

# Remover casos com NA
dados_cc <- na.omit(cbind(parental, social))

parental <- dados_cc[,1:ncol(parental)]
social <- dados_cc[,(ncol(parental)+1):(ncol(parental)+ncol(social))]

############################################################
# 5. PADRONIZAR VARIÁVEIS
############################################################

parental <- scale(parental)
social <- scale(social)

############################################################
# 6. MATRIZES DE CORRELAÇÃO
############################################################

cor_parental <- cor(parental)
cor_social <- cor(social)

############################################################
# 7. EXECUTAR CORRELAÇÃO CANÔNICA
############################################################

cca_result <- cc(parental, social)

# Correlações canônicas
cca_result$cor

############################################################
# 8. TESTE DE SIGNIFICÂNCIA (WILKS LAMBDA)
############################################################

p.asym(
  cca_result$cor,
  n = nrow(parental),
  p = ncol(parental),
  q = ncol(social),
  tstat = "Wilks"
)

############################################################
# 9. CARGAS CANÔNICAS (STRUCTURE COEFFICIENTS)
############################################################

# Correlação entre variáveis originais e variáveis canônicas

loadings_parental <- comput(parental, social, cca_result)$xscores
loadings_social <- comput(parental, social, cca_result)$yscores

############################################################
# 10. CARGAS ESTRUTURAIS
############################################################

structure_parental <- cor(parental, loadings_parental)
structure_social <- cor(social, loadings_social)

structure_parental
structure_social

############################################################
# 11. REDUNDÂNCIA
############################################################

cca_yacca <- cca(parental, social)

summary(cca_yacca)

############################################################
# 12. VISUALIZAÇÃO DAS VARIÁVEIS CANÔNICAS
############################################################

# Plot das duas primeiras dimensões

plot(loadings_parental[,1], loadings_social[,1],
     xlab="Variável Canônica Parental",
     ylab="Variável Canônica Social",
     main="Correlação Canônica - Dimensão 1")

abline(h=0,v=0)

############################################################
# 13. IDENTIFICAR VARIÁVEIS MAIS IMPORTANTES
############################################################

# Selecionar cargas maiores que |0.30|

important_parental <- structure_parental[abs(structure_parental[,1]) > 0.30,]
important_social <- structure_social[abs(structure_social[,1]) > 0.30,]

important_parental
important_social

############################################################
# FIM DO SCRIPT
############################################################