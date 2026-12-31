# The fake backend for previews: json-server with this repo's db.json.
#
# db.json is COPIED into the image, and copied again to /data.json when
# the container starts. json-server writes to that copy — so every
# preview starts from the committed data and keeps its changes to
# itself. (PreviewPort forbids writable bind mounts for exactly this
# reason: previews must not share state.)

FROM node:20-alpine
RUN npm install -g json-server@1.0.0-beta.15
COPY db.json /seed/db.json
EXPOSE 3001
CMD ["sh", "-c", "cp /seed/db.json /data.json && exec json-server /data.json --host 0.0.0.0 --port 3001"]
