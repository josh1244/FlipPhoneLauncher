.class public Lcom/android/mms/ui/NotificationSoundPreference;
.super Landroid/preference/RingtonePreference;
.source "NotificationSoundPreference.java"


# instance fields
.field private mContext:Landroid/content/Context;

.field private mRingtone:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .prologue
    .line 40
    invoke-direct {p0, p1, p2}, Landroid/preference/RingtonePreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 41
    iput-object p1, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mContext:Landroid/content/Context;

    .line 42
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.RINGTONE_PICKER_RING"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationSoundPreference;->setRelpacedIntent(Landroid/content/Intent;)V

    .line 43
    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)Z
    .locals 1

    .prologue
    .line 70
    if-eqz p3, :cond_0

    .line 71
    const-string/jumbo v0, "android.intent.extra.ringtone.PICKED_URI"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 72
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationSoundPreference;->setRingtone(Landroid/net/Uri;)V

    .line 73
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/NotificationSoundPreference;->callChangeListener(Ljava/lang/Object;)Z

    .line 76
    :cond_0
    const/4 v0, 0x1

    return v0
.end method

.method public onPrepareRingtonePickerIntent(Landroid/content/Intent;)V
    .locals 3

    .prologue
    .line 48
    invoke-super {p0, p1}, Landroid/preference/RingtonePreference;->onPrepareRingtonePickerIntent(Landroid/content/Intent;)V

    .line 49
    const-string/jumbo v0, "android.intent.extra.ringtone.TITLE"

    invoke-virtual {p0}, Lcom/android/mms/ui/NotificationSoundPreference;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 50
    const v2, 0x7f0a0293

    .line 49
    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 51
    return-void
.end method

.method protected onRestoreRingtone()Landroid/net/Uri;
    .locals 1

    .prologue
    .line 55
    iget-object v0, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mRingtone:Landroid/net/Uri;

    return-object v0
.end method

.method public setRingtone(Landroid/net/Uri;)V
    .locals 3

    .prologue
    .line 59
    iput-object p1, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mRingtone:Landroid/net/Uri;

    .line 60
    iget-object v0, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 61
    const-string/jumbo v2, "pref_key_ringtone"

    .line 62
    iget-object v0, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mRingtone:Landroid/net/Uri;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/NotificationSoundPreference;->mRingtone:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 60
    :goto_0
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 66
    return-void

    .line 62
    :cond_0
    const-string/jumbo v0, ""

    goto :goto_0
.end method
