# Docker practice 1
Ran nginx in a container and served my own page.

docker run -d -p 8080:80 --name web -v ~/cloudlab/docker1:/usr/share/nginx/html:ro nginx

- -p 8080:80 maps my port 8080 to the container's port 80
- -v shares my folder with the container
- Fixed download timeouts by turning IPv6 off temporarily
