# palette_shift.py
# Usage: python palette_shift.py input.pal

import sys

def right_shift_palette_in_place(input_file):
    try:
        # Read palette data as bytes
        with open(input_file, "rb") as f:
            data = bytearray(f.read())

        # Right shift each byte by 2 bits
        for i in range(len(data)):
            data[i] >>= 2  # modify in place

        # Overwrite the original file
        with open(input_file, "wb") as f:
            f.write(data)

        print(f"✅ Successfully right-shifted all bytes in '{input_file}' by 2 bits.")
        print(f"Total bytes processed: {len(data)}")

    except FileNotFoundError:
        print(f"❌ Error: '{input_file}' not found.")
    except Exception as e:
        print(f"❌ Unexpected error: {e}")

if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("Usage: python palette_shift.py <palette_file>")
    else:
        right_shift_palette_in_place(sys.argv[1])
