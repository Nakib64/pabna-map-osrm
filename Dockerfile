FROM osrm/osrm-backend

# Copy Pabna map
COPY pabna.osm.pbf /data/map.pbf

WORKDIR /data

# Preprocess map during build (only once)
RUN osrm-extract -p /opt/car.lua /data/map.pbf && \
    osrm-partition /data/map.osrm && \
    osrm-customize /data/map.osrm

EXPOSE 5000

# Run OSRM server at runtime
CMD ["osrm-routed", "--algorithm", "mld", "/data/map.osrm", "--port", "5000"]
