Lab 4

Public and private subnets

- route table: controls traffic flow within the network (consist of a set of rules, called routes) determine where network traffic should be directed
- each subnet MUST be associated with a route table
- igw: connects vpc to the internet
- NAT gateway: allows resource in a private subnet to access the internet w/o being accessible from the outside world

### Steps

1. create vpc
2. create igw + attach to vpc
3. create route table
4. create subnet

Note: security group is for instances
Note: subnet access is controlled by NACL

Note: bastion station is an ec2 instance that acts as the main SSH entry point to internal systems, you cannot SSH from outside the bastion station

### NOTES

this is how you access ssh to private instance

```bash
chmod 400 your-key.pem
ssh -i your-key.pem -J ec2-user@<BASTION_PUBLIC_IP> ec2-user@<PRIVATE_INSTANCE_IP>
```
