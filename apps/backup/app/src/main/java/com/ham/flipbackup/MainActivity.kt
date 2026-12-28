package com.ham.flipbackup

import android.Manifest
import android.app.Activity
import android.content.Intent
import android.graphics.Typeface
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.text.SpannableStringBuilder
import android.text.Spanned
import android.text.style.StyleSpan
import android.util.Log
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.widget.AdapterView
import android.widget.BaseAdapter
import android.widget.LinearLayout
import android.widget.ListView
import android.widget.ScrollView
import android.widget.TextView
import android.widget.Toast

private const val CARD_ACCESS = 1
private const val CARD_ACCESS_THEN_BACK_UP = 2
private const val PERMISSIONS = 3
private const val ITEM_PERMISSIONS = 4

/** Draws the current list, routes the keys and does the slow work. What the lists hold is in [Menus]. */
class MainActivity : Activity() {
    private val stack = ArrayList<Screen>()
    private var rows: List<Row> = emptyList()
    private val list by lazy { findViewById<ListView>(R.id.list) }
    private val linesView by lazy { findViewById<TextView>(R.id.lines) }
    private val linesScroll by lazy { findViewById<ScrollView>(R.id.lines_scroll) }
    private val menus by lazy { Menus(this) }
    val card by lazy { BackupCard(this) }
    private val main = Handler(Looper.getMainLooper())
    private var busy = false

    /** Waiting for Android's access question. */
    private var turningOn: BackupItem? = null

    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        setContentView(R.layout.activity_main)
        // Android reserves room for on-screen buttons this phone doesn't have.
        window.decorView.setOnApplyWindowInsetsListener { view, insets ->
            view.onApplyWindowInsets(insets.replaceSystemWindowInsets(insets.systemWindowInsetLeft, insets.systemWindowInsetTop, insets.systemWindowInsetRight, 0))
        }
        list.adapter = adapter
        list.setOnItemClickListener { _, _, position, _ -> choose(position) }
        list.onItemSelectedListener = object : AdapterView.OnItemSelectedListener {
            override fun onItemSelected(parent: AdapterView<*>?, view: View?, position: Int, id: Long) = drawKeys()
            override fun onNothingSelected(parent: AdapterView<*>?) = drawKeys()
        }
        stack.add(menus.main())
        BackupJob.start(this)
        val wanted = arrayOf(Manifest.permission.READ_CONTACTS, Manifest.permission.READ_EXTERNAL_STORAGE, Manifest.permission.WRITE_EXTERNAL_STORAGE)
        if (wanted.any { !hasPermission(this, it) }) requestPermissions(wanted, PERMISSIONS)
    }

    override fun onResume() {
        super.onResume()
        draw()
    }

    override fun onRequestPermissionsResult(code: Int, names: Array<String>, results: IntArray) {
        val item = turningOn.takeIf { code == ITEM_PERMISSIONS }
        if (item != null && item.problem(this) == null) Settings(this).setOn(item, true)
        else if (item != null) say("Android didn’t allow it")
        draw()
    }

    fun turnOn(item: BackupItem) {
        val needed = item.permissions.filter { !hasPermission(this, it) }
        if (needed.isEmpty()) {
            Settings(this).setOn(item, true)
            return draw()
        }
        turningOn = item
        requestPermissions(needed.toTypedArray(), ITEM_PERMISSIONS)
    }

    // Backing up and restoring

    fun backUp() {
        if (card.hasCard && !card.canWrite) return askForCard(CARD_ACCESS_THEN_BACK_UP)
        val settings = Settings(this)
        val items = backupItems(this).filter(settings::isOn)
        work({ makeBackup(this, items) }) { outcome ->
            FailureNotice.update(this, outcome)
            say(outcome.message)
            draw()
        }
    }

    fun askForCard(code: Int = CARD_ACCESS) {
        if (!card.hasCard) return say("No SD card")
        @Suppress("DEPRECATION")
        card.accessRequest()?.let { startActivityForResult(it, code) } ?: say("Can’t write to this SD card")
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(code: Int, result: Int, data: Intent?) {
        if (code != CARD_ACCESS && code != CARD_ACCESS_THEN_BACK_UP) return
        val tree = data?.data?.takeIf { result == RESULT_OK } ?: return say("Backup needs access to the card")
        card.allowed(tree)
        if (code == CARD_ACCESS_THEN_BACK_UP) backUp()
    }

    /** Saves what's here now, then restores [chosen]. Contacts go last, since Android's own app takes over for those. */
    fun restore(usual: List<BackupItem>, chosen: List<RestoreStep>) {
        if (card.hasCard && !card.canWrite) return askForCard()
        var contacts: List<String> = emptyList()
        work({
            val safety = makeBackup(this, (usual + chosen.map { it.item }).distinctBy { it.id })
            val unsaved = chosen.filter { it.item.id in safety.missed }
            if (unsaved.isNotEmpty()) return@work listOf(Line("Nothing was restored.", true), Line("Couldn’t back up what you have now first: ${safety.message}."))
            chosen.map { step ->
                when (val item = step.item) {
                    ContactsItem -> {
                        contacts = ContactsItem.missing(this, step.saved)
                        Line("Contacts: sent ${contacts.size} to the Contacts app")
                    }
                    else -> try { Line("${item.label}: ${item.restore(this, step.saved)}") } catch (e: Exception) {
                        Log.e("FlipBackup", "Couldn't restore ${item.label}", e)
                        Line("${item.label}: ${if (item is AppItem) "failed, not changed" else "couldn’t add everything"}", true)
                    }
                }
            }
        }) { results ->
            home()
            open(menus.finished(results))
            if (contacts.isNotEmpty()) addContacts(contacts)
        }
    }

    private fun addContacts(cards: List<String>) {
        RestoreFileProvider.file(this).writeText(joinVCards(cards))
        val open = Intent(Intent.ACTION_VIEW).setDataAndType(RestoreFileProvider.URI, "text/x-vcard").addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION)
        try {
            startActivity(open)
        } catch (e: Exception) {
            Log.w("FlipBackup", "No app adds contacts", e)
            say("No app here can add contacts")
        }
    }

    /** Runs [slow] off the main thread, one at a time. */
    fun <T> work(slow: () -> T, done: (T) -> Unit) {
        if (busy) return
        busy = true
        drawKeys()
        Thread {
            val result = try { Result.success(slow()) } catch (e: Exception) { Result.failure(e) }
            main.post {
                busy = false
                if (isDestroyed) return@post
                drawKeys()
                result.onSuccess(done).onFailure {
                    Log.e("FlipBackup", "Couldn't finish", it)
                    say("That didn’t work")
                }
            }
        }.start()
    }

    fun say(text: String) = Toast.makeText(this, text, Toast.LENGTH_SHORT).show()

    // Lists and keys

    fun open(screen: Screen) {
        stack.add(screen)
        draw()
    }

    fun home() {
        while (stack.size > 1) stack.removeAt(stack.lastIndex)
        draw()
    }

    private fun back() {
        if (busy) return
        if (stack.size == 1) return finish()
        stack.removeAt(stack.lastIndex)
        draw()
    }

    fun draw() {
        val screen = stack.last()
        rows = screen.rows()
        findViewById<TextView>(R.id.title).text = screen.title
        val lines = screen.lines()
        linesView.text = SpannableStringBuilder().apply {
            lines.forEachIndexed { i, line ->
                if (i > 0) append("\n")
                append(line.text, StyleSpan(if (line.bold) Typeface.BOLD else Typeface.NORMAL), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE)
            }
        }
        linesScroll.scrollTo(0, 0)
        linesScroll.visibility = if (lines.isEmpty()) View.GONE else View.VISIBLE
        (list.layoutParams as LinearLayout.LayoutParams).let {
            it.weight = if (lines.isEmpty()) 1f else 0f
            it.height = if (lines.isEmpty()) 0 else rows.size * resources.getDimensionPixelSize(R.dimen.row)
        }
        list.requestLayout()
        adapter.notifyDataSetChanged()
        list.setSelection(screen.selected.coerceIn(0, maxOf(rows.lastIndex, 0)))
        list.requestFocus()
        drawKeys()
    }

    private fun drawKeys() {
        findViewById<TextView>(R.id.select).text = if (busy) "Working…" else rows.getOrNull(list.selectedItemPosition)?.verb ?: "Select"
    }

    private fun choose(position: Int) {
        val row = rows.getOrNull(position) ?: return
        if (busy) return
        stack.last().selected = position
        row.action()
    }

    /** Down shows the rest of the text before it moves to the next row, so nothing is agreed to unread. */
    private fun scrollLines(code: Int): Boolean {
        if (linesScroll.visibility != View.VISIBLE) return false
        val most = maxOf(0, linesView.height - linesScroll.height)
        val step = 2 * linesView.lineHeight
        val to = when {
            code == KeyEvent.KEYCODE_DPAD_DOWN -> minOf(most, linesScroll.scrollY + step)
            code == KeyEvent.KEYCODE_DPAD_UP && list.selectedItemPosition <= 0 -> maxOf(0, linesScroll.scrollY - step)
            else -> return false
        }
        if (to == linesScroll.scrollY) return false
        linesScroll.scrollTo(0, to)
        return true
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        val code = event.keyCode
        if (event.action == KeyEvent.ACTION_DOWN && scrollLines(code)) return true
        val mine = code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_DPAD_LEFT || code == KeyEvent.KEYCODE_DPAD_RIGHT ||
            code in KeyEvent.KEYCODE_1..KeyEvent.KEYCODE_9
        if (!mine) return super.dispatchKeyEvent(event)
        if (event.action != KeyEvent.ACTION_DOWN || event.repeatCount > 0) return true
        when (code) {
            KeyEvent.KEYCODE_BACK -> back()
            KeyEvent.KEYCODE_DPAD_LEFT -> if (stack.size > 1) back()
            KeyEvent.KEYCODE_DPAD_RIGHT -> list.selectedItemPosition.let { if (rows.getOrNull(it)?.opens == true) choose(it) }
            else -> choose(code - KeyEvent.KEYCODE_1)
        }
        return true
    }

    private val adapter = object : BaseAdapter() {
        override fun getCount() = rows.size
        override fun getItem(position: Int) = rows[position]
        override fun getItemId(position: Int) = position.toLong()
        override fun getView(position: Int, reused: View?, parent: ViewGroup): View {
            val view = reused ?: layoutInflater.inflate(R.layout.row, parent, false)
            val row = rows[position]
            view.findViewById<TextView>(R.id.row_label).text = "${position + 1}. ${row.label}"
            view.findViewById<TextView>(R.id.row_detail).apply {
                text = if (row.opens) "${row.detail} ›".trim() else row.detail
                val box = when (row.checked) { null -> 0; true -> R.drawable.ic_checked; false -> R.drawable.ic_unchecked }
                setCompoundDrawablesRelativeWithIntrinsicBounds(0, 0, box, 0)
                compoundDrawableTintList = textColors
            }
            return view
        }
    }
}
