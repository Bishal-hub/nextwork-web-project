#!/bin/bash

# Stop Apache HTTPD if running
if pgrep -x "httpd" > /dev/null; then
    sudo systemctl stop httpd.service
fi

# Stop Tomcat if running
if pgrep -f "tomcat" > /dev/null; then
    if systemctl list-unit-files | grep -q "^tomcat.service"; then
        sudo systemctl stop tomcat.service
    else
        sudo pkill -f tomcat
    fi
fi

# Remove stale exploded WAR directory and compiled JSP cache
sudo rm -rf /usr/share/tomcat/webapps/nextwork-web-project
sudo rm -rf /usr/share/tomcat/work/Catalina/localhost/*

exit 0