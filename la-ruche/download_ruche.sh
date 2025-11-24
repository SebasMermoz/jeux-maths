#!/bin/bash

# Script de téléchargement pour le jeu La Ruche
# Ce script télécharge tous les fichiers nécessaires pour jouer en local

echo "=== Téléchargement du jeu La Ruche ==="
echo ""

# Créer la structure de dossiers
echo "Création de la structure de dossiers..."
mkdir -p lib
mkdir -p fonts
mkdir -p img

# URL de base
BASE_URL="https://www.jeuxmaths.fr/jeuxhtml5/ruche/jeu"

# Téléchargement des bibliothèques JavaScript
echo ""
echo "Téléchargement des bibliothèques JavaScript..."
wget -q --show-progress -O lib/howler.min.js "$BASE_URL/lib/howler.min.js"
wget -q --show-progress -O lib/pako.min.js "$BASE_URL/lib/pako.min.js"
wget -q --show-progress -O lib/FileSaver.min.js "$BASE_URL/lib/FileSaver.min.js"

# Téléchargement du fichier principal du jeu
echo ""
echo "Téléchargement du fichier principal du jeu..."
wget -q --show-progress -O ruche.js "$BASE_URL/ruche.js"

# Téléchargement de la police (optionnel)
echo ""
echo "Téléchargement de la police..."
wget -q --show-progress -O fonts/comic.ttf "$BASE_URL/fonts/comic.ttf"

# Téléchargement des images
echo ""
echo "Téléchargement des images..."

# Liste des images à télécharger
images=(
    "bee1.png"
    "centrerot.png"
    "croix.png"
    "fullscreen.png"
    "hexa1.png"
    "hexa2.png"
    "hexaim.png"
    "ruche.png"
    "ruche0.png"
    "spider.png"
    "spider1.png"
    "spider2.png"
    "spider3.png"
)

# Télécharger chaque image
for img in "${images[@]}"; do
    echo "  -> $img"
    wget -q --show-progress -O "img/$img" "$BASE_URL/img/$img" 2>/dev/null || echo "    Erreur: impossible de télécharger $img"
done

# Copions le fichier fullscreen.png vers fullscreenf.png
echo ""
echo "Copions le fichier fullscreen.png vers fullscreenf.png..."
cp "img/fullscreen.png" "img/fullscreenf.png"

# Création du fichier HTML
echo ""
echo "Création du fichier HTML..."
cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta id="viewport" name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>Jeu de maths : La ruche</title>
    
    <!-- Bibliothèques nécessaires -->
    <script type="text/javascript" src="./lib/howler.min.js"></script>
    <script type="text/javascript" src="./lib/pako.min.js"></script>
    <script type="text/javascript" src="./lib/FileSaver.min.js"></script>
    <script type="text/javascript" src="./ruche.js"></script>
    
    <script>
        // Désactiver le scroll
        function disableScroll(e){	
            if (e.keyCode) {
                /^(32|37|38|39|40|9|8)$/.test(e.keyCode) && e.preventDefault();
            } else {
                e.preventDefault();
            }
        }
        window.addEventListener("keydown", disableScroll, false);
        window.addEventListener("touchmove", function (event) { 
            event.preventDefault(); 
        }, false);
        
        // Ajustement pour les écrans haute résolution
        if (typeof window.devicePixelRatio != 'undefined' && window.devicePixelRatio > 2) {
            var meta = document.getElementById("viewport");
            meta.setAttribute('content', 'width=device-width, initial-scale=' + (2 / window.devicePixelRatio) + ', user-scalable=no');
        }
    </script>
    
    <style>
        body {
            margin: 0;
            padding: 0;
            overflow: hidden;
            background: #ffffff;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            font-family: Arial, sans-serif;
        }
        
        #openfl-content { 
            background: #ffffff; 
            width: 100%; 
            height: 100%; 
        }
        
        @font-face {
            font-family: 'Comic Sans MS';
            src: url('fonts/comic.ttf') format('truetype');
            font-weight: normal;
            font-style: normal;
        }
        
        h1 {
            text-align: center;
            color: #333;
            margin: 20px 0;
        }
        
        .container {
            width: 100%;
            max-width: 800px;
        }
    </style>
</head>
<body>
    <noscript>Cette page utilise JavaScript. Activez JavaScript dans votre navigateur pour visualiser cette page.</noscript>
    
    <div class="container">
        <h1>La Ruche</h1>
        <div id="openfl-content"></div>
    </div>
    
    <script type="text/javascript">
        // Initialisation du jeu
        lime.embed("ruche", "openfl-content", 800, 600, { parameters: {} });
    </script>
</body>
</html>
EOF

echo ""
echo "=== Téléchargement terminé! ==="
echo ""
echo "Structure créée:"
echo "  ├── index.html"
echo "  ├── ruche.js"
echo "  ├── lib/"
echo "  │   ├── howler.min.js"
echo "  │   ├── pako.min.js"
echo "  │   └── FileSaver.min.js"
echo "  ├── fonts/"
echo "  │   └── comic.ttf"
echo "  └── img/"
echo "      └── [images du jeu]"
echo ""
echo "Pour lancer le jeu:"
echo "  1. Ouvrez un serveur local: python -m http.server 8000"
echo "  2. Ouvrez votre navigateur: http://localhost:8000"
echo ""
