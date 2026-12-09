library(exams)
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))


# EC 1-----
ejercicios = list.files(pattern = ".Rnw", full.names = T)
ejercicios

# Crear lista con los ejercicios 

myExam = as.list(ejercicios[c(1)])
myExam
dat = read.csv('andarax.csv')
# Exportar a HTML
exams2html(myExam, 1, encoding = "utf8")

# Exportar a Moodle
exams2moodle(myExam, 30, name = "Sesion4", encoding = "utf8")




