# ------------------------------------
# Build stage
# ------------------------------------
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

# Copy csproj and restore
COPY Sample.csproj ./
RUN dotnet restore

# Copy the rest of the source
COPY . ./

# Publish the app
RUN dotnet publish -c Release -o /app/publish

# ------------------------------------
# Runtime stage
# ------------------------------------
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

# Copy published output
COPY --from=build /app/publish .

# ASP.NET Core listens on port 80 in containers
ENV ASPNETCORE_URLS=http://+:80
EXPOSE 80

# Start app
ENTRYPOINT ["dotnet", "Sample.dll"]
