FROM ubuntu
WORKDIR /app
COPY script.sh .
RUN apt-get update && apt-get install -y dos2unix && dos2unix script.sh && chmod +x script.sh
VOLUME /dados
CMD ["./script.sh"]