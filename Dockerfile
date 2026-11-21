FROM cm2network/steamcmd:root

LABEL org.opencontainers.image.source=https://github.com/Auhrus/theisle-evrima-docker-server
LABEL maintainer="https://github.com/Auhrus"

EXPOSE 7777/tcp
EXPOSE 7777/udp
EXPOSE 10000/tcp

ENV additionalcommands=""
ENV updateonstart="false"
ENV TZ="UTC"
ENV steambranch="evrima"

RUN apt update && apt install procps xdg-user-dirs tzdata -y && apt-get clean

RUN mkdir -p "/home/steam/Steam/steamapps/common/The Isle Dedicated Server/" \
	&& chown 1000:1000 -R /home/steam/Steam/steamapps/

COPY ./serverstart.sh /home/steam/serverstart.sh
RUN chmod +x /home/steam/serverstart.sh

RUN /home/steam/steamcmd/steamcmd.sh +login anonymous +app_info_update 1 +quit

USER steam
WORKDIR /home/steam/
CMD ["/home/steam/serverstart.sh"]
