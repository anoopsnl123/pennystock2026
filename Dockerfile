# Use a lightweight python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy all terminal files and the server script
COPY . ./

# Ensure live_stock_prices.json exists or is initialized
RUN echo "{}" > live_stock_prices.json

# Expose the default Cloud Run port
ENV PORT=8080
EXPOSE 8080

# Run the python web server
CMD ["python", "server.py"]
