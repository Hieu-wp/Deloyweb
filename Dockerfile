# Bước 1: Build ứng dụng bằng Maven
FROM maven:3.9.6-eclipse-temurin-17 AS build
WORKDIR /app

# Copy các file cấu hình maven và mã nguồn
COPY . .

# Thực hiện build file jar (bỏ qua chạy thử test để nhanh hơn)
RUN ./mvnw clean package -DskipTests

# Bước 2: Chạy ứng dụng với JRE nhẹ hơn
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app

# Copy file jar đã build từ bước trước sang (giả sử file jar nằm trong target/)
COPY --from=build /app/target/*.jar app.jar

# Cổng mặc định của Spring Boot
EXPOSE 8080

# Lệnh khởi chạy ứng dụng
ENTRYPOINT ["java", "-jar", "app.jar"]
