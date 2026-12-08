
default:	build

clean:
	rm -rf Makefile objs

.PHONY:	default clean

build:
	$(MAKE) -f objs/Makefile

install:
	$(MAKE) -f objs/Makefile install

modules:
	$(MAKE) -f objs/Makefile modules

upgrade:
	/home/liuxin/nginx-1.22.1/bin/sbin/nginx -t

	kill -USR2 `cat /home/liuxin/nginx-1.22.1/bin/logs/nginx.pid`
	sleep 1
	test -f /home/liuxin/nginx-1.22.1/bin/logs/nginx.pid.oldbin

	kill -QUIT `cat /home/liuxin/nginx-1.22.1/bin/logs/nginx.pid.oldbin`

.PHONY:	build install modules upgrade
