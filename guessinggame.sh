#!/usr/bin/env bash
# Jeu : deviner le nombre de fichiers dans le répertoire actuel

# Compte les fichiers ordinaires (hors fichiers cachés et dossiers)
function count_files {
    find . -maxdepth 1 -type f ! -name '.*' | wc -l
}
answer=$(count_files)
echo "Bienvenue dans le jeu de devinettes !"
while true
do
    echo "Combien de fichiers y a-t-il dans le répertoire actuel ?"
    read -r guess || exit 1
    if [[ ! $guess =~ ^[0-9]+$ ]]
    then
        echo "Veuillez saisir un nombre entier positif."
    elif (( 10#$guess < answer ))
    then
        echo "Votre estimation est trop basse. Essayez encore."
    elif (( 10#$guess > answer ))
    then
        echo "Votre estimation est trop haute. Essayez encore."
    else
        echo "Félicitations ! Vous avez trouvé la bonne réponse."
        break
    fi
done
