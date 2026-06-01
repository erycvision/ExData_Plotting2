# 1. Cargar librerías
library(ggplot2)

# 2. Leer los datos
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# 3. Filtrar para Baltimore (fips == "24510")
baltimore_data <- subset(NEI, fips == "24510")

# 4. Buscar códigos relacionados con vehículos de motor
# Buscamos "Mobile" en el sector (EI.Sector suele ser más preciso para vehículos)
codigos_vehiculos <- SCC[grepl("Mobile", SCC$EI.Sector, ignore.case = TRUE), ]

# 5. Filtrar los datos de Baltimore para quedarnos solo con vehículos
datos_vehiculos_baltimore <- subset(baltimore_data, SCC %in% codigos_vehiculos$SCC)

# 6. Agrupar emisiones de vehículos por año
emisiones_vehiculos_baltimore <- aggregate(Emissions ~ year, datos_vehiculos_baltimore, sum)

# 7. Abrir dispositivo PNG
png("plot5.png", width=480, height=480)

# 8. Crear el gráfico con ggplot2
g <- ggplot(emisiones_vehiculos_baltimore, aes(factor(year), Emissions))
g <- g + geom_bar(stat = "identity", fill = "purple") +
  labs(title = "Emisiones de vehículos de motor en Baltimore (1999-2008)",
       x = "Año", 
       y = "Emisiones (toneladas)") +
  theme_minimal()

print(g)

# 9. Cerrar dispositivo
dev.off()
