all: README.md

README.md: guessinggame.sh
	echo "# Guessing Game Project" > README.md
	echo "" >> README.md
	echo "## Date and Time Make Was Run" >> README.md
	date >> README.md
	echo "" >> README.md
	echo "## Lines of Code in guessinggame.sh" >> README.md
	wc -l < guessinggame.sh | tr -d ' ' >> README.md

clean:
	rm -f README.md