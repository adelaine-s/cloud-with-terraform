An autoscaling group is connected to an application load balancer
BC if the asg creates a new instance, alb needs to immedately include that newly
created instance in the target group so that traffic can be routed to it

It uses security group for inbound access permission

## THE ORDER

what would the order be if you were to create all resources by hand?

1. VPC (+ subnet)
2. Security groups (for alb + instance)
3. load balancer
4. launch template
5. auto scaling group
