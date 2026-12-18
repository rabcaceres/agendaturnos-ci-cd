# Imagen base oficial y liviana de Nginx sobre Alpine Linux
FROM nginx:alpine

# Copiar los archivos estáticos del portal AgendaTurnos al directorio público de Nginx
COPY ./src /usr/share/nginx/html

# Exponer el puerto HTTP estándar dentro del contenedor
EXPOSE 80
