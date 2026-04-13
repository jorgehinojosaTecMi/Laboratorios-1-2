FROM nginx:alpine

# Limpiar contenido por defecto
RUN rm -rf /usr/share/nginx/html/*

# Copiar archivos HTML
COPY index.html /usr/share/nginx/html/index.html
COPY error.html /usr/share/nginx/html/error.html
COPY InstalDocker.sh /usr/share/nginx/html/InstalDocker.sh

# Exponer puerto
EXPOSE 80

# Ejecutar nginx
CMD ["nginx", "-g", "daemon off;"]