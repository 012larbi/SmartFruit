# Instructions pour le modèle TFLite

## Pour faire fonctionner la classification de fruits :

1. **Entraînez votre modèle** en Python avec TensorFlow/Keras (CNN ou ANN)
2. **Convertissez-le en TFLite** :
```python
import tensorflow as tf

# Charger votre modèle Keras
model = tf.keras.models.load_model('votre_modele.h5')

# Convertir en TFLite
converter = tf.lite.TFLiteConverter.from_keras_model(model)
tflite_model = converter.convert()

# Sauvegarder
with open('fruit_model.tflite', 'wb') as f:
    f.write(tflite_model)
```

3. **Placez le fichier** `fruit_model.tflite` dans ce dossier (assets/models/)

4. **Mettez à jour labels.txt** avec vos classes de fruits (un par ligne)

## Spécifications attendues :
- **Taille d'entrée** : 224x224 pixels (RGB)
- **Sortie** : Probabilités pour chaque classe de fruit
- **Format** : TensorFlow Lite (.tflite)

