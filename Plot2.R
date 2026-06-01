# 1. Leer los archivos (si ya los tienes en la memoria, no es estrictamente necesario, pero es buena práctica)
NEI <- readRDS("summarySCC_PM25.rds")
SCC <- readRDS("Source_Classification_Code.rds")

# 2. Filtrar los datos: quedarnos solo con Baltimore (fips == "24510")
baltimore_data <- subset(NEI, fips == "24510")

# 3. Agrupar las emisiones totales por año para Baltimore
emisiones_baltimore <- aggregate(Emissions ~ year, baltimore_data, sum)

# 4. Abrir dispositivo PNG
png("plot2.png", width=480, height=480)

# 5. Crear el gráfico de barras
barplot(emisiones_baltimore$Emissions, 
        names.arg = emisiones_baltimore$year,
        main = "Emisiones totales en Baltimore, MD (1999-2008)",
        xlab = "Año", 
        ylab = "Emisiones (toneladas)",
        col = "darkgreen")

# 6. Cerrar dispositivo
dev.off()
