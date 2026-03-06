# FROM nginx:alpine
# COPY build/web /usr/share/nginx/html
# EXPOSE 80
# CMD ["nginx", "-g", "daemon off;"]
FROM nginx:alpine

# 1. 빌드된 결과물을 Nginx 기본 경로로 복사
COPY build/web /usr/share/nginx/html

# 2. [403 에러 해결] 권한 부여
# Nginx 실행 유저가 파일을 읽을 수 있도록 모든 파일에 755 권한을 부여합니다.
RUN chmod -R 755 /usr/share/nginx/html

# 3. [404 에러 해결] favicon.ico가 없을 경우를 대비한 보험
# 만약 build/web 폴더에 favicon.ico가 없다면, PrismQ.png를 복사해 favicon으로 사용합니다.
RUN if [ ! -f /usr/share/nginx/html/favicon.ico ]; then \
    cp /usr/share/nginx/html/PrismQ.png /usr/share/nginx/html/favicon.ico || true; \
    fi

# (선택 사항) 만약 Nginx 설정을 Dockerfile에 포함시키고 싶다면 아래 주석을 해제하세요.
# COPY nginx/conf.d/default.conf /etc/nginx/conf.d/default.conf

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]