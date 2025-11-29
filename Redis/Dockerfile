# Use the official Redis image as base
FROM redis:7.2-alpine

# Set a working directory (optional)
WORKDIR /usr/src/app

# Copy a custom Redis configuration file (optional)
# Uncomment the next line if you have one
# COPY redis.conf /usr/local/etc/redis/redis.conf

# Expose Redis default port
EXPOSE 6379

# Start Redis server (with custom config if provided)
# CMD ["redis-server", "/usr/local/etc/redis/redis.conf"]
CMD ["redis-server"]

