# Use the official Nginx base image
FROM nginx:alpine

# Copy your index.html file into the Nginx default web root
COPY index.html /usr/share/nginx/html/index.html

# Expose port 80 (Nginx's default HTTP port)
EXPOSE 80

# Start Nginx when the container launches
CMD ["nginx", "-g", "daemon off;"]
