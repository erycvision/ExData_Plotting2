# 1. Leer los archivos (como están en la raíz, no necesitan rutas complicadas)
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# 2. Agrupar las emisiones totales por año
emisiones_totales <- aggregate(Emissions ~ year, NEI, sum)

# 3. Abrir dispositivo PNG
png("plot1.png", width=480, height=480)

# 4. Crear el gráfico de barras (barplot)
barplot(emisiones_totales$Emissions, 
        names.arg = emisiones_totales$year,
        main = "Emisiones totales de PM2.5 en EE.UU. (1999-2008)",
        xlab = "Año", 
        ylab = "Emisiones (toneladas)",
        col = "orange")

# 5. Cerrar dispositivo para guardar el archivo
dev.off()
