package com.ham.flipbackup

class Line(val text: String, val bold: Boolean = false)

/** [checked] draws a box; [verb] is what the OK key does, when that isn't Select. */
class Row(
    val label: String, val detail: String = "", val opens: Boolean = false,
    val checked: Boolean? = null, val verb: String = "Select", val action: () -> Unit,
)

/** [lines] sit above the rows, which then move to the bottom. */
class Screen(val title: String, val lines: () -> List<Line> = { emptyList() }, val rows: () -> List<Row>) { var selected = 0 }
