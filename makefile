.PHONY: all clean

all:
	echo "# Guessing Game" > README.md
	echo "" >> README.md
	echo "Date et heure de make : $$(date)" >> README.md
	echo "" >> README.md
	echo "Nombre de lignes de code dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md

clean:
	rm -f README.md
