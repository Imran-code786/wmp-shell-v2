source common.sh
echo -e "${YC}Install Nginx${NC}"

dnf module disable nginx -y &>>$OUTPUT
dnf module enable nginx:1.26 -y &>>$OUTPUT
dnf install -y nginx &>>$OUTPUT
echo Status $?

echo -e "${YC}Update Nginx config ${NC}"
cp nginx.conf /etc/nginx/nginx.conf &>>$OUTPUT
echo Status $?


echo -e "${YC}Install Nodejs ${NC}"
curl -fsSL https://rpm.nodesource.com/setup_22.x | bash - &>>$OUTPUT
dnf install -y nodejs &>>$OUTPUT


node --version &>>$OUTPUT
npm --version  &>>$OUTPUT
echo Status $?

echo -e "${YC} Download and Ectract Application ${NC}"
curl -L -o /tmp/frontend.tar.gz https://raw.githubusercontent.com/raghudevopsb88/wealth-project/main/artifacts/frontend.tar.gz &>>$OUTPUT
mkdir -p /tmp/frontend &>>$OUTPUT
cd /tmp/frontend &>>$OUTPUT
tar xzf /tmp/frontend.tar.gz &>>$OUTPUT
echo Status $?

echo -e "${YC} Build Frontend code  ${NC}"
cd /tmp/frontend &>>$OUTPUT
npm ci  &>>$OUTPUT
npm run build  &>>$OUTPUT
echo Status $?

echo -e "${YC} Update Frontend code  ${NC}"
rm -rf /usr/share/nginx/html/*  &>>$OUTPUT
cp -r /tmp/frontend/dist/* /usr/share/nginx/html/  &>>$OUTPUT
echo Status $?

echo -e "${YC}  start nginx service  ${NC}"
systemctl enable nginx &>>$OUTPUT
systemctl restart nginx  &>>$OUTPUT
echo Status $?