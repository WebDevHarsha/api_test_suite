FROM node:18-alpine

# Install newman + reporters
RUN npm install -g newman newman-reporter-html

WORKDIR /etc/newman

# Copy the test collection into image
COPY collection.json .

# Flexible entrypoint
ENTRYPOINT ["newman", "run"]

# Default run command
CMD ["collection.json","--reporters", "cli,html,json","--reporter-html-export", "reports/report.html","--reporter-json-export", "reports/report.json"]

# Healthcheck ensures report exists
HEALTHCHECK --interval=30s --timeout=5s --start-period=5s \
  CMD test -f /etc/newman/reports/report.json || exit 1
