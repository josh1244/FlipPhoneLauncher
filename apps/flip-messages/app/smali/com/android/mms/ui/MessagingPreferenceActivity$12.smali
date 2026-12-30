.class Lcom/android/mms/ui/MessagingPreferenceActivity$12;
.super Ljava/lang/Object;
.source "MessagingPreferenceActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/MessagingPreferenceActivity;->setVibrate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

.field final synthetic val$editor:Landroid/content/SharedPreferences$Editor;

.field final synthetic val$item1:Landroid/widget/TextView;

.field final synthetic val$item3:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MessagingPreferenceActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/content/SharedPreferences$Editor;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    iput-object p2, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item3:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item1:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    .line 1862
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 5

    .prologue
    const v4, 0x7f0a02a0

    const/4 v2, 0x0

    const/4 v3, 0x1

    .line 1866
    const/16 v0, 0x14

    if-ne p2, v0, :cond_0

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1867
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item1:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 1869
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get0(Lcom/android/mms/ui/MessagingPreferenceActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 1870
    return v3

    .line 1871
    :cond_0
    const/16 v0, 0x13

    if-ne p2, v0, :cond_1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item1:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1872
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$item3:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->requestFocus()Z

    .line 1873
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get0(Lcom/android/mms/ui/MessagingPreferenceActivity;)Landroid/media/AudioManager;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 1875
    return v3

    .line 1878
    :cond_1
    packed-switch p2, :pswitch_data_0

    .line 1903
    return v2

    .line 1880
    :pswitch_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 1881
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "pref_key_vibrate"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1882
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1883
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v4}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    .line 1884
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1906
    :cond_2
    :goto_0
    const/4 v0, 0x4

    if-ne p2, v0, :cond_3

    .line 1907
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1908
    return v3

    .line 1888
    :pswitch_1
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 1889
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1890
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v4}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    .line 1891
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 1895
    :pswitch_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 1896
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "pref_key_vibrate"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1897
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1898
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$12;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v4}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    .line 1899
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    goto :goto_0

    .line 1910
    :cond_3
    return v3

    .line 1878
    :pswitch_data_0
    .packed-switch 0x8
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
