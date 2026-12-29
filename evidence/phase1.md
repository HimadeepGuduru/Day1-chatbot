## 1. The .env file is private and ignored by Git
-rw-------  1 himadeepguduru  staff  342 28 Dec 17:39 .env
.env
## 2. GitHub rejects a direct push to main
remote: error: GH013: Repository rule violations found for refs/heads/main.        
remote: Review all repository rules at https://github.com/HimadeepGuduru/Day1-chatbot/rules?ref=refs%2Fheads%2Fmain        
remote: 
remote: - Changes must be made through a pull request.        
remote: 
To https://github.com/HimadeepGuduru/Day1-chatbot.git
 ! [remote rejected] main -> main (push declined due to repository rule violations)
error: failed to push some refs to 'https://github.com/HimadeepGuduru/Day1-chatbot.git'
## 3. Process, port, user and memory
COMMAND  PID           USER   FD   TYPE             DEVICE SIZE/OFF NODE NAME
Python  2999 himadeepguduru    6u  IPv6 0x96e2eb7c00c248e6      0t0  TCP *:8501 (LISTEN)
  PID USER           %MEM    RSS COMMAND
 2999 himadeepguduru  0.4 154008 /Library/Frameworks/Python.framework/Versions/3.14/Resources/Python.app/Contents/MacOS/Python /Users/himadeepguduru/fde/Day1-chatbot/venv/bin/streamlit run app.py
## 4. Health check
HTTP/1.1 200 OK
date: Tue, 29 Dec 2026 07:00:53 GMT
server: uvicorn
content-length: 2
content-type: text/plain; charset=utf-8
cache-control: no-cache
set-cookie: _streamlit_xsrf=2|70e990bc|a56232840ae3a6f649c15d2e3bed5b30|1798527653; Path=/; SameSite=Lax

ok

## 5. No Groq key in Git history (blank = none found)
57ad6b3 Basic LLM chatbot with Groq API and Streamlit
