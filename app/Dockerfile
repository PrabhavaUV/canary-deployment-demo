# Base image: a small official Python 3.12 image (the "slim" variant keeps the download size low)
FROM python:3.12-slim

# Build argument: lets us pass the version at build time with --build-arg VERSION=v2
# If we don't pass one, it defaults to v1
ARG VERSION=v1

# Environment variable: copies the build argument into the running container
# app.py reads APP_VERSION to know what to say ("Hello from v1" or "Hello from v2")
ENV APP_VERSION=$VERSION

# Set the working directory inside the container; all later commands run from /app
WORKDIR /app

# Copy app.py from your machine (the build context) into /app in the image
COPY app.py .

# Documents that the app listens on port 8080 (informational; it doesn't open the port by itself)
EXPOSE 8080

# Command that runs when the container starts: launches the Python web server
CMD ["python", "app.py"]
