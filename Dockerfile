# FROM rasa/rasa:3.6.0

# WORKDIR /app

# # Copy only necessary files first (for caching efficiency)
# COPY requirements-min.txt . 
# RUN pip install --no-cache-dir -r requirements-min.txt

# # Then copy rest of the project
# COPY . .

# # (Optional) Train the model
# # RUN rasa train

# EXPOSE 5005

# # Use correct Rasa run command
# CMD ["rasa", "run", "--enable-api", "--cors", "*", "--port", "5005"]


FROM rasa/rasa:3.6.0

WORKDIR /app

# Copy project files
COPY . /app

# Copy pre-trained model (from local)
COPY models /app/models

# Install only minimal dependencies if needed
COPY requirements-min.txt .
RUN pip install --no-cache-dir -r requirements-min.txt

# Expose port
EXPOSE 5005

# Run Rasa server with API
CMD ["run", "--enable-api", "--cors", "*", "--port", "5005"]

