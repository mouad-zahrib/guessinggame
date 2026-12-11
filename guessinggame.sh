#!/bin/bash
# guessinggame.sh
# Jeu : deviner le nombre de fichiers du répertoire actuel

# Fonction : retourne le nombre de fichiers du répertoire actuel
compter_fichiers() {
    ls -1 | wc -l
}

nb_fichiers=$(compter_fichiers)

echo "Bienvenue dans le jeu de devinette !"
echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"

while true
do
    read -p "Entrez votre estimation : " reponse

    if ! [[ "$reponse" =~ ^[0-9]+$ ]]
    then
        echo "Veuillez entrer un nombre entier positif."
    elif [ "$reponse" -lt "$nb_fichiers" ]
    then
        echo "Trop bas ! Essayez encore."
    elif [ "$reponse" -gt "$nb_fichiers" ]
    then
        echo "Trop haut ! Essayez encore."
    else
        echo "Félicitations ! Il y a bien $nb_fichiers fichiers."
        break
    fi
done

echo "Merci d'avoir joué !"
