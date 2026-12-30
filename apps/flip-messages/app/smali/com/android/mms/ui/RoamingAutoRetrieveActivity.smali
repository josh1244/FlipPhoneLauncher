.class public Lcom/android/mms/ui/RoamingAutoRetrieveActivity;
.super Landroid/app/Activity;
.source "RoamingAutoRetrieveActivity.java"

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
    .line 37
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 93
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 106
    :goto_0
    const v0, 0x7f0a02a0

    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 107
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->finish()V

    .line 108
    return-void

    .line 95
    :pswitch_0
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 96
    const-string/jumbo v1, "pref_key_mms_retrieval_during_roaming"

    const/4 v2, 0x1

    .line 95
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 99
    :pswitch_1
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 100
    const-string/jumbo v1, "pref_key_mms_retrieval_during_roaming"

    .line 99
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0

    .line 93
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
    .line 146
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 141
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 152
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->finish()V

    .line 153
    const/4 v0, 0x1

    return v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 51
    return-void

    .line 54
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 55
    const/high16 v1, -0x80000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 56
    const/high16 v1, 0x4000000

    invoke-virtual {v0, v1}, Landroid/view/Window;->clearFlags(I)V

    .line 57
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    const/16 v2, 0x2000

    invoke-virtual {v1, v2}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 58
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f070048

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 59
    const v0, 0x7f040043

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->setContentView(I)V

    .line 61
    const v0, 0x7f0f0118

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    .line 62
    const v0, 0x7f0f0119

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    iput-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    .line 63
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 64
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0, p0}, Landroid/widget/RadioButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 65
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 67
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0099

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v1, v3, v2}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 68
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 69
    const-string/jumbo v0, "audio"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mAudioManager:Landroid/media/AudioManager;

    .line 70
    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 3

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 120
    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    .line 121
    invoke-virtual {p0}, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->finish()V

    .line 135
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 123
    :cond_1
    const/16 v0, 0x14

    if-ne p1, v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 124
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 126
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 127
    return v2

    .line 128
    :cond_2
    const/16 v0, 0x13

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 129
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 130
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mAudioManager:Landroid/media/AudioManager;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 132
    return v2
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 113
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 114
    const/4 v0, 0x1

    return v0
.end method

.method public onOptionMenuClick(I)V
    .locals 0

    .prologue
    .line 164
    return-void
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 169
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 159
    return-void
.end method

.method protected onPause()V
    .locals 0

    .prologue
    .line 88
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 89
    return-void
.end method

.method protected onResume()V
    .locals 3

    .prologue
    const/4 v2, 0x1

    .line 74
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 76
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 77
    const-string/jumbo v1, "pref_key_mms_retrieval_during_roaming"

    .line 76
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 78
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 79
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_on:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    .line 84
    :goto_0
    return-void

    .line 81
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0, v2}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 82
    iget-object v0, p0, Lcom/android/mms/ui/RoamingAutoRetrieveActivity;->rbtn_off:Landroid/widget/RadioButton;

    invoke-virtual {v0}, Landroid/widget/RadioButton;->requestFocus()Z

    goto :goto_0
.end method
