import struct
import random
import os

# Dossier de sortie
os.makedirs("corpus_tj3save", exist_ok=True)

# Paramètres de formats valides dans ton harness
pixel_formats = [0, 1, 2, 3]  # correspond à TJPF_RGB, GRAY, BGR, RGBX dans ton map

for i in range(10):
    width = random.randint(8, 128)
    height = random.randint(8, 128)
    pixel_format = random.choice(pixel_formats)
    channels = [3, 1, 3, 4][pixel_format]  # Nombre de canaux selon format

    pitch = width * channels * 2  # 2 = sizeof(short)
    buffer_size = pitch * height

    # En-tête binaire : width (2 bytes), height (2), pixelFormat (1)
    header = struct.pack("<HHB", width, height, pixel_format)

    # Données image 16-bit
    image_data = [random.randint(0, 65535) for _ in range(width * height * channels)]
    buffer = struct.pack("<" + "H" * len(image_data), *image_data)

    seed = header + buffer

    # Écriture du seed
    with open(f"corpus_tj3save/seed_{i}.bin", "wb") as f:
        f.write(seed)

print("✅ 10 seeds generated in ./corpus_tj3save/")
