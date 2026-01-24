FROM tomcat:9.0-jdk21

COPY HospitalAppointmentSystem.war /usr/local/tomcat/webapps/ROOT.war

ENV PORT=8080
EXPOSE 8080

CMD ["sh", "-c", "sed -i \"s/8080/${PORT}/g\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
