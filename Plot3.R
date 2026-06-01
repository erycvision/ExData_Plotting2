install.packages("ggplot2")

# 1. Cargar la librería necesaria (¡Asegúrate de tenerla instalada!)
# Si no la tienes, ejecuta en la consola: install.packages("ggplot2")
library(ggplot2)

# 2. Leer los datos
NEI <- readRDS("summarySCC_PM25.rds")

# 3. Filtrar datos para Baltimore
baltimore_data <- subset(NEI, fips == "24510")

# 4. Agrupar las emisiones por año Y por tipo
# Usamos aggregate con una fórmula de dos variables: Emissions ~ year + type
emisiones_baltimore_tipo <- aggregate(Emissions ~ year + type, baltimore_data, sum)

# 5. Abrir dispositivo PNG
png("plot3.png", width=600, height=480)

# 6. Crear el gráfico con ggplot2
g <- ggplot(emisiones_baltimore_tipo, aes(year, Emissions, color = type))
g <- g + geom_line() + 
  geom_point() +
  labs(title = "Emisiones en Baltimore por Tipo de Fuente (1999-2008)",
       x = "Año", 
       y = "Emisiones (toneladas)") +
  theme_bw()

print(g)

# 7. Cerrar dispositivo
dev.off()

