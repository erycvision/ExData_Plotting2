# 1. Cargar librerías
library(ggplot2)

# 2. Leer datos
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# 3. Filtrar para Baltimore (24510) y Los Ángeles (06037)
ciudades_data <- subset(NEI, fips %in% c("24510", "06037"))

# 4. Obtener códigos de vehículos de motor
codigos_vehiculos <- SCC[grepl("Mobile", SCC$EI.Sector, ignore.case = TRUE), ]

# 5. Filtrar las ciudades para quedarnos solo con vehículos
datos_vehiculos <- subset(ciudades_data, SCC %in% codigos_vehiculos$SCC)

# 6. Agrupar por año y ciudad
datos_comparativos <- aggregate(Emissions ~ year + fips, datos_vehiculos, sum)

# Cambiar códigos por nombres para que se vea bonito en el gráfico
datos_comparativos$city <- ifelse(datos_comparativos$fips == "24510", "Baltimore", "Los Angeles")

# 7. Abrir dispositivo PNG
png("plot6.png", width=600, height=480)

# 8. Crear gráfico comparativo con facet_grid
g <- ggplot(datos_comparativos, aes(factor(year), Emissions, fill = city))
g <- g + geom_bar(stat = "identity") +
  facet_grid(. ~ city) +
  labs(title = "Comparativa: Emisiones vehiculares (Baltimore vs L.A.)",
       x = "Año", 
       y = "Emisiones (toneladas)") +
  theme_minimal()

print(g)

# 9. Cerrar dispositivo
dev.off()
