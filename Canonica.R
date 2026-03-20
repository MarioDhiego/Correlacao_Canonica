############################################################
# 1. INSTALAR E CARREGAR PACOTES
############################################################

# Primeiro, force o R a usar um repositório CRAN confiável. Execute:
options(repos = c(CRAN = "https://cloud.r-project.org"))
install.packages(c("CCA","yacca","psych","CCP"), type = "binary")


# Carregar pacotes
library(haven)
library(CCA)
library(yacca)
library(psych)
library(CCP)
library(tidyverse)
library(candisc)

############################################################
# 2. IMPORTAR BANCO DO SPSS
############################################################

# Defina o caminho do arquivo
dados <- read_sav("Banco_Adriane_Stm_Correlação_n=223.sav")

# Visualizar estrutura
str(dados)

