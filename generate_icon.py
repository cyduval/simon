#!/usr/bin/env python3
from PIL import Image, ImageDraw
import os

os.makedirs('assets/icons', exist_ok=True)

def create_icon(size=1024):
    img = Image.new('RGBA', (size, size), (0, 0, 0, 0))
    draw = ImageDraw.Draw(img)
    
    # Fond avec dégradé (simulé avec des cercles)
    center = size // 2
    for r in range(center, 0, -2):
        ratio = r / center
        # Dégradé du violet foncé au noir
        color = (
            int(75 * ratio),  # R
            int(0 * ratio + 20),   # G
            int(130 * ratio + 50), # B
            255
        )
        draw.ellipse([center-r, center-r, center+r, center+r], fill=color)
    
    # Dessiner les 4 boutons Simon
    button_colors = [
        ((46, 125, 50), (102, 187, 106)),   # Vert
        ((198, 40, 40), (239, 83, 80)),     # Rouge
        ((249, 168, 37), (255, 238, 88)),   # Jaune
        ((21, 101, 192), (66, 165, 245)),   # Bleu
    ]
    
    # Taille et position des boutons
    btn_size = size * 0.28
    gap = size * 0.04
    offset = size * 0.18
    
    positions = [
        (center - btn_size - gap/2, center - btn_size - gap/2),  # Top-left (Vert)
        (center + gap/2, center - btn_size - gap/2),              # Top-right (Rouge)
        (center - btn_size - gap/2, center + gap/2),              # Bottom-left (Jaune)
        (center + gap/2, center + gap/2),                         # Bottom-right (Bleu)
    ]
    
    # Rayons pour les coins arrondis
    corner_radius = btn_size * 0.15
    outer_radius = btn_size * 0.85
    
    for i, (pos, colors) in enumerate(zip(positions, button_colors)):
        x, y = pos
        dark_color, light_color = colors
        
        # Déterminer quel coin est arrondi (extérieur)
        if i == 0:  # Top-left
            # Coin arrondi en haut à gauche
            draw.rounded_rectangle(
                [x, y, x + btn_size, y + btn_size],
                radius=corner_radius,
                fill=dark_color
            )
            # Arc pour le coin extérieur
            draw.pieslice(
                [x - outer_radius + btn_size, y - outer_radius + btn_size,
                 x + outer_radius + btn_size, y + outer_radius + btn_size],
                180, 270, fill=(0, 0, 0, 0)
            )
        elif i == 1:  # Top-right
            draw.rounded_rectangle(
                [x, y, x + btn_size, y + btn_size],
                radius=corner_radius,
                fill=dark_color
            )
        elif i == 2:  # Bottom-left
            draw.rounded_rectangle(
                [x, y, x + btn_size, y + btn_size],
                radius=corner_radius,
                fill=dark_color
            )
        else:  # Bottom-right
            draw.rounded_rectangle(
                [x, y, x + btn_size, y + btn_size],
                radius=corner_radius,
                fill=dark_color
            )
        
        # Effet de brillance (petit cercle clair)
        highlight_x = x + btn_size * 0.25
        highlight_y = y + btn_size * 0.25
        highlight_r = btn_size * 0.15
        draw.ellipse(
            [highlight_x - highlight_r, highlight_y - highlight_r,
             highlight_x + highlight_r, highlight_y + highlight_r],
            fill=(*light_color, 100)
        )
    
    # Cercle central (noir avec bordure)
    central_r = size * 0.12
    draw.ellipse(
        [center - central_r, center - central_r,
         center + central_r, center + central_r],
        fill=(20, 20, 30, 255),
        outline=(100, 100, 150, 255),
        width=int(size * 0.008)
    )
    
    # Texte "S" ou "X" au centre (simulé avec des lignes)
    # Dessiner un X stylisé
    x_size = central_r * 0.6
    x_width = int(size * 0.025)
    draw.line(
        [center - x_size, center - x_size, center + x_size, center + x_size],
        fill=(200, 150, 255, 255), width=x_width
    )
    draw.line(
        [center + x_size, center - x_size, center - x_size, center + x_size],
        fill=(200, 150, 255, 255), width=x_width
    )
    
    return img

# Créer l'icône principale
icon = create_icon(1024)
icon.save('assets/icons/icon.png')
print('Created: assets/icons/icon.png')

# Créer aussi une version pour le foreground (Android adaptive icons)
icon_fg = create_icon(1024)
icon_fg.save('assets/icons/icon_foreground.png')
print('Created: assets/icons/icon_foreground.png')

# Créer un fond pour les icônes adaptatives
bg = Image.new('RGBA', (1024, 1024), (30, 0, 50, 255))
bg.save('assets/icons/icon_background.png')
print('Created: assets/icons/icon_background.png')

print('\nAll icons generated successfully!')
