FROM ubuntu:focal

# Accept build arguments for Git credentials
ARG GIT_USERNAME
ARG GIT_TOKEN

# Set environment variables for Git (optional, if you want to use ENV variables later)
ENV GIT_USERNAME=${GIT_USERNAME}
ENV GIT_TOKEN=${GIT_TOKEN}

RUN     apt-get -y update && \
        apt-get -y upgrade

# dependencies of TCP Replay
RUN     apt-get -y --force-yes install \
        wget curl build-essential tcpdump tcpreplay

RUN apt-get install -y python3 python3-pip netcat wget\
    net-tools iputils-ping  tcpdump && \
    rm -rf /var/lib/apt/lists/*

RUN     apt-get clean && \
        rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

RUN pip3 install --upgrade pip

RUN pip3 install scapy confluent_Kafka netifaces psutil tqdm

WORKDIR /app

RUN apt update
RUN apt install git -y

RUN git clone https://${GIT_USERNAME}:${GIT_TOKEN}@github.com/DISTA-IoT/smartville-botmaster

RUN git clone https://github.com/QwertyJacob/byob

# Set environment variables to avoid regional prompts (noninteractive mode)
ENV DEBIAN_FRONTEND=noninteractive

RUN apt install cmake -y
WORKDIR /app/byob/byob/
RUN pip3 install -r requirements.txt
WORKDIR /app/byob/web-gui/
RUN pip3 install -r requirements.txt