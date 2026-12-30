package com.android.mms.transaction;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import android.util.Pair;
import android.widget.Toast;
import com.android.mms.data.Conversation;
import java.util.HashSet;
import java.lang.reflect.Field;
import java.util.Iterator;
import java.util.List;
import java.util.Set;
import java.util.SortedSet;

/** Flip Messages: conversations the user muted, which get no notification. */
public final class FlipMute {
    private static final String PREFS = "flip_mute";
    private static final String KEY = "muted_threads";
    private static final int MENU_ACTION = 0x464d;
    // res/values/public.xml pins these ids.
    private static final int MUTE_LABEL = 0x7f0a02cd;
    private static final int UNMUTE_LABEL = 0x7f0a02ce;
    // MessagingNotification treats this thread id as "nothing new": no sound, vibration or in-chat tone.
    private static final long NOT_NEW = -2;

    private FlipMute() {}

    private static Set<String> muted(Context c) {
        return c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).getStringSet(KEY, new HashSet<String>());
    }

    public static boolean isMuted(Context c, long threadId) {
        return threadId > 0 && muted(c).contains(Long.toString(threadId));
    }

    public static void setMuted(Context c, long threadId, boolean on) {
        Set<String> now = new HashSet<String>(muted(c));
        if (on) now.add(Long.toString(threadId)); else now.remove(Long.toString(threadId));
        c.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit().putStringSet(KEY, now).apply();
    }

    public static long quietThreadId(Context c, long threadId) {
        return isMuted(c, threadId) ? NOT_NEW : threadId;
    }

    /** Leaves muted conversations out of the new-message notification. */
    public static void dropMuted(Context c, Set<Long> threads, SortedSet<MessagingNotification.NotificationInfo> infos) {
        Set<String> off = muted(c);
        if (off.isEmpty()) return;
        for (Iterator<MessagingNotification.NotificationInfo> it = infos.iterator(); it.hasNext(); ) {
            if (off.contains(Long.toString(it.next().mThreadId))) it.remove();
        }
        for (Iterator<Long> it = threads.iterator(); it.hasNext(); ) {
            if (off.contains(it.next().toString())) it.remove();
        }
    }

    private static Conversation conversationOf(Activity a) {
        try {
            Field f = a.getClass().getDeclaredField("mConversation");
            f.setAccessible(true);
            return (Conversation) f.get(a);
        } catch (ReflectiveOperationException e) {
            Log.w("FlipMute", "No mConversation on " + a.getClass().getName(), e);
            return null;
        }
    }

    private static long threadOf(Activity a) {
        Conversation conv = conversationOf(a);
        return conv == null ? 0 : conv.getThreadId();
    }

    /** Adds Mute or Unmute to the Options list the Alcatel menu bar shows. */
    @SuppressWarnings({"unchecked", "rawtypes"})
    public static void addMenuEntry(Activity a, List options) {
        if (options == null) return;
        long id = threadOf(a);
        if (id <= 0) return;
        for (Object o : options) {
            if (o instanceof Pair && Integer.valueOf(MENU_ACTION).equals(((Pair) o).first)) return;
        }
        int label = isMuted(a, id) ? UNMUTE_LABEL : MUTE_LABEL;
        options.add(new Pair<Integer, Integer>(MENU_ACTION, label));
    }

    public static boolean onMenuClick(Activity a, int action) {
        if (action != MENU_ACTION) return false;
        long id = threadOf(a);
        if (id <= 0) return true;
        boolean on = !isMuted(a, id);
        setMuted(a, id, on);
        Toast.makeText(a, on ? "Conversation muted" : "Conversation unmuted", Toast.LENGTH_SHORT).show();
        try {
            a.getClass().getMethod("updateMenuBar").invoke(a);
        } catch (ReflectiveOperationException e) {
            Log.w("FlipMute", "Couldn't refresh the menu bar", e);
        }
        return true;
    }
}
