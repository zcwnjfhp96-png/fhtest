import os
import socket
import time

host = socket.gethostname()
pid = os.getpid()
for second in range(1, 61):
    time.sleep(1)
    print(f"{time.strftime('%Y-%m-%d %H:%M:%S')} {host} PID={pid} {second}/60", flush=True)

print("结束", flush=True)
