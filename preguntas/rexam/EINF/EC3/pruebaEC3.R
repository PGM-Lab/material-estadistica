# install.packages("rexams")
# install.packages("tth")
# install.packages("xtable")
# install.packages("dplyr")
# install.packages("MASS")
#install.packages("ggpubr")


rm(list=ls())

setwd(dirname(rstudioapi::getActiveDocumentContext()$path))




df = read.table("regresion_eval.xls", header=T)

head(df)


x0 = 14
k1 = 1.05
k2 = 12
yvar = "Tiempo"
yvar="Espacio"


if(yvar=="Tiempo"){
  y = df$Tiempo
  x = df$Espacio
  y_ = df$Tiempo*k1
  x_ = df$Espacio+k2
}else
{
  x = df$Tiempo
  y = df$Espacio
  x_ = df$Tiempo*k1
  y_ = df$Espacio+k2
}



m = lm(y~x)

print(m$coefficients)

predict(m, newdata = data.frame(x=x0))

print(summary(m)$r.squared*100)





m_ = lm(y_~x_)



print(m_$coefficients)

print(summary(m_)$r.squared*100)


#}
