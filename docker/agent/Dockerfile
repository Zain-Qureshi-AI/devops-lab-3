FROM jenkins/inbound-agent:latest-jdk17
USER root
RUN apt-get -o Acquire::Retries=10 update && apt-get -o Acquire::Retries=10 install -y --no-install-recommends python3 python3-venv curl git && rm -rf /var/lib/apt/lists/*
USER jenkins
