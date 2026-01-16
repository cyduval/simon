#!/usr/bin/env python3
import struct
import math
import wave
import os

os.makedirs('assets/sounds', exist_ok=True)

def generate_tone(filename, frequency, duration=0.3, sample_rate=44100, volume=0.7):
    n_samples = int(sample_rate * duration)
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)
        wav_file.setsampwidth(2)
        wav_file.setframerate(sample_rate)
        for i in range(n_samples):
            t = i / sample_rate
            envelope = 1.0
            attack = 0.01
            release = 0.05
            if t < attack:
                envelope = t / attack
            elif t > duration - release:
                envelope = (duration - t) / release
            value = volume * envelope * math.sin(2 * math.pi * frequency * t)
            packed = struct.pack('<h', int(value * 32767))
            wav_file.writeframes(packed)

def generate_success(filename, sample_rate=44100, volume=0.6):
    frequencies = [523.25, 659.25, 783.99]
    duration_per_note = 0.15
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)
        wav_file.setsampwidth(2)
        wav_file.setframerate(sample_rate)
        for freq in frequencies:
            n_samples = int(sample_rate * duration_per_note)
            for i in range(n_samples):
                t = i / sample_rate
                envelope = 1.0
                if t < 0.01:
                    envelope = t / 0.01
                elif t > duration_per_note - 0.02:
                    envelope = (duration_per_note - t) / 0.02
                value = volume * envelope * math.sin(2 * math.pi * freq * t)
                packed = struct.pack('<h', int(value * 32767))
                wav_file.writeframes(packed)

def generate_fail(filename, sample_rate=44100, volume=0.6):
    with wave.open(filename, 'w') as wav_file:
        wav_file.setnchannels(1)
        wav_file.setsampwidth(2)
        wav_file.setframerate(sample_rate)
        duration = 0.5
        n_samples = int(sample_rate * duration)
        for i in range(n_samples):
            t = i / sample_rate
            freq = 400 - (200 * t / duration)
            envelope = 1.0 - (t / duration) * 0.5
            if t < 0.01:
                envelope *= t / 0.01
            value = volume * envelope * math.sin(2 * math.pi * freq * t)
            packed = struct.pack('<h', int(value * 32767))
            wav_file.writeframes(packed)

frequencies = [261.63, 293.66, 329.63, 349.23, 392.00, 440.00, 493.88, 523.25, 587.33, 659.25]

for i, freq in enumerate(frequencies):
    filename = f'assets/sounds/tone_{i}.wav'
    generate_tone(filename, freq)
    print(f'Created: {filename}')

generate_success('assets/sounds/success.wav')
print('Created: assets/sounds/success.wav')

generate_fail('assets/sounds/fail.wav')
print('Created: assets/sounds/fail.wav')

print('\nAll sounds generated successfully!')
