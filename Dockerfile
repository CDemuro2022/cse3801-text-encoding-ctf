FROM ubuntu:24.04

RUN apt-get update && apt-get install -y --no-install-recommends git \
	python3 \
	python3-pip \
	zbar-tools \
	minimodem \
	unzip
	
RUN python3 -m pip install setuptools --break-system-packages

COPY challenges.zip /root/

RUN unzip /root/challenges.zip -d /root/challenges && \
	rm /root/challenges.zip

RUN git config --global http.sslVerify false

RUN git clone https://github.com/colaclanth/sstv.git 

WORKDIR /sstv/

RUN python3 setup.py install && rm -rf /sstv/

WORKDIR /root/challenges

CMD [ "bash" ]
