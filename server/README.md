### Запустить gRPC сервер (Порт 50051)
dart bin/server.dart


### Kill server
kill -9 $(lsof -t -i :50051)
