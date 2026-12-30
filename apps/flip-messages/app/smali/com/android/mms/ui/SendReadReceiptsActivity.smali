.class public Lcom/android/mms/ui/SendReadReceiptsActivity;
.super Landroid/app/Activity;
.source "SendReadReceiptsActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/MenuBar$MenuBarListener;


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field private mMenuBar:Landroid/widget/MenuBar;

.field private rbtn_off:Landroid/widget/RadioButton;

.field private rbtn_on:Landroid/widget/RadioButton;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 35
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 0

    .prologue
    .line 139
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 140
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 91
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 104
    :goto_0
    const v0, 0x7f0a02a0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 105
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->finish()V

    .line 106
    return-void

    .line 93
    :pswitch_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 94
    const-string/jumbo v1, "pref_key_mms_read_reports_ss"

    const/4 v2, 0x1

    .line 93
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 97
    :pswitch_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 98
    const-string/jumbo v1, "pref_key_mms_read_reports_ss"

    .line 97
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 91
    nop

    :pswitch_data_0
    .packed-switch 0x7f0f0118
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 150
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 145
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 156
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->finish()V

    .line 157
    const/4 v0, 0x1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 47
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 49
    return-void

    .line 52
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 53
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 54
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 55
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 56
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 57
    const v0, 0x7f040043

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->setContentView(I)V

    .line 59
    const v0, 0x7f0f0118

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    .line 60
    const v0, 0x7f0f0119

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    .line 61
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 62
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 63
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 65
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0099

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 66
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 67
    const-string/jumbo v0, "audio"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mAudioManager:Landroid/media/AudioManager;

    .line 68
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 118
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 119
    invoke-virtual {p0}, Lcom/android/mms/ui/SendReadReceiptsActivity;->finish()V

    .line 134
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 121
    :cond_1
    const/16 v0, 0x14

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 122
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 124
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 125
    return v2

    .line 126
    :cond_2
    const/16 v0, 0x13

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 127
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 128
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 130
    return v2
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 111
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 112
    const/4 v0, 0x1

    return v0
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 168
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 173
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 163
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 86
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 87
    return-void
.end method

.method protected onResume()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 72
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 74
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 75
    const-string/jumbo v1, "pref_key_mms_read_reports_ss"

    const/4 v2, 0x0

    .line 74
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 76
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0, v3}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 77
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 82
    :goto_0
    return-void

    .line 79
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0, v3}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 80
    iget-object v0, p0, Lcom/android/mms/ui/SendReadReceiptsActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    goto :goto_0
.end method
