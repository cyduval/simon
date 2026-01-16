#!/usr/bin/env python3
"""
Script pour générer les images du Play Store pour Simon X.

Dimensions requises par Google Play Store:
- Feature Graphic: 1024 x 500 px (obligatoire)
- Phone Screenshots: 1080 x 1920 px (min 2, max 8)
- Icon: 512 x 512 px (obligatoire)
- TV Banner: 1280 x 720 px (si TV app)
- Wear Screenshots: 384 x 384 px (si Wear app)

Ce script génère:
1. feature_graphic.png (1024x500) - Image principale promotionnelle
2. icon_512.png (512x512) - Icône haute résolution
3. screenshot_1.png à screenshot_4.png (1080x1920) - Captures d'écran simulées
"""

from PIL import Image, ImageDraw, ImageFont, ImageFilter
import math
import os

# Couleurs du jeu
COLORS = {
    'green': '#2E7D32',
    'red': '#C62828',
    'yellow': '#F9A825',
    'blue': '#1565C0',
    'purple': '#6A1B9A',
    'orange': '#E65100',
    'cyan': '#00838F',
    'pink': '#C2185B',
    'brown': '#4E342E',
    'grey': '#37474F',
}

ACTIVE_COLORS = {
    'green': '#66BB6A',
    'red': '#EF5350',
    'yellow': '#FFEE58',
    'blue': '#42A5F5',
    'purple': '#AB47BC',
    'orange': '#FF9800',
    'cyan': '#26C6DA',
    'pink': '#EC407A',
    'brown': '#8D6E63',
    'grey': '#78909C',
}

GAME_COLORS = ['#2E7D32', '#C62828', '#F9A825', '#1565C0', '#6A1B9A', '#E65100', '#00838F', '#C2185B', '#4E342E', '#37474F']
ACTIVE_GAME_COLORS = ['#66BB6A', '#EF5350', '#FFEE58', '#42A5F5', '#AB47BC', '#FF9800', '#26C6DA', '#EC407A', '#8D6E63', '#78909C']

BG_TOP = '#4A148C'  # deepPurple.shade900
BG_BOTTOM = '#000000'

def hex_to_rgb(hex_color):
    hex_color = hex_color.lstrip('#')
    return tuple(int(hex_color[i:i+2], 16) for i in (0, 2, 4))

def create_gradient(width, height, color1, color2):
    """Crée un dégradé vertical."""
    img = Image.new('RGB', (width, height))
    draw = ImageDraw.Draw(img)
    
    r1, g1, b1 = hex_to_rgb(color1)
    r2, g2, b2 = hex_to_rgb(color2)
    
    for y in range(height):
        ratio = y / height
        r = int(r1 + (r2 - r1) * ratio)
        g = int(g1 + (g2 - g1) * ratio)
        b = int(b1 + (b2 - b1) * ratio)
        draw.line([(0, y), (width, y)], fill=(r, g, b))
    
    return img

def draw_rounded_rect(draw, coords, radius, fill, outline=None, width=1):
    """Dessine un rectangle arrondi."""
    x1, y1, x2, y2 = coords
    draw.rounded_rectangle([x1, y1, x2, y2], radius=radius, fill=fill, outline=outline, width=width)

def draw_circle(draw, center, radius, fill, outline=None, width=1):
    """Dessine un cercle."""
    x, y = center
    draw.ellipse([x - radius, y - radius, x + radius, y + radius], fill=fill, outline=outline, width=width)

def draw_simon_buttons_classic(draw, center_x, center_y, size, active_index=-1):
    """Dessine les 4 boutons classiques."""
    button_size = size * 0.42
    gap = size * 0.04
    
    positions = [
        (center_x - button_size/2 - gap/2, center_y - button_size/2 - gap/2),  # top-left
        (center_x + gap/2, center_y - button_size/2 - gap/2),  # top-right
        (center_x - button_size/2 - gap/2, center_y + gap/2),  # bottom-left
        (center_x + gap/2, center_y + gap/2),  # bottom-right
    ]
    
    for i, (x, y) in enumerate(positions):
        color = ACTIVE_GAME_COLORS[i] if i == active_index else GAME_COLORS[i]
        draw_rounded_rect(draw, 
                         (x, y, x + button_size, y + button_size), 
                         radius=int(button_size * 0.3),
                         fill=hex_to_rgb(color))

def draw_simon_buttons_circular(draw, center_x, center_y, size, color_count, active_index=-1):
    """Dessine les boutons en cercle."""
    radius = size * 0.35
    button_radius = size / (9 if color_count > 6 else 8)
    
    for i in range(color_count):
        angle = (2 * math.pi * i / color_count) - math.pi / 2
        x = center_x + radius * math.cos(angle)
        y = center_y + radius * math.sin(angle)
        
        color = ACTIVE_GAME_COLORS[i] if i == active_index else GAME_COLORS[i]
        draw_circle(draw, (x, y), button_radius, fill=hex_to_rgb(color))

def draw_score_circle(draw, center_x, center_y, radius, score, text=""):
    """Dessine le cercle de score au centre."""
    # Cercle noir avec bordure
    draw_circle(draw, (center_x, center_y), radius, fill=(0, 0, 0, 200), outline=(255, 255, 255, 80), width=3)
    
    # Score
    try:
        font_large = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", int(radius * 0.8))
        font_small = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", int(radius * 0.25))
    except:
        font_large = ImageFont.load_default()
        font_small = ImageFont.load_default()
    
    # Texte du score
    score_text = str(score)
    bbox = draw.textbbox((0, 0), score_text, font=font_large)
    text_width = bbox[2] - bbox[0]
    text_height = bbox[3] - bbox[1]
    draw.text((center_x - text_width/2, center_y - text_height/2 - radius*0.1), 
              score_text, fill=(255, 255, 255), font=font_large)
    
    # Texte secondaire
    if text:
        bbox = draw.textbbox((0, 0), text, font=font_small)
        text_width = bbox[2] - bbox[0]
        draw.text((center_x - text_width/2, center_y + radius * 0.3), 
                  text, fill=(255, 255, 255, 180), font=font_small)

def add_glow(img, intensity=1.5):
    """Ajoute un effet de glow."""
    glow = img.filter(ImageFilter.GaussianBlur(radius=20))
    return Image.blend(img, glow, 0.3)

def create_feature_graphic():
    """Crée le Feature Graphic (1024x500)."""
    width, height = 1024, 500
    img = create_gradient(width, height, BG_TOP, BG_BOTTOM)
    draw = ImageDraw.Draw(img)
    
    # Titre SIMON X
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 80)
        subtitle_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 24)
    except:
        title_font = ImageFont.load_default()
        subtitle_font = ImageFont.load_default()
    
    # Dessiner les boutons à gauche
    draw_simon_buttons_classic(draw, 200, 250, 300, active_index=1)
    
    # Titre à droite
    title = "SIMON X"
    bbox = draw.textbbox((0, 0), title, font=title_font)
    title_width = bbox[2] - bbox[0]
    draw.text((650 - title_width/2, 180), title, fill=(255, 255, 255), font=title_font)
    
    subtitle = "TEST YOUR MEMORY"
    bbox = draw.textbbox((0, 0), subtitle, font=subtitle_font)
    subtitle_width = bbox[2] - bbox[0]
    draw.text((650 - subtitle_width/2, 280), subtitle, fill=(200, 200, 200), font=subtitle_font)
    
    # Dessiner quelques boutons circulaires à droite (décoratif)
    for i, (x, y) in enumerate([(900, 100), (950, 400), (850, 450)]):
        color = ACTIVE_GAME_COLORS[i + 4]
        draw_circle(draw, (x, y), 30, fill=hex_to_rgb(color))
    
    img.save('playstore/feature_graphic.png')
    print("✓ feature_graphic.png (1024x500)")

def create_icon_512():
    """Crée l'icône 512x512."""
    size = 512
    img = create_gradient(size, size, BG_TOP, BG_BOTTOM)
    draw = ImageDraw.Draw(img)
    
    # Dessiner les 4 boutons Simon
    button_size = 180
    gap = 20
    start_x = (size - 2 * button_size - gap) / 2
    start_y = (size - 2 * button_size - gap) / 2
    
    positions = [
        (start_x, start_y),
        (start_x + button_size + gap, start_y),
        (start_x, start_y + button_size + gap),
        (start_x + button_size + gap, start_y + button_size + gap),
    ]
    
    radii = [
        (80, 20, 20, 20),  # top-left
        (20, 80, 20, 20),  # top-right
        (20, 20, 80, 20),  # bottom-left
        (20, 20, 20, 80),  # bottom-right
    ]
    
    for i, ((x, y), radius_corners) in enumerate(zip(positions, radii)):
        color = GAME_COLORS[i]
        # Utiliser un rounded_rectangle simple
        draw_rounded_rect(draw, 
                         (x, y, x + button_size, y + button_size), 
                         radius=60,
                         fill=hex_to_rgb(color))
    
    img.save('playstore/icon_512.png')
    print("✓ icon_512.png (512x512)")

def create_screenshot(filename, title, subtitle, color_count, score, active_index=-1, status_text="YOUR TURN!"):
    """Crée une capture d'écran simulée (1080x1920)."""
    width, height = 1080, 1920
    img = create_gradient(width, height, BG_TOP, BG_BOTTOM)
    draw = ImageDraw.Draw(img)
    
    try:
        title_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 48)
        mode_font = ImageFont.truetype("/System/Library/Fonts/Helvetica.ttc", 36)
    except:
        title_font = ImageFont.load_default()
        mode_font = ImageFont.load_default()
    
    # Header avec nom du mode
    bbox = draw.textbbox((0, 0), title, font=mode_font)
    title_width = bbox[2] - bbox[0]
    draw.text((width/2 - title_width/2, 100), title, fill=(255, 255, 255), font=mode_font)
    
    # Zone de jeu
    game_size = 800
    center_x = width / 2
    center_y = height / 2
    
    if color_count == 4:
        draw_simon_buttons_classic(draw, center_x, center_y, game_size, active_index)
    else:
        draw_simon_buttons_circular(draw, center_x, center_y, game_size, color_count, active_index)
    
    # Score au centre
    draw_score_circle(draw, center_x, center_y, 80, score, status_text)
    
    # Subtitle en bas
    bbox = draw.textbbox((0, 0), subtitle, font=title_font)
    subtitle_width = bbox[2] - bbox[0]
    draw.text((width/2 - subtitle_width/2, height - 200), subtitle, fill=(200, 200, 200), font=title_font)
    
    img.save(f'playstore/{filename}')
    print(f"✓ {filename} (1080x1920)")

def create_all_screenshots():
    """Crée toutes les captures d'écran."""
    # Screenshot 1: Mode Classique
    create_screenshot('screenshot_1.png', 'Classic', 'SIMON X', 4, 5, active_index=1, status_text="YOUR TURN!")
    
    # Screenshot 2: Mode Avancé I (6 couleurs)
    create_screenshot('screenshot_2.png', 'Advanced I', 'SIMON X', 6, 8, active_index=3, status_text="WATCH")
    
    # Screenshot 3: Mode Avancé II (8 couleurs)
    create_screenshot('screenshot_3.png', 'Advanced II', 'SIMON X', 8, 12, active_index=5, status_text="YOUR TURN!")
    
    # Screenshot 4: Mode Expert (10 couleurs)
    create_screenshot('screenshot_4.png', 'Expert', 'SIMON X', 10, 15, active_index=7, status_text="WATCH")

def main():
    """Fonction principale."""
    print("Génération des images Play Store pour Simon X...")
    print("=" * 50)
    
    # Vérifier que Pillow est installé
    try:
        from PIL import Image
    except ImportError:
        print("ERREUR: Pillow n'est pas installé.")
        print("Installez-le avec: pip install Pillow")
        return
    
    # Créer le dossier s'il n'existe pas
    os.makedirs('playstore', exist_ok=True)
    
    # Générer les images
    create_feature_graphic()
    create_icon_512()
    create_all_screenshots()
    
    print("=" * 50)
    print("✅ Toutes les images ont été générées dans le dossier 'playstore/'")
    print()
    print("Dimensions générées:")
    print("  - feature_graphic.png: 1024 x 500 px (Feature Graphic)")
    print("  - icon_512.png: 512 x 512 px (Hi-res Icon)")
    print("  - screenshot_1.png: 1080 x 1920 px (Classic mode)")
    print("  - screenshot_2.png: 1080 x 1920 px (Advanced I)")
    print("  - screenshot_3.png: 1080 x 1920 px (Advanced II)")
    print("  - screenshot_4.png: 1080 x 1920 px (Expert mode)")

if __name__ == '__main__':
    main()
