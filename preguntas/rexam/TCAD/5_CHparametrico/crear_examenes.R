library(exams)
setwd(dirname(rstudioapi::getActiveDocumentContext()$path))


# EC 1-----
ejercicios = list.files(pattern = ".Rnw", full.names = T)
ejercicios

# Crear lista con los ejercicios 

myExam = as.list(ejercicios[c(1:2)])
myExam

# Exportar a HTML
exams2html(myExam, 1, encoding = "utf8")

# Exportar a Moodle
exams2moodle(myExam, 30, name = "Sesion5", encoding = "utf8")




