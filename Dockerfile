# Temel imaj olarak hafif bir Nginx imajını kullanıyoruz.
FROM nginx:alpine

# Nginx'in varsayılan HTML içeriğini siliyoruz.
RUN rm -rf /usr/share/nginx/html/*

# Sunum dosyalarımızı (HTML ve CSS) Nginx'in web kök dizinine kopyalıyoruz.
# Docker build komutunu çalıştırdığınız yerdeki tüm dosyaları kopyalar.
COPY . /usr/share/nginx/html

# Varsayılan olarak Nginx 80 portunu dinler, bu yüzden EXPOSE isteğe bağlıdır.
EXPOSE 80

# Nginx'i çalıştırıyoruz (Bu, temel imajda zaten tanımlıdır, bu yüzden CMD'yi değiştirmeye gerek yok.)
# CMD ["nginx", "-g", "daemon off;"]