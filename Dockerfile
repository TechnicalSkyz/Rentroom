FROM nginx:alpine

# ลบ Config เดิม
RUN rm /etc/nginx/conf.d/default.conf

# ก๊อปปี้ nginx.conf ของเราเข้าไป
COPY nginx.conf /etc/nginx/conf.d/default.conf

COPY dist/ng-roomrent-nuttakit/browser/ /usr/share/nginx/html/

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]