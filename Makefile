CFLAGS=-c -I.

all:  lab6-main.exe

lab6-main.exe:  BankRecord.o  lab6-main.o
	g++ BankRecord.o lab6-main.o  -o $@

BankRecord.o: BankRecord.cc BankRecord.h
	g++ $(CFLAGS) $<

lab6-main.o:  lab6-main.cc  BankRecord.h
	g++ $(CFLAGS) $<

clean:
	rm -f *.o *.exe

cleanwin:
	del *.o
	del *.exe


