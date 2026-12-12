from pathlib import Path
root = Path(__file__).resolve().parents[1]
path = root / 'vectors' / 'multiply.hex'
path.parent.mkdir(exist_ok=True)
with path.open('w') as f:
    for a in range(16):
        for b in range(16):
            f.write(f'{(a << 12) | (b << 8) | (a * b):04x}\n')
print(f'Wrote 256 independent Python golden vectors: {path}')
