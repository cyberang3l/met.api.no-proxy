FROM python:3 AS python_base

WORKDIR /usr/src/app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

FROM python_base AS prog_runtime

# create a non-root user and make the app directory owned by that user
ARG USERNAME=app
ARG USER_UID=1000
ARG USER_GID=1000

RUN groupadd --gid $USER_GID $USERNAME \
 && useradd --uid $USER_UID --gid $USER_GID -m $USERNAME \
 && mkdir -p /usr/src/app \
 && chown -R $USERNAME:$USERNAME /usr/src/app

ENV BIND_PORT=8080
EXPOSE ${BIND_PORT}/tcp

USER $USERNAME

CMD [ "python3", "./met-proxy.py" ]
