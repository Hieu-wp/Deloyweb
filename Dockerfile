# Bước 1: Build ứng dụng bằng Maven và Java 21
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

# Copy toàn bộ mã nguồn vào container
COPY . .
# Thêm dòng này để cấp quyền thực thi cho file mvnw
RUN chmod +x ./mvnw
# Chạy lệnh build để tạo file jar
RUN ./mvnw clean package -DskipTests

# Bước 2: Chạy ứng dụng với JRE 21 cho nhẹ
FROM eclipse-temurin:21-jre-jammy
WORKDIR /app

# Copy file jar từ bước build sang. 
# Dựa trên pom.xml, tên file sẽ là webbanhang-0.0.1-SNAPSHOT.jar
COPY --from=build /app/target/webbanhang-0.0.1-SNAPSHOT.jar app.jar

# Mở cổng 8080 (cổng mặc định của Spring Boot)
EXPOSE 8080

# Lệnh khởi chạy
ENTRYPOINT ["java", "-jar", "app.jar"]
