package com.android.mms.transaction;

import android.app.Activity;
import android.os.SystemClock;
import android.view.KeyEvent;

/** Flip Messages: OK in the message box sends, as it does in the stock app. */
public final class FlipOkSend {
    // TT9 reports one OK press as two editor actions.
    private static final long SAME_PRESS_MS = 700;
    private static long lastSendAt;

    private FlipOkSend() {}

    /** Compose's onEditorAction: hands the press to its OK-key send path. */
    public static void onEditorAction(Activity compose, KeyEvent event) {
        if (event != null && event.getAction() != KeyEvent.ACTION_DOWN) return;
        long now = SystemClock.uptimeMillis();
        if (now - lastSendAt < SAME_PRESS_MS) return;
        lastSendAt = now;
        compose.onKeyDown(KeyEvent.KEYCODE_DPAD_CENTER, new KeyEvent(KeyEvent.ACTION_DOWN, KeyEvent.KEYCODE_DPAD_CENTER));
    }
}
