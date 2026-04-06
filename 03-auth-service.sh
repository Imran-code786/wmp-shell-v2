source common.sh
service_name=auth-service

dnf install -y golang
cp ${service_name}.service /etc/systemd/system/${service_name}.service

app_prereq


cd /app
CGO_ENABLED=0 go build -o ${service_name} ./cmd/server

chown -R appuser:appuser /app
chmod 755 /app/${service_name}


systemctl daemon-reload


systemctl enable ${service_name}
systemctl restart ${service_name}