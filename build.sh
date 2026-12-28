docker compose -f /home/msh/docker/compose/docker-compose.yml down karatube
docker rmi mservatius/karatube:latest
docker build -t karatube:latest .
docker tag karatube:latest mservatius/karatube:latest
docker push mservatius/karatube:latest
docker rmi karatube:latest
docker rmi mservatius/karatube:latest
docker compose -f /home/msh/docker/compose/docker-compose.yml up karatube -d