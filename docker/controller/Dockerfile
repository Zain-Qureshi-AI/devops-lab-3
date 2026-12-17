FROM jenkins/jenkins:lts-jdk17
USER root
RUN (command -v git && command -v curl) || (apt-get -o Acquire::Retries=10 update && apt-get -o Acquire::Retries=10 install -y git curl)
USER jenkins
ENV JAVA_OPTS="-Djenkins.install.runSetupWizard=false"
RUN jenkins-plugin-cli --plugins workflow-aggregator git github timestamper junit
COPY init.groovy.d/ /usr/share/jenkins/ref/init.groovy.d/
