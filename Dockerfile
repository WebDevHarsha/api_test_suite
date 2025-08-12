FROM node:18-alpine

RUN npm install -g newman newman-reporter-html

WORKDIR /etc/newman

COPY collection.json .

CMD ["newman", "run", "collection.json", "--reporters", "cli,html", "--reporter-html-export", "report.html"]