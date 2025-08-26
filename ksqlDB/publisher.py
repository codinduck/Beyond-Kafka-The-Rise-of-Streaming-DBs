from kafka import KafkaProducer
import json
import random
import time

producer = KafkaProducer(
    bootstrap_servers='localhost:29092',
    value_serializer=lambda v: json.dumps(v).encode('utf-8')
)

users = ['raj', 'yash', 'sesha']
pages = ['/home', '/products', '/cart', '/checkout']

while True:
    event = {
        'user': random.choice(users),
        'page': random.choice(pages),
        'timestamp': int(time.time())
    }
    producer.send('clicks', value=event)
    print(f"Sent: {event}")
    time.sleep(1)
