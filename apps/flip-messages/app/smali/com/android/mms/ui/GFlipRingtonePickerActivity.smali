.class public Lcom/android/mms/ui/GFlipRingtonePickerActivity;
.super Landroid/app/ListActivity;
.source "GFlipRingtonePickerActivity.java"

# interfaces
.implements Ljava/lang/Runnable;
.implements Landroid/widget/AdapterView$OnItemClickListener;
.implements Landroid/widget/AdapterView$OnItemSelectedListener;
.implements Landroid/widget/MenuBar$MenuBarListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;
    }
.end annotation


# static fields
.field private static sPlayingRingtone:Landroid/media/Ringtone;


# instance fields
.field private mCurrentRingtone:Landroid/media/Ringtone;

.field private mCursor:Landroid/database/Cursor;

.field private mHandler:Landroid/os/Handler;

.field private mMenuBar:Landroid/widget/MenuBar;

.field private mRingtoneManager:Landroid/media/RingtoneManager;

.field private mRingtoneType:I

.field private mRingtoneitemlist:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private mSampleRingtonePos:I


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneitemlist:Ljava/util/List;

    return-object v0
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 50
    invoke-direct {p0}, Landroid/app/ListActivity;-><init>()V

    .line 71
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mSampleRingtonePos:I

    .line 50
    return-void
.end method

.method private initRingtoneManager()V
    .locals 2

    .prologue
    .line 285
    new-instance v0, Landroid/media/RingtoneManager;

    invoke-direct {v0, p0}, Landroid/media/RingtoneManager;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    .line 286
    iget v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    .line 287
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    iget v1, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneType:I

    invoke-virtual {v0, v1}, Landroid/media/RingtoneManager;->setType(I)V

    .line 289
    :cond_0
    return-void
.end method

.method private playRingtone(II)V
    .locals 4

    .prologue
    .line 292
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 293
    iput p1, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mSampleRingtonePos:I

    .line 294
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mHandler:Landroid/os/Handler;

    int-to-long v2, p2

    invoke-virtual {v0, p0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 295
    return-void
.end method

.method private saveAnyPlayingRingtone()V
    .locals 1

    .prologue
    .line 298
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCurrentRingtone:Landroid/media/Ringtone;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCurrentRingtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 299
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCurrentRingtone:Landroid/media/Ringtone;

    sput-object v0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->sPlayingRingtone:Landroid/media/Ringtone;

    .line 301
    :cond_0
    return-void
.end method

.method private savePickedRingtong(Landroid/net/Uri;)V
    .locals 3

    .prologue
    .line 316
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 317
    const-string/jumbo v2, "pref_key_ringtone"

    .line 318
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    .line 316
    :goto_0
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 319
    const v0, 0x7f0a02a0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 320
    return-void

    .line 318
    :cond_0
    const-string/jumbo v0, ""

    goto :goto_0
.end method

.method private stopAnyPlayingRingtone()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 304
    sget-object v0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->sPlayingRingtone:Landroid/media/Ringtone;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->sPlayingRingtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 305
    sget-object v0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->sPlayingRingtone:Landroid/media/Ringtone;

    invoke-virtual {v0}, Landroid/media/Ringtone;->stop()V

    .line 307
    :cond_0
    sput-object v1, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->sPlayingRingtone:Landroid/media/Ringtone;

    .line 309
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    if-eqz v0, :cond_1

    .line 310
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    invoke-virtual {v0}, Landroid/media/RingtoneManager;->stopPreviousRingtone()V

    .line 312
    :cond_1
    return-void
.end method

.method private updateMenuBar()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 279
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->requestFocus()Z

    .line 281
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a02a1

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 282
    return-void
.end method


# virtual methods
.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 222
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 212
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v0

    .line 213
    const-string/jumbo v1, "GFlipRingtonePickerActivity"

    const-string/jumbo v2, "begin play ringtone selected"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 214
    invoke-direct {p0, v0, v3}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->playRingtone(II)V

    .line 216
    return v3
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 228
    const/4 v0, 0x0

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .prologue
    .line 83
    invoke-super {p0, p1}, Landroid/app/ListActivity;->onCreate(Landroid/os/Bundle;)V

    .line 85
    const v0, 0x7f040041

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->setContentView(I)V

    .line 86
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 87
    const-string/jumbo v1, "android.intent.extra.ringtone.TYPE"

    const/4 v2, -0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneType:I

    .line 88
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->initRingtoneManager()V

    .line 89
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    invoke-virtual {v0}, Landroid/media/RingtoneManager;->inferStreamType()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->setVolumeControlStream(I)V

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mHandler:Landroid/os/Handler;

    .line 91
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneitemlist:Ljava/util/List;

    .line 92
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    invoke-virtual {v0}, Landroid/media/RingtoneManager;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    .line 94
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 95
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 96
    const-string/jumbo v1, "_id"

    iget-object v2, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    iget-object v3, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v4, "_id"

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 97
    const-string/jumbo v1, "title"

    iget-object v2, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    iget-object v3, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCursor:Landroid/database/Cursor;

    const-string/jumbo v4, "title"

    invoke-interface {v3, v4}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    iget-object v1, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneitemlist:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 101
    :cond_0
    new-instance v0, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity$RingtoneListAdapter;-><init>(Lcom/android/mms/ui/GFlipRingtonePickerActivity;)V

    .line 102
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 103
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 104
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/widget/ListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 106
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 107
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 108
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->updateMenuBar()V

    .line 109
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 150
    invoke-super {p0}, Landroid/app/ListActivity;->onDestroy()V

    .line 151
    return-void
.end method

.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 173
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->getListView()Landroid/widget/ListView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ListView;->getSelectedItemPosition()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/RingtoneManager;->getRingtoneUri(I)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->savePickedRingtong(Landroid/net/Uri;)V

    .line 174
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->stopAnyPlayingRingtone()V

    .line 175
    return-void
.end method

.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 180
    const/4 v0, 0x0

    invoke-direct {p0, p3, v0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->playRingtone(II)V

    .line 181
    return-void
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 190
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 191
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->onClickLSK()Z

    move-result v0

    return v0

    .line 194
    :cond_0
    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 195
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->onClickRSK()Z

    move-result v0

    return v0

    .line 198
    :cond_1
    const/16 v0, 0x17

    if-ne p1, v0, :cond_2

    .line 199
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->onClickCSK()Z

    move-result v0

    return v0

    .line 202
    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    .line 203
    invoke-super {p0, p1, p2}, Landroid/app/ListActivity;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 206
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;)V"
        }
    .end annotation

    .prologue
    .line 186
    return-void
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 239
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 244
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 234
    return-void
.end method

.method protected onPause()V
    .locals 1

    .prologue
    .line 125
    invoke-super {p0}, Landroid/app/ListActivity;->onPause()V

    .line 127
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 128
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->stopAnyPlayingRingtone()V

    .line 130
    :cond_0
    return-void
.end method

.method protected onRestart()V
    .locals 0

    .prologue
    .line 145
    invoke-super {p0}, Landroid/app/ListActivity;->onRestart()V

    .line 146
    return-void
.end method

.method protected onResume()V
    .locals 0

    .prologue
    .line 120
    invoke-super {p0}, Landroid/app/ListActivity;->onResume()V

    .line 121
    return-void
.end method

.method protected onStart()V
    .locals 0

    .prologue
    .line 114
    invoke-super {p0}, Landroid/app/ListActivity;->onStart()V

    .line 115
    return-void
.end method

.method protected onStop()V
    .locals 1

    .prologue
    .line 134
    invoke-super {p0}, Landroid/app/ListActivity;->onStop()V

    .line 136
    invoke-virtual {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 137
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->stopAnyPlayingRingtone()V

    .line 141
    :goto_0
    return-void

    .line 139
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->saveAnyPlayingRingtone()V

    goto :goto_0
.end method

.method public run()V
    .locals 3

    .prologue
    .line 155
    invoke-direct {p0}, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->stopAnyPlayingRingtone()V

    .line 158
    iget-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mRingtoneManager:Landroid/media/RingtoneManager;

    iget v1, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mSampleRingtonePos:I

    invoke-virtual {v0, v1}, Landroid/media/RingtoneManager;->getRingtone(I)Landroid/media/Ringtone;

    move-result-object v0

    .line 159
    iput-object v0, p0, Lcom/android/mms/ui/GFlipRingtonePickerActivity;->mCurrentRingtone:Landroid/media/Ringtone;

    .line 161
    if-eqz v0, :cond_0

    .line 163
    new-instance v1, Landroid/media/AudioAttributes$Builder;

    invoke-virtual {v0}, Landroid/media/Ringtone;->getAudioAttributes()Landroid/media/AudioAttributes;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/media/AudioAttributes$Builder;-><init>(Landroid/media/AudioAttributes;)V

    .line 164
    const/16 v2, 0x40

    .line 163
    invoke-virtual {v1, v2}, Landroid/media/AudioAttributes$Builder;->setFlags(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v1

    .line 162
    invoke-virtual {v0, v1}, Landroid/media/Ringtone;->setAudioAttributes(Landroid/media/AudioAttributes;)V

    .line 166
    invoke-virtual {v0}, Landroid/media/Ringtone;->getUri()Landroid/net/Uri;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/media/Ringtone;->play()V

    .line 168
    :cond_0
    return-void
.end method
