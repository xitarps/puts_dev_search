# README

docker run -d --name opensearch --network host \
-e "discovery.type=single-node" \
-e "OPENSEARCH_INITIAL_ADMIN_PASSWORD=batata" \
-e "OPENSEARCH_JAVA_OPTS=-Xms512m -Xmx512m" \
-e cluster.routing.allocation.disk.threshold_enabled=false  \
opensearchproject/opensearch:2.19.6
