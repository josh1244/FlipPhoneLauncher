package com.ham.flipmusic

import android.Manifest
import android.app.Application
import android.content.Context
import android.content.pm.PackageManager
import android.database.ContentObserver
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.provider.MediaStore
import android.util.Log
import java.util.concurrent.Executors

/** Holds the library, playlists and player, which outlive any screen. */
class App : Application() {
    lateinit var store: Store
    lateinit var playlists: Playlists
    lateinit var player: Player
    var library = Library()
        private set
    var libraryReady = false
        private set
    var onLibraryChanged: (() -> Unit)? = null

    private val main = Handler(Looper.getMainLooper())
    private val background = Executors.newSingleThreadExecutor()
    private val searching = Executors.newSingleThreadExecutor()
    private val waiting = mutableListOf<() -> Unit>()
    private val reload = Runnable { load() }
    private var observing = false
    private val finder by lazy { Finder(this) }

    override fun onCreate() {
        super.onCreate()
        store = Store(this)
        playlists = store.loadPlaylists()
        player = Player(this)
        load()
    }

    fun hasPermission() = checkSelfPermission(musicPermission) == PackageManager.PERMISSION_GRANTED

    fun load() {
        if (!hasPermission()) return
        if (!observing) {
            observing = true
            contentResolver.registerContentObserver(MediaStore.Audio.Media.EXTERNAL_CONTENT_URI, true, object : ContentObserver(main) {
                // A scan fires many changes; reload once it settles.
                override fun onChange(selfChange: Boolean) { main.removeCallbacks(reload); main.postDelayed(reload, 1500) }
            })
        }
        background.execute {
            val loaded = try { Library.load(this) } catch (e: Exception) { Log.e("FlipMusic", "Library load failed", e); null }
            main.post {
                if (loaded != null) library = loaded
                libraryReady = true
                waiting.toList().also { waiting.clear() }.forEach { it() }
                // Titles and cover art for a restored queue only resolve now.
                player.changed()
                onLibraryChanged?.invoke()
            }
        }
    }

    /** Looks for songs Android hasn't indexed, on its own thread so nothing waits for it. */
    fun findMissedSongs() {
        if (hasPermission()) searching.execute {
            try { finder.findMissed() } catch (e: Exception) { Log.w("FlipMusic", "Song search failed", e) }
        }
    }

    fun whenReady(action: () -> Unit) { if (libraryReady) action() else waiting += action }

    fun onMain(work: () -> Unit) { main.post(work) }

    companion object {
        val musicPermission =
            if (Build.VERSION.SDK_INT >= 33) Manifest.permission.READ_MEDIA_AUDIO else Manifest.permission.READ_EXTERNAL_STORAGE
    }
}

val Context.app get() = applicationContext as App
