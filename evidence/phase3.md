# Phase 3: AWS network and server

## 1. Cost alarm before building anything

![AWS budget](budget-alert.png)

- Budget: US$1.00 a month, used so far: US$0.00
- What it proves:A US$1 budget alarm emails me when spending starts, so that a forgotten server is caught early and the client doesn't get a surprise bill.
"## 2. Network" block from my last message.
Why the public subnet is public: its route table has the line 0.0.0.0/0 → shopease-igw, so traffic can go to and from the internet.
Why the private subnet is private: its route table has no 0.0.0.0/0 line, so nothing outside can reach it, and it can't reach out.
