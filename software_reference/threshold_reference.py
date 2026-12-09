"""Python reference for the RTL dark-pixel threshold primitive."""


def flag_dark_pixels(pixels: list[int], threshold: int) -> tuple[list[bool], int]:
    if not 0 <= threshold <= 255:
        raise ValueError("threshold must be in the range 0..255")
    if any(not isinstance(pixel, int) or not 0 <= pixel <= 255 for pixel in pixels):
        raise ValueError("all pixels must be 8-bit integer values")
    flags = [pixel < threshold for pixel in pixels]
    return flags, sum(flags)
