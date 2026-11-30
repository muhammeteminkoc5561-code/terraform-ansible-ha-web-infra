[loadbalancer]
${lb_name} ansible_connection=docker

[webservers]
%{ for name in web_names ~}
${name} ansible_connection=docker
%{ endfor ~}
