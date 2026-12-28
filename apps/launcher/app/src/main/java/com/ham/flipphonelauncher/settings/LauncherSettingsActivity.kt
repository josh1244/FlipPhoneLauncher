package com.ham.flipphonelauncher.settings

import android.content.Context
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.provider.Settings
import android.util.Log
import android.view.Gravity
import android.view.KeyEvent
import android.view.View
import android.view.ViewGroup
import android.view.inputmethod.EditorInfo
import android.view.inputmethod.InputMethodManager
import android.widget.BaseAdapter
import android.widget.EditText
import android.widget.ListView
import android.widget.TextView
import android.widget.Toast
import androidx.appcompat.app.AppCompatActivity
import androidx.lifecycle.lifecycleScope
import com.ham.flipphonelauncher.R
import com.ham.flipphonelauncher.util.AppMenuStorage
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.launch
import kotlinx.coroutines.withContext

private const val CARD_ACCESS = 1

/** Draws the current settings list and routes the keys. What the lists hold is in [SettingsMenus]. */
class LauncherSettingsActivity : AppCompatActivity() {
    private val stack = ArrayList<SettingsScreen>()
    private var rows: List<SettingsRow> = emptyList()
    private lateinit var list: ListView
    private val nameEdit by lazy { findViewById<EditText>(R.id.settings_name) }

    /** What to do with the typed name, while the text box is open. */
    private var naming: ((String) -> Unit)? = null
    val card by lazy { BackupCard(this) }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        setContentView(R.layout.activity_launcher_settings)
        // Android reserves room for on-screen buttons this phone doesn't have.
        window.decorView.setOnApplyWindowInsetsListener { view, insets ->
            view.onApplyWindowInsets(insets.replaceSystemWindowInsets(insets.systemWindowInsetLeft, insets.systemWindowInsetTop, insets.systemWindowInsetRight, 0))
        }
        list = findViewById(R.id.settings_list)
        list.adapter = adapter
        list.emptyView = findViewById(R.id.settings_empty)
        list.setOnItemClickListener { _, _, position, _ -> choose(position) }
        nameEdit.setOnEditorActionListener { _, action, _ ->
            if (action == EditorInfo.IME_ACTION_DONE) { finishNaming(true); true } else false
        }
        lifecycleScope.launch {
            AppMenuStorage.loadApplications(this@LauncherSettingsActivity)
            open(SettingsMenus(this@LauncherSettingsActivity).main())
        }
    }

    override fun onResume() {
        super.onResume()
        if (stack.isNotEmpty() && naming == null) draw()
    }

    fun open(screen: SettingsScreen) {
        remember()
        stack.add(screen)
        draw()
    }

    /** Goes up [levels] lists. */
    fun back(levels: Int = 1) {
        if (stack.size <= levels) return finish()
        repeat(levels) { stack.removeAt(stack.lastIndex) }
        draw()
    }

    private fun remember() { stack.lastOrNull()?.selected = list.selectedItemPosition.coerceAtLeast(0) }

    fun draw() {
        val screen = stack.last()
        rows = screen.rows()
        findViewById<TextView>(R.id.settings_title).text = screen.title()
        findViewById<TextView>(R.id.settings_empty).text = screen.empty
        adapter.notifyDataSetChanged()
        list.setSelection(screen.selected.coerceIn(0, maxOf(rows.lastIndex, 0)))
        list.requestFocus()
        softkeys(if (rows.isEmpty()) "" else "Select", Gravity.CENTER)
    }

    private fun softkeys(text: String, side: Int) {
        val bar = findViewById<TextView>(R.id.settings_select)
        bar.text = text
        bar.gravity = side or Gravity.CENTER_VERTICAL
    }

    fun askName(title: String, start: String, done: (String) -> Unit) {
        remember()
        naming = done
        findViewById<TextView>(R.id.settings_title).text = title
        softkeys("Save", Gravity.START)
        list.visibility = View.GONE
        nameEdit.setText(start)
        nameEdit.setSelection(nameEdit.length())
        nameEdit.visibility = View.VISIBLE
        nameEdit.requestFocus()
        nameEdit.post { keyboard().showSoftInput(nameEdit, InputMethodManager.SHOW_IMPLICIT) }
    }

    private fun finishNaming(save: Boolean) {
        val done = naming ?: return
        val name = nameEdit.text.toString().trim()
        if (save && name.isEmpty()) return say("Enter a name")
        naming = null
        keyboard().hideSoftInputFromWindow(nameEdit.windowToken, 0)
        nameEdit.visibility = View.GONE
        list.visibility = View.VISIBLE
        if (save) done(name)
        draw()
    }

    private fun keyboard() = getSystemService(InputMethodManager::class.java)

    private fun choose(position: Int) {
        val row = rows.getOrNull(position) ?: return
        stack.last().selected = position
        row.action()
    }

    // The keyboard takes the keys it needs first; Clear only gets here once the box is empty.
    private fun namingKey(event: KeyEvent): Boolean {
        val save = event.keyCode == KeyEvent.KEYCODE_SOFT_LEFT
        if (!save && event.keyCode != KeyEvent.KEYCODE_BACK) return super.dispatchKeyEvent(event)
        if (event.action == KeyEvent.ACTION_UP) finishNaming(save)
        return true
    }

    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (naming != null) return namingKey(event)
        val code = event.keyCode
        val mine = code == KeyEvent.KEYCODE_BACK || code == KeyEvent.KEYCODE_DPAD_LEFT ||
            code == KeyEvent.KEYCODE_DPAD_RIGHT || code in KeyEvent.KEYCODE_1..KeyEvent.KEYCODE_9
        if (!mine || stack.isEmpty()) return super.dispatchKeyEvent(event)
        if (event.action != KeyEvent.ACTION_DOWN || event.repeatCount > 0) return true
        when (code) {
            KeyEvent.KEYCODE_BACK -> back()
            KeyEvent.KEYCODE_DPAD_LEFT -> if (stack.size > 1) back()
            KeyEvent.KEYCODE_DPAD_RIGHT -> list.selectedItemPosition.let { if (rows.getOrNull(it)?.opens == true) choose(it) }
            else -> choose(code - KeyEvent.KEYCODE_1)
        }
        return true
    }

    fun say(text: String) = Toast.makeText(this, text, Toast.LENGTH_SHORT).show()

    fun openAppInfo(packageName: String) =
        start(Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, Uri.parse("package:$packageName")))

    fun openApp(packageName: String, activityName: String) =
        start(Intent(Intent.ACTION_MAIN).addCategory(Intent.CATEGORY_LAUNCHER).setClassName(packageName, activityName))

    private fun start(intent: Intent) = try {
        startActivity(intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK))
    } catch (e: Exception) {
        Log.w("LauncherSettings", "Couldn't open ${intent.component ?: intent.data}", e)
        say("This phone won't open that")
    }

    // Backup

    fun backUp() {
        if (!card.hasCard) return say("No SD card")
        if (!card.canWrite) {
            @Suppress("DEPRECATION")
            return card.accessRequest()?.let { startActivityForResult(it, CARD_ACCESS) } ?: say("Can't write to this SD card")
        }
        val layout = AppMenuStorage.savedLayout(this) ?: return say("No layout to back up")
        @Suppress("UNCHECKED_CAST")
        val keys = directionKeys().all.filterValues { it is String } as Map<String, String>
        val backup = LauncherBackup(layout, menuPrefs().getBoolean("grid_mode", false), keys)
        lifecycleScope.launch {
            val saved = withContext(Dispatchers.IO) {
                try {
                    card.write(backupName(System.currentTimeMillis()), backup.toJson())
                    true
                } catch (e: Exception) {
                    Log.e("LauncherSettings", "Backup failed", e)
                    false
                }
            }
            say(if (saved) "Backup saved" else "Backup failed")
            draw()
        }
    }

    @Deprecated("Deprecated in Java")
    override fun onActivityResult(code: Int, result: Int, data: Intent?) {
        super.onActivityResult(code, result, data)
        if (code != CARD_ACCESS) return
        val tree = data?.data?.takeIf { result == RESULT_OK } ?: return say("Backup needs access to the card")
        card.allowed(tree)
        backUp()
    }

    fun restore(text: String) {
        val backup = try {
            LauncherBackup.fromJson(text)
        } catch (e: Exception) {
            Log.e("LauncherSettings", "Unreadable backup", e)
            return say("That backup is damaged")
        }
        if (!AppMenuStorage.replaceLayout(this, backup.layout)) return say("Restore failed")
        menuPrefs().edit().putBoolean("grid_mode", backup.gridMode).apply()
        directionKeys().edit().clear().apply { backup.directionKeys.forEach { (key, app) -> putString(key, app) } }.apply()
        lifecycleScope.launch {
            AppMenuStorage.loadApplications(this@LauncherSettingsActivity)
            say("Layout restored")
            back(2)
        }
    }

    private fun menuPrefs() = getSharedPreferences("launcher_prefs", Context.MODE_PRIVATE)
    private fun directionKeys() = getSharedPreferences("dpad_shortcuts", Context.MODE_PRIVATE)

    private val adapter = object : BaseAdapter() {
        override fun getCount() = rows.size
        override fun getItem(position: Int) = rows[position]
        override fun getItemId(position: Int) = position.toLong()
        override fun getView(position: Int, reused: View?, parent: ViewGroup): View {
            val view = reused ?: layoutInflater.inflate(R.layout.settings_row, parent, false)
            val row = rows[position]
            view.findViewById<TextView>(R.id.row_label).text = "${position + 1}. ${row.label}"
            view.findViewById<TextView>(R.id.row_detail).text = listOf(row.detail, if (row.opens) "›" else "").filter { it.isNotEmpty() }.joinToString(" ")
            return view
        }
    }
}
