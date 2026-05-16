FROM mysql:8.0
RUN microdnf install -y glibc-locale-source glibc-langpack-ja
ENV LANG=ja_JP.UTF-8
ENV MYSQL_ROOT_PASSWORD=rootpassword
ENV MYSQL_USER=handson_user
ENV MYSQL_PASSWORD=handson_pass
EXPOSE 3306
COPY my.cnf /etc/mysql/conf.d/my.cnf
COPY init.sql /docker-entrypoint-initdb.d/01_init.sql
COPY schema.sql /docker-entrypoint-initdb.d/02_schema.sql
CMD ["mysqld", "--character-set-server=utf8mb4", "--collation-server=utf8mb4_unicode_ci"]

