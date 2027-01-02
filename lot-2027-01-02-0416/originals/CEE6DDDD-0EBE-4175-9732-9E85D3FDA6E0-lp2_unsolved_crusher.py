# -*- coding: utf-8 -*-
"""
LP2 Unsolved Crusher - Analyseur de fréquence et de coïncidence runique.
Outil de cryptanalyse froid, mathématique et systémique pour le Liber Primus.
"""

import sys
from collections import Counter

# Alphabet standard Gematria Primus (29 runes)
RUNES = "ᚠᚢᚦᚱᚳᚷᚹᚾᛁᛇᛈᛋᛏᛒᛖᛗᛝᛟᚪᚫᚣᛡᛞᛚᛠᚩᛇᛉᛊ"

def calculate_ic(text):
    """
    Calcule l'Indice de Coïncidence (IC) non normalisé.
    Pour un alphabet de 29 caractères :
    - Bruit blanc (aléatoire pur) : IC ≈ 1/29 ≈ 0.0345
    - Anglais en clair : IC ≈ 0.0667
    """
    clean_text = [char for char in text if char in RUNES]
    length = len(clean_text)
    if length <= 1:
        return 0.0
    
    counts = Counter(clean_text)
    numerator = sum(count * (count - 1) for count in counts.values())
    denominator = length * (length - 1)
    
    return numerator / denominator

def analyze_frequency(text):
    """
    Calcule la distribution fréquentielle absolue et en pourcentage.
    """
    clean_text = [char for char in text if char in RUNES]
    length = len(clean_text)
    if length == 0:
        return {}, 0
    
    counts = Counter(clean_text)
    freqs = {char: (count, (count / length) * 100) for char, count in counts.items()}
    # Trier par fréquence décroissante
    sorted_freqs = dict(sorted(freqs.items(), key=lambda item: item[1][0], reverse=True))
    return sorted_freqs, length

if __name__ == "__main__":
    # Échantillon runique réel de la Page 17 (0.jpg) du dépôt scream314
    sample_p17 = (
        "ᛋᚻᛖᚩᚷᛗᛡᚠᛋᚣᛖᛝᚳᚦᛄᚷᚫᚠᛄᛟᚩᚾᚦᚾᛖᚹᛒᚪᛋᛟᛇ"
        "ᛁᛝᚢᚾᚫᚷᛁᚦᚻᛒᚾᛡᛈᛒᚾᛇᛄᚦᚪᛝᚣᛉᛒᛞᛈᛖᛡᚠᛉᚷᚠᛋ"
        "ᛈᛏᚠᛈᚢᛝᚣᛝᛉᛡᚣᚻᛒᚢᚷᚩᛈᛝᚫᚦᛁᚫᚻᛉᚦᛈᚷᚣᚠᛝ"
        "ᚳᛄᚦᚪᛗᛁᛝᛁᛡᚣᚻᛇᛏᚻᚫᛡᛉᚣᛖᚢᛝᚳᚠᚾᛇᚦᛄᛁᚦᚦ"
        "ᛈᚣᛝᛠᚣᚾᛖᚣᛞᛉᛝᚹᛒᚳᛉᛞᛒᚠᛗᛏᚾᛖᛠᛄᚾᛚᚷᛒᛉᚷᚦ"
    )
    
    print("=" * 60)
    print("ANALYSE DE CRYPTANALYSE FROIDE : PAGE 17 (0.jpg)")
    print("=" * 60)
    
    ic = calculate_ic(sample_p17)
    freqs, length = analyze_frequency(sample_p17)
    
    print(f"Longueur du texte analysé : {length} runes")
    print(f"Indice de Coïncidence (IC) : {ic:.5f}")
    print(f"Baseline bruit blanc (1/29)  : {1/29:.5f}")
    print(f"Déviation statistique       : {ic - (1/29):+.5f}")
    print("-" * 60)
    print("Distribution des fréquences (Top 10) :")
    for r, (count, pct) in list(freqs.items())[:10]:
        print(f"  Rune: {r} | Occurrences: {count:2d} | Fréquence: {pct:5.2f}%")
    print("=" * 60)
