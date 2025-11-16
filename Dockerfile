# Usamos NGINX ligero
FROM nginx:alpine

# Copiamos tu configuración personalizada al contenedor
COPY conf.d/proxyfinal.conf /etc/nginx/conf.d/default.conf

# Exponemos el puerto 80
EXPOSE 80

# Ejecutamos NGINX en primer plano
CMD ["nginx", "-g", "daemon off;"]
