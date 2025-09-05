FROM golang:1.25

WORKDIR /app
COPY go.mod .
# COPY go.sum .   <-- remove this if file doesn’t exist
RUN go mod download || true

COPY . .

RUN go get
RUN go build -o bin .

ENTRYPOINT ["/app/bin"]



