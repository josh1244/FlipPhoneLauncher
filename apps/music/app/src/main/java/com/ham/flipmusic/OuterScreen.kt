package com.ham.flipmusic

import android.app.Presentation
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.graphics.Bitmap
import android.graphics.drawable.BitmapDrawable
import android.hardware.display.DisplayManager
import android.media.AudioManager
import android.os.Build
import android.os.Bundle
import android.os.Handler
import android.os.Looper
import android.telephony.PhoneStateListener
import android.telephony.TelephonyManager
import android.util.Log
import android.view.Display
import android.view.WindowManager
import android.widget.ImageView
import android.widget.ProgressBar
import android.widget.TextView

private const val BLUR_SIZE = 32
private const val VOLUME_SHOWN_MS = 1500L

/** The part of a title that fits: "Fishing Game Hit" of a two-language "Fishing Game Hit\uFF0F...". */
fun shortTitle(title: String) = title.substringBefore('\uFF0F').trim().ifEmpty { title }

/** Shows the song on the phone's small outer screen while music plays. It covers the system's clock, so it hides otherwise. */
class OuterScreen(private val app: App) {
    private var shown: SongPresentation? = null
    private var inCall = false
    private var volume: Int? = null
    private val main = Handler(Looper.getMainLooper())
    private val hideVolume = Runnable { volume = null; update() }

    /** This screen covers the system's own volume display, so it has to show the level itself. */
    private val volumeChanged = object : BroadcastReceiver() {
        override fun onReceive(context: Context, intent: Intent) {
            volume = movedMusicVolume(
                intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_TYPE", -1),
                intent.getIntExtra("android.media.EXTRA_PREV_VOLUME_STREAM_VALUE", -1),
                intent.getIntExtra("android.media.EXTRA_VOLUME_STREAM_VALUE", -1),
            ) ?: return
            main.removeCallbacks(hideVolume)
            main.postDelayed(hideVolume, VOLUME_SHOWN_MS)
            update()
        }
    }

    /** Null on phones without a second screen. */
    val display: Display? get() =
        app.getSystemService(DisplayManager::class.java).displays.firstOrNull { it.displayId != Display.DEFAULT_DISPLAY }

    init {
        app.registerReceiver(volumeChanged, IntentFilter(VOLUME_CHANGED))
        // Newer Android needs a permission for this; there, losing audio focus still hides it for calls.
        @Suppress("DEPRECATION")
        if (Build.VERSION.SDK_INT < 31) app.getSystemService(TelephonyManager::class.java).listen(callListener(), PhoneStateListener.LISTEN_CALL_STATE)
    }

    @Suppress("DEPRECATION", "OVERRIDE_DEPRECATION")
    private fun callListener() = object : PhoneStateListener() {
        override fun onCallStateChanged(state: Int, number: String?) {
            inCall = state != TelephonyManager.CALL_STATE_IDLE
            update()
        }
    }

    fun update() {
        val screen = if (app.store.outerScreen && app.player.playing && !inCall) display else null
        if (screen == null) { shown?.dismiss(); shown = null; return }
        try {
            val p = shown ?: SongPresentation(app, screen).also { new ->
                new.setOnDismissListener { if (shown === new) shown = null }
                new.show()
                shown = new
            }
            p.draw(app.player, volume)
        } catch (e: WindowManager.InvalidDisplayException) {
            Log.w("FlipMusic", "Can't draw on display ${screen.displayId}, expected a second screen open to apps", e)
        } catch (e: WindowManager.BadTokenException) {
            Log.w("FlipMusic", "Can't draw on display ${screen.displayId}, expected a second screen open to apps", e)
        }
    }
}

private class SongPresentation(context: Context, display: Display) :
    Presentation(context, display, android.R.style.Theme_Material_NoActionBar_Fullscreen) {
    private var drawnCover: Bitmap? = null

    override fun onCreate(state: Bundle?) {
        super.onCreate(state)
        // Keys go to whichever window has focus, so this one must never take it.
        window!!.addFlags(WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE or WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE)
        setContentView(R.layout.outer_screen)
        findViewById<ImageView>(R.id.outer_cover).clipToOutline = true
        drawCover(null)
    }

    fun draw(player: Player, volume: Int?) {
        if (player.art !== drawnCover) drawCover(player.art)
        val title = if (volume != null) "Volume $volume" else shortTitle(player.track?.title ?: "")
        findViewById<TextView>(R.id.outer_title).let { if (it.text.toString() != title) it.text = title }
        val filled = (volume ?: player.positionMs).toLong()
        val total = if (volume != null) context.getSystemService(AudioManager::class.java).getStreamMaxVolume(AudioManager.STREAM_MUSIC) else player.durationMs
        findViewById<ProgressBar>(R.id.outer_progress).progress = if (total > 0) (1000 * filled / total).toInt() else 0
    }

    private fun drawCover(cover: Bitmap?) {
        drawnCover = cover
        val image = findViewById<ImageView>(R.id.outer_cover)
        val root = findViewById<android.view.View>(R.id.outer_root)
        if (cover == null) {
            image.setImageResource(R.drawable.ic_note)
            root.setBackgroundColor(context.getColor(R.color.outer_plain))
            return
        }
        image.setImageBitmap(cover)
        val pixels = IntArray(BLUR_SIZE * BLUR_SIZE)
        Bitmap.createScaledBitmap(cover, BLUR_SIZE, BLUR_SIZE, true).getPixels(pixels, 0, BLUR_SIZE, 0, 0, BLUR_SIZE, BLUR_SIZE)
        val blurred = Bitmap.createBitmap(blurredBackdrop(pixels, BLUR_SIZE), BLUR_SIZE, BLUR_SIZE, Bitmap.Config.ARGB_8888)
        root.background = BitmapDrawable(context.resources, blurred).apply { isFilterBitmap = true }
    }
}
