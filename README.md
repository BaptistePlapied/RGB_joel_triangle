# RGB Triangle

A small C project that renders a rotating RGB triangle using barycentric coordinates.

The project features two rendering modes:

- **Terminal rendering:** Displays a rotating RGB triangle directly in the terminal using ANSI 24-bit colors.
- **GIF generation:** Generates individual PPM frames in C and combines them into an animated GIF using ImageMagick.
- **WEBP generation** : Generates a better result than GIF with 24-bit colors instead of 8-bit.

Inspired by [Tsoding](https://www.youtube.com/@Tsoding).

## Preview

### GIF

![RGB Triangle with gif](triangle.gif)

### WEBP

![RGB Triangle with webp](triangle.webp)

## Requirements

- GCC or Clang
- GNU Make
- ImageMagick (for GIF generation)
- A terminal supporting ANSI escape sequences and 24-bit RGB colors
- Unix-like environment

## Instructions

### Compilation

```bash
make
```

### Terminal animation

```bash
make run
```

### GIF generation

```bash
make gif
```

The generated GIF will be saved as `triangle.gif`.

### WEBP generation

```bash
make webp
```

The generated WEBP will be saved as `triangle.webp`.

## Customization

You can modify several parameters directly in `src/main.c`:

| Parameter | Description                 |
| --------- | --------------------------- |
| `W`       | Rendering width             |
| `H`       | Rendering height            |
| `radius`  | Triangle radius             |
| `angle`   | Initial rotation angle      |
| `clr_1`   | First vertex color          |
| `clr_2`   | Second vertex color         |
| `clr_3`   | Third vertex color          |
| `n_frame` | Number of frames in the GIF |
| `scale`   | Image scaling factor        |

**Important:** For the terminal rendering, make sure:

\[
radius < \min\left(\frac{W}{4},\frac{H}{2}\right)
\]

For the image rendering, make sure:

\[
radius < \min\left(\frac{W}{2},\frac{H}{2}\right)
\]

Feel free to experiment with different RGB values and animation settings!

## Concepts

This project explores:

- **Trigonometry:** Calculating triangle vertices and rotation.
- **Barycentric coordinates:** Determining whether a point lies inside the triangle.
- **Color interpolation:** Blending the RGB values of the three vertices.
- **ANSI escape sequences:** Rendering true-color graphics in the terminal.
- **PPM image format:** Generating image frames directly from C.
- **GIF and WEBP generation:** Combining the generated frames into an animation using ImageMagick.

## License

No license. Who would even want to reuse this, and what could possibly go wrong?
![stare](https://thumb.wikimedia.org/wikipedia/commons/thumb/9/98/Tom_Lea_-_2000_Yard_Stare.jpg/330px-Tom_Lea_-_2000_Yard_Stare.jpg)

> [!NOTE]
> Do whatever you want with it, but I'm no guarantor.
