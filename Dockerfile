FROM mcr.microsoft.com/dotnet/sdk:8.0

ENV DEBIAN_FRONTEND=noninteractive
WORKDIR /app

RUN apt update && apt install -y \
    mc \
    htop \
    nano \
    golang \
    && apt clean

COPY go ./go
WORKDIR /app/go
RUN go build -o go-app

WORKDIR /app
COPY dotnet ./dotnet
WORKDIR /app/dotnet
RUN dotnet new console -n DotnetApp
WORKDIR /app/dotnet/DotnetApp
COPY dotnet/Program.cs .
RUN dotnet publish -c Release -o /app/dotnet-build

WORKDIR /app
CMD ["bash"]
