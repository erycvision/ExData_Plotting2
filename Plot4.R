# 1. Cargar librerías
library(ggplot2)

# 2. Leer datos
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# 3. Buscar códigos SCC relacionados con combustión de carbón
# Usamos grepl para buscar la palabra "Coal" en el nombre corto de la fuente
codigos_carbon <- SCC[grepl("Coal", SCC$Short.Name, ignore.case = TRUE), ]

# 4. Filtrar NEI para obtener solo los datos de carbón
datos_carbon <- subset(NEI, SCC %in% codigos_carbon$SCC)

# 5. Agrupar emisiones de carbón por año
emisiones_carbon_por_anio <- aggregate(Emissions ~ year, datos_carbon, sum)

# 6. Abrir dispositivo PNG
png("plot4.png", width=480, height=480)

# 7. Crear el gráfico con ggplot2
g <- ggplot(emisiones_carbon_por_anio, aes(factor(year), Emissions))
g <- g + geom_bar(stat = "identity", fill = "brown") +
  labs(title = "Emisiones totales por combustión de carbón en EE.UU.",
       x = "Año", 
       y = "Emisiones (toneladas)") +
  theme_minimal()

print(g)

# 8. Cerrar dispositivo
dev.off()
