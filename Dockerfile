# Use official Python image
FROM python:3.14-slim

# Set working directory
WORKDIR /app

# Copy project files
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Expose port
EXPOSE 5000

# Run the app with Gunicorn (production-ready WSGI server)
CMD ["gunicorn", "-b", "0.0.0.0:5000", "app:app"]
