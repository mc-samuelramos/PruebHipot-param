# Problemas de tipo: dada una población con media mu y desvest sigma
# y una muestra con n datos, y media x_med, determinar si la media de la
# muestra es mayor que la media poblacional.
# Es una prueba de cola derecha
# Hipótesis
# H_0: mu = 70
# H_a: mu > 70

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
  z = (x_med-mu)/(sigma/sqrt(n)) 

# Obtenemos el valor critico de x para la media y desviación estándar
# de la población.
z_crit = qnorm(alfa,0,1,FALSE)

if(z > z_crit)  {
  print(paste(z," > ",z_crit, "se rechaza H_0"))
  print("el valor observado es mayor a la media poblacional")
  print(paste("p = ",1-pnorm(z,0,1)," < ", alfa))
  } else {
  print(paste(z," < ",z_crit, "se acepta H_0"))
  print("el valor observado no es mayor a la media poblacional")
  print(paste("p = ",1-pnorm(z,0,1)," > ", alfa))

}

# Prepara la gráfica de la función
x = seq(-5,5,length.out=600)
y = dnorm(x,0,1)

windows(40,20)
  plot(x,y,type="l",xlab = "x",ylab = "L",col="red",lwd = 2)
  polygon(c(min(x),x[x<=z_crit],z_crit),c(0,y[x<=z_crit],0),col = "orange")
  abline(h = 0,lwd = 2)
  lines(rep(z_crit,2),c(0,dnorm(z_crit,0,1)))
  points(z,0,pch = 15,col="darkred")
