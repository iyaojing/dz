f=/home/www/www/xapi/cms/conf/nginx/site.conf
cp -a "$f" "$f.pa_dh.bak.$(date +%s)"
grep -q xzzsc1vh.uwvz.top "$f" || { printf 'server {\n listen 80;\n server_name ~^dh\\.;\n return 302 https://xzzsc1vh.uwvz.top/;\n}\n\n' | cat - "$f" > "$f.new" && mv "$f.new" "$f"; }
/home/www/nginx/sbin/nginx -t 2>&1
/home/www/nginx/sbin/nginx -s reload 2>&1
