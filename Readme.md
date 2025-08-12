# API Testing with Newman and Docker

## Overview
This project runs Postman collections using **Newman** inside a **Docker** container to produce CLI and HTML test reports. It makes your API tests portable, repeatable, and easy to run on any machine or in CI.

## Project structure
.
├── collection.json        # exported Postman collection (required)  
├── Dockerfile             # Docker instructions to build the image (installs newman + html reporter)  
├── .dockerignore          # files to exclude from build context (optional)  
└── README.md              # this file

## Dockerfile (what it should do)
- Use an official Node.js base image
- Install `newman` and `newman-reporter-html` globally
- Copy `collection.json` into the image workdir
- Run Newman to execute the collection and export `report.html`

Example (your Dockerfile should already reflect this):
    FROM node:18-alpine
    RUN npm install -g newman newman-reporter-html
    WORKDIR /etc/newman
    COPY collection.json .
    CMD ["newman", "run", "collection.json", "--reporters", "cli,html", "--reporter-html-export", "report.html"]

## How to build and run

1. Build the Docker image:
    docker build -t newman-tests .

2. Run the container and mount the current folder so the generated report appears on your host.

- macOS / Linux:
    docker run --rm -v $(pwd):/etc/newman newman-tests

- Windows (Command Prompt):
    docker run --rm -v "%cd%:/etc/newman" newman-tests

- Windows (PowerShell — if using PowerShell, use double quotes around the volume string carefully):
    docker run --rm -v "${PWD}:/etc/newman" newman-tests

After the run completes you should have `report.html` in your current directory. Open it in a browser to review the formatted test report.

## Notes & tips
- If you don't want to rebuild the image every time you update `collection.json`, mount the host file into the container at runtime (as shown above) — the Docker image itself doesn't need rebuilding just for collection changes.
- Ensure Docker Desktop / Docker Engine is running before building or running images.
- If you see reporter-related errors, confirm the Dockerfile installs `newman-reporter-html` (the Docker build must include it).
- To pass simple variables at runtime (instead of an environment.json), use `-e` to set environment variables:
    docker run --rm -e API_URL=https://api.example.com -v $(pwd):/etc/newman newman-tests
  Then adapt your Newman command or Postman variables accordingly (or use `--env-var` flags in the Newman command inside the image if needed).

## Example .dockerignore (recommended)
    node_modules
    *.log
    *.html
    .git
    .env

## Requirements
- Docker installed and running
- `collection.json` exported from Postman (Collection v2.1 recommended)

## References
- Newman: https://www.npmjs.com/package/newman  
- Newman HTML reporter: https://www.npmjs.com/package/newman-reporter-html  
- Postman docs: https://learning.postman.com/docs/

