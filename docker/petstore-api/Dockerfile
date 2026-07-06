FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY dotnet/Petstore/Petstore.csproj dotnet/Petstore/
RUN dotnet restore dotnet/Petstore/Petstore.csproj

COPY dotnet/Petstore dotnet/Petstore
RUN dotnet publish dotnet/Petstore/Petstore.csproj \
    --configuration Release \
    --output /app/publish \
    /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS migrator
WORKDIR /src

ENV PATH="${PATH}:/root/.dotnet/tools"
RUN dotnet tool install --global dotnet-ef --version 10.0.8

COPY dotnet/Petstore/Petstore.csproj dotnet/Petstore/
RUN dotnet restore dotnet/Petstore/Petstore.csproj

COPY dotnet/Petstore dotnet/Petstore
ENTRYPOINT ["dotnet", "ef", "database", "update", "--project", "dotnet/Petstore/Petstore.csproj", "--startup-project", "dotnet/Petstore/Petstore.csproj"]

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app

ENV ASPNETCORE_URLS=http://+:8080
EXPOSE 8080

COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "Petstore.dll"]
