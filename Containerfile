FROM docker.io/library/golang:1.27.5-alpine3.25 AS build

RUN apk update && \
    apk upgrade && \
    apk add --no-cache ca-certificates

WORKDIR /app

COPY go.mod go.sum /app/
ENV GO111MODULE=on
 ENV GOPROXY=https://goproxy.cn,direct
# ENV GOOS=linux 
# ENV GOARCH=amd64

RUN go mod download

COPY . .
RUN go build -o server main.go

FROM docker.io/library/alpine:3.25

RUN  apk update && \
    apk upgrade && \
    apk add --no-cache tzdata

WORKDIR /app

ENV GIN_MODE="release"
ENV TZ=Asia/Shanghai
RUN ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

COPY --from=build /app/server ./

EXPOSE 8000

CMD ["/app/server"]
