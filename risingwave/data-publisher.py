from kafka import KafkaProducer
import json
import time
import random

producer = KafkaProducer(
    bootstrap_servers='kafka:9092',
    value_serializer=lambda v: json.dumps(v).encode('utf-8')
)

users = ['alice', 'bob', 'carol', 'dave']
pages = ['/home', '/shop', '/about', '/cart']

while True:
    msg = {
        "user": random.choice(users),
        "page": random.choice(pages),
        "ts": int(time.time())
    }
    print("Producing:", msg)
    producer.send('clicks', msg)
    producer.flush()
    time.sleep(1)