# Phase 3: AWS network and server

## 1. Cost alarm before building anything

![AWS budget](budget-alert.png)

- Budget: US$1.00 a month, used so far: US$0.00
- What it proves:A US$1 budget alarm emails me when spending starts, so that a forgotten server is caught early and the client doesn't get a surprise bill.

## 2. Network

![Plan](vpc-plan.jpeg)
![Built in AWS](vpc-map.png)

| Piece | Name | Range |
|---|---|---|
| VPC | shopease-vpc | 10.0.0.0/16 |
| Public subnet | shopease-public | 10.0.1.0/24 |
| Private subnet | shopease-private | 10.0.2.0/24 |

Why the public subnet is public: its route table has the line 0.0.0.0/0 → shopease-igw, so traffic can go to and from the internet.
Why the private subnet is private: its route table has no 0.0.0.0/0 line, so nothing outside can reach it, and it can't reach out.

## 3. Server access

| Piece | What I set | Checked |
|---|---|---|
| Security group | shopease-sg: port 8501 from my home IP only (/32), no port 22 | 1 Jan |
| Role | shopease-ec2-role with AmazonSSMManagedInstanceCore | 1 Jan |
| Server | shopease-server, Ubuntu 24.04.5 LTS, t3.micro, public subnet | 1 Jan |
| Terminal | Opened with Session Manager, no key file, user ssm-user | 1 Jan |
| Disk | 15G total, 2.0G used, 13G free | 1 Jan |

**Is Session Manager a back door?**

No, because only designated users with an AWS sign-in and permission can open it, and AWS records each session. The server calls out to AWS, so no port is open for anyone to call in.
