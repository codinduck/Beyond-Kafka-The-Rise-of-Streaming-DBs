#########################KSQLDB#########################

docker compose up -d   #spin up the containers

docker compose down 

docker ps              #check 

docker ps -a           # check

docker logs <container>    #logs check

docker exec -it ksqldb-kafka-1 kafka-topics --create --topic clicks --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1 #create topic



python publisher.py   #run the stream event


docker exec -it ksqldb-ksqldb-cli-1 ksql http://ksqldb-server:8088

CREATE STREAM clickstream ( user VARCHAR, page VARCHAR, timestamp BIGINT) WITH (KAFKA_TOPIC='clicks', VALUE_FORMAT='JSON');

SELECT user, COUNT(*) AS clicks FROM clickstream WINDOW TUMBLING (SIZE 30 SECONDS) GROUP BY user EMIT CHANGES;




#########################MATERIALIZE#########################



#docker network create realtime-demo-net

#docker run -d --name materialized --network realtime-demo-net -p 6875:6875 materialize/materialized

docker compose up -d

#docker run -d --name metabase --network realtime-demo-net -p 3000:3000 metabase/metabase

#docker exec -it materialize-kafka-1 kafka-topics --create --topic clicks --bootstrap-server localhost:9092 --partitions 1 --replication-factor 1

docker exec -it materialize-kafka-1 kafka-topics --create --topic clicks --bootstrap-server kafka:29092 --partitions 1 --replication-factor 1

docker exec -it materialize-kafka-1 kafka-topics --list --bootstrap-server kafka:29092

docker exec -it materialize-kafka-1 kafka-console-consumer --bootstrap-server kafka:29092 --topic clicks --from-beginning

docker exec -it materialized psql -h localhost -p 6875 -U materialize #initialize materialize

CREATE CONNECTION kafka_conn TO KAFKA ( BROKER 'kafka:29092', SECURITY PROTOCOL 'PLAINTEXT');

CREATE SOURCE clicks_raw FROM KAFKA CONNECTION kafka_conn (TOPIC 'clicks') FORMAT JSON ENVELOPE NONE;

SELECT * FROM clicks_raw LIMIT 10;


CREATE MATERIALIZED VIEW clicks_view AS SELECT CAST(data->>'user' AS TEXT) AS user_id, CAST(data->>'page' AS TEXT) AS page, TO_TIMESTAMP(CAST(data->>'ts' AS BIGINT)) AS ts FROM (SELECT data::jsonb AS data FROM clicks_raw) t;


SELECT user_id, COUNT(*) AS views FROM clicks_view GROUP BY user_id ORDER BY views DESC;



#########################SUPERSET#########################


docker exec -it superset superset fab create-admin --username admin --firstname Admin --lastname User --email admin@superset.com --password admin

docker exec -it superset superset db upgrade 

docker exec -it superset superset init 

docker exec -it --user root superset bash

apt-get update && apt-get install -y postgresql-client

pip install psycopg2-binary

connection string: postgresql://materialize@materialized:6875/materialize on localhost:8088
