# Day 4: Addresses, Ports, and DNS

## Mental Model
`"hospital name"` --DNS--> `street address` --> `department` --> `person on duty`
`github.com`      --DNS--> `IP address`     --> `port :443`  --> `service listening`

- A port with nothing listening is an empty desk.
- Every open port is a door you have to defend.

## Local Request Flow
```text
curl -> 127.0.0.1:8000 -> python3 -m http.server
