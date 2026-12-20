# Day 9 - First AWS EC2 Server

## What I built
A small Ubuntu web server on AWS (EC2, `t3.micro`, Singapore region) running nginx. The default nginx page opens from the internet in a browser.

## Steps
1. Made an IAM user with MFA instead of using the root account
2. Imported my SSH public key into AWS as a key pair (`edzel-cloudlab`)
3. Launched an Ubuntu `t3.micro` (free tier eligible)
4. Set SSH access to only my own IPv4 address (`/32`)
5. Logged in with `ssh ubuntu@<public-ip>`
6. Ran `sudo apt update` and `sudo apt install nginx -y`
7. Checked it with `systemctl status nginx` (active, running)
8. Opened port 80 (HTTP) in the security group
9. Opened `http://<public-ip>` in my browser and saw the nginx welcome page
10. Stopped the instance so it doesn't use my credits

## Security group vs ufw
- Same: both are firewalls that allow or block ports.
- Different: `ufw` runs inside the server. A security group runs outside it, in AWS, and I set it in the console.
- If nginx is running but port 80 is closed in the security group, the page won't load from the internet, because AWS blocks the traffic before it reaches the server.

## Mistake I almost made
When I chose "My IP" for SSH, AWS filled in my IPv6 address, but my computer connects over IPv4. The firewall would have blocked me and SSH would have hung. I found my IPv4 with `curl -4 ifconfig.me` and used it with `/32` as a custom source.

## What I learned
- Check the cloud firewall AND the server firewall when something can't be reached.
- Only open the ports you need, and limit SSH to my own IP.
- Stop or terminate servers when I'm done so I don't waste credits.
