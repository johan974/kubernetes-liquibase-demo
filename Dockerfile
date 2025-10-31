FROM liquibase/liquibase:4.28

COPY changelog /liquibase/changelog

WORKDIR /liquibase

ENTRYPOINT ["liquibase"]
CMD ["update"]