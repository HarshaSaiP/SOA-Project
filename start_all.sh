#!/bin/bash
if [ -z "${DB_PASSWORD:-}" ] && [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi
: "${DB_PASSWORD:?set DB_PASSWORD or add it to .env}"
export JAVA_TOOL_OPTIONS="-Dnet.bytebuddy.experimental=true"
mkdir -p logs
start() {
  echo "Starting $1 ..."
  (cd "$1" && nohup mvn -q spring-boot:run > "../logs/$1.log" 2>&1 &)
  sleep "$2"
}
start eureka-server 20
start auth-service 15
start property-service 15
start visit-service 15
start inquiry-service 15
start api-gateway 15
echo "Done. Open http://localhost:9000"
