FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["DotnetApp.csproj", "./"]
RUN dotnet restore "DotnetApp.csproj"
COPY . .
RUN dotnet build "DotnetApp.csproj" -c Release -o /app/build

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS final
WORKDIR /app
COPY --from=build /app/build .
ENTRYPOINT ["dotnet", "DotnetApp.dll"]
