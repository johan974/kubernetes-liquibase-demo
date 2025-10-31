cd liquibase
docker build -t johan/liquibasejobdemo .
docker tag johan/liquibasejobdemo solvedshared/liquibasejobdemo:v20240907
docker push solvedshared/liquibasejobdemo:v20240907

