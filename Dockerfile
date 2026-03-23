# Utiliser une image de base Python officielle [cite: 163]
FROM python:3.13-slim

# Définir le dossier de travail dans le conteneur
WORKDIR /app

# Copier le fichier de dépendances et les installer [cite: 163]
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copier tout le contenu du projet dans le conteneur [cite: 164]
COPY . .

# Spécifier le port 5000 [cite: 165]
EXPOSE 5000

# Commande pour lancer l'application [cite: 166]
CMD ["python", "app.py"]