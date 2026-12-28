package com.ham.flipmusic

import kotlin.math.pow

/** Background colors, top then bottom, for a cover's [pixels] in reading order. Dark enough for white text. */
fun coverTint(pixels: IntArray): IntArray {
    val half = pixels.size / 2
    return intArrayOf(readableTint(pixels, 0, half), readableTint(pixels, half, pixels.size))
}

/** Averages the pixels, favoring vivid ones so the result isn't muddy, then darkens it. */
private fun readableTint(pixels: IntArray, from: Int, to: Int): Int {
    val sum = DoubleArray(3)
    var total = 0.0
    for (i in from until to) {
        val rgb = channels(pixels[i])
        val weight = 0.1 + (rgb.max() - rgb.min()) / 255.0
        for (c in 0..2) sum[c] += rgb[c] * weight
        total += weight
    }
    var color = pack(sum.map { it / total })
    while (contrastWithWhite(color) < 7) color = pack(channels(color).map { it * 0.95 })
    return color
}

internal fun channels(color: Int) = listOf(color shr 16 and 255, color shr 8 and 255, color and 255)

internal fun pack(rgb: List<Double>) = rgb.fold(255) { all, c -> (all shl 8) or c.toInt() }

/** The WCAG contrast ratio, where 7 is the strictest standard for small text. */
fun contrastWithWhite(color: Int): Double {
    val (r, g, b) = channels(color).map { val c = it / 255.0; if (c <= 0.03928) c / 12.92 else ((c + 0.055) / 1.055).pow(2.4) }
    return 1.05 / (0.2126 * r + 0.7152 * g + 0.0722 * b + 0.05)
}
