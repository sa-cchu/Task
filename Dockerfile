# 1. ビルド用ステージ
FROM maven:3.9-eclipse-temurin-17 AS builder
WORKDIR /app
# pom.xmlとソースファイルをコンテナ内に入れてビルド
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# 2. 実行用ステージ
FROM tomcat:9-jdk17
COPY --from=builder /app/target/Task.war /tmp/
RUN mkdir /usr/local/tomcat/webapps/Task && cd /usr/local/tomcat/webapps/Task && jar -xf /tmp/Task.war && rm /tmp/Task.war
