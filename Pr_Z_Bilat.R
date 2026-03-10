# Problemas de tipo: dada una población con media mu y desvest sigma
# y una muestra con n datos, y media x_med, determinar si la media de la
# muestra pertenece a la poblacion.
# Es una prueba bilateral (de dos colas)
# Hipótesis
# H_0: mu = a
# H_a: mu <> a . El simbolo <> significa diferente

# Elimina todas las variables en memoria y cierra todas las ventanas gráficas
# Cuidado, que borra TODO. Si no se quiere, poner # delante de la línea
rm(list=ls());graphics.off()

# Nivel de significancia: 0.1,0.05,0.01
alfa = 0.05

# Parámetros poblacionales
mu = 35 # kg
sigma = 5.3 # kg

# Valores de la muestra
x_med = 34.2
n = 157

# Obtenemos el valor de z
  z = round((x_med-mu)/(sigma/sqrt(n)),5) 

# Obtenemos el valor critico de x para la media y desviación estándar
# de la población.
z_crit = round(qnorm(alfa/2,0,1,FALSE),5)

if(-abs(z) < -abs(z_crit))  {
  print("z  <  -z_crit  o -z > z_crit,")
  print(paste(z," < ",-z_crit," o ",-z ,"> ",z_crit,", se rechaza H_0"))
  print("el valor observado no pertenece a la poblacion")
  print(paste("p = ",round(2*pnorm(-abs(z),0,1),7)," < ", alfa))
  } else {
  print("-z_crit   <=     z     <= z_crit")
  print(paste(-z_crit," <= ",z," <= ",z_crit,", se rechaza H_0"))
  print("el valor observado pertenece a la poblacion")
  print(paste("p = ",round(2*(pnorm(-abs(z),0,1)),7)," > ", alfa))
}

# Genera secuencia de cuantiles (x) y verosimilitudes (y) para la curva
x = seq(-5,5,length.out=600)
y = dnorm(x,0,1)

# Selecciona cuantiles (x) y verosimilitudes (y) para el area bajo la curva
x_auc = c(-z_crit,-z_crit,x[x>=-z_crit & x<=z_crit],z_crit,z_crit)
y_auc = c(0,dnorm(-z_crit,0,1),y[x>=-z_crit & x<=z_crit],dnorm(z_crit,0,1),0)

windows(40,20)
  plot(x,y,type="l",xlab = "x",ylab = "L",col="red",lwd = 2)
  polygon(x_auc,y_auc,col = "orange")
  abline(h = 0,lwd = 2)
  points(z,0,pch = 15,col="darkred")
