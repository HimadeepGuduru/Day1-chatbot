## 1. Simple image: first build 1 min 42 s
IMAGE             ID             DISK USAGE   CONTENT SIZE   EXTRA
shopease:simple   2a4eb562a65f       2.28GB          564MB   U    
CONTAINER ID   IMAGE             COMMAND                  CREATED         STATUS         PORTS                                         NAMES
43bb69925a27   shopease:simple   "streamlit run app.p…"   6 minutes ago   Up 6 minutes   0.0.0.0:8501->8501/tcp, [::]:8501->8501/tcp   shopease
COMMAND    PID           USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
com.docke 5038 himadeepguduru  102u  IPv6 0x3599bea7d2d7793f      0t0  TCP *:8501 (LISTEN)

## 2. Hardened image
IMAGE               ID             DISK USAGE   CONTENT SIZE   EXTRA
shopease:hardened   bfb6b8b13477        855MB          195MB   U    
shopease:simple     2a4eb562a65f       2.28GB          564MB        
appuser
CONTAINER ID   IMAGE               COMMAND                  CREATED         STATUS                   PORTS                                         NAMES
b38d44004039   shopease:hardened   "streamlit run app.p…"   8 minutes ago   Up 8 minutes (healthy)   0.0.0.0:8501->8501/tcp, [::]:8501->8501/tcp   shopease
app.py
llm_client.py
## Run protections (30 Dec)

Hardened build, no cache: 1 min 1 s (base image already downloaded)

| Protection | What I did | What I saw | What it proves |
|---|---|---|---|
| Restart | kill 1 inside the container | Up 32 seconds, Restarts: 1 | The app comes back by itself after a crash |
| Read-only | touch /app/hacked.txt | Read-only file system | An attacker can't change or add files, because the app is read-only |
| Memory and CPU | docker inspect | Memory=536870912 CPU=1000000000 | A leak can't crash the whole server, because the app has a fixed limit |
| Logs | docker inspect | max-size:10m max-file:3 | Logs can't fill the disk, because file count and size are capped |