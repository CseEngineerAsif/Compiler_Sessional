first:
	bison -d -o parser.tab.c asif_32_lab5_parser.y
	flex asif_32_lab5.l
	gcc lex.yy.c parser.tab.c -o asif_32_lab5.exe
	.\asif_32_lab5.exe < input.txt
