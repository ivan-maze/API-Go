# Dockerfile
# Use uma imagem base do Go
FROM golang:1.20-alpine AS builder

# Define o diretório de trabalho dentro do contêiner
WORKDIR /app

# Copia o código da aplicação
COPY . .

# Constrói o executável estaticamente
RUN go mod init example.com/hello
RUN go build -o /go-hello

# Imagem final, usa uma base mínima
FROM alpine:latest

# Copia o executável da imagem de construção
COPY --from=builder /go-hello /go-hello

# Expõe a porta que a aplicação vai escutar
EXPOSE 8080

# Comando para rodar a aplicação
CMD ["/go-hello"]