package com.ham.flipmusic

/** Blurs a [size] by [size] cover and darkens it until white text is readable over its brightest spot. */
fun blurredBackdrop(pixels: IntArray, size: Int, radius: Int = 2): IntArray {
    // Three box blurs in each direction come close to a smooth Gaussian blur.
    var blurred = pixels
    repeat(3) { blurred = blurRows(blurRows(blurred, size, radius), size, radius) }
    val brightest = blurred.minByOrNull { contrastWithWhite(it) } ?: return blurred
    var keep = 0.62
    while (contrastWithWhite(dim(brightest, keep)) < 4.5) keep *= 0.95
    return IntArray(blurred.size) { dim(blurred[it], keep) }
}

private fun dim(color: Int, keep: Double) = pack(channels(color).map { it * keep })

/** Averages along each row and returns the result turned on its side, so a second call does the columns. */
private fun blurRows(from: IntArray, size: Int, radius: Int): IntArray {
    val to = IntArray(from.size)
    for (y in 0 until size) for (x in 0 until size) {
        var r = 0; var g = 0; var b = 0
        for (dx in -radius..radius) {
            val c = from[y * size + (x + dx).coerceIn(0, size - 1)]
            r += c shr 16 and 255; g += c shr 8 and 255; b += c and 255
        }
        val n = 2 * radius + 1
        to[x * size + y] = (255 shl 24) or (r / n shl 16) or (g / n shl 8) or (b / n)
    }
    return to
}
