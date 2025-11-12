CP2 = ~/src/cp2_1.0.5_osx-x64_sc/cp2
DISK = /Users/bazyar/src/gshd/HD4B.PO

extract: $(DISK)
	$(CP2) extract $(DISK) src:gui:switch.dist

switch-it.shk: $(DISK)
	$(CP2) create-file-archive switch-it.shk
	$(CP2) copy $(DISK) src:gui:switch.dist switch-it.shk

switch-it.po: $(DISK)
	$(CP2) create-disk-image switch-it.po 800k ProDOS
	$(CP2) copy $(DISK) src:gui:switch.dist switch-it.po

clean:
	rm switch-it.shk
	rm switch-it.po
	rm -r life.build

all: extract switch-it.shk switch-it.po
