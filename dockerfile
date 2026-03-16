# Use official Python 3.12 slim image
FROM python:3.12-slim

# Set working directory
WORKDIR /app

# Copy only requirements first (for better caching)
COPY ./requirements/requirements.txt .

# Install minimal build dependencies and pip packages
RUN apt-get update && apt-get install -y --no-install-recommends \
        build-essential \
        python3-dev \
        git \
    && pip install --upgrade pip \
    && pip install -r requirements.txt \
    && apt-get purge -y --auto-remove build-essential python3-dev \
    && rm -rf /var/lib/apt/lists/*

# Copy rest of the application code
COPY . .

# Install your project (aidm) in editable mode
RUN pip install --no-cache-dir .

# Set environment variables (can override at runtime)
ENV DISCORD_TOKEN="" \
    GEMINI_API_KEY=""

# Expose port if needed (optional)
EXPOSE 8080

# Start your bot using Python module syntax instead of CLI
CMD ["python3", "aidm/main.py"]