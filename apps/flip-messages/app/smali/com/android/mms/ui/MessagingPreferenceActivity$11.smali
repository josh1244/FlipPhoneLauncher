.class Lcom/android/mms/ui/MessagingPreferenceActivity$11;
.super Ljava/lang/Object;
.source "MessagingPreferenceActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$editor:Landroid/content/SharedPreferences$Editor;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MessagingPreferenceActivity;Landroid/content/SharedPreferences$Editor;Landroid/app/AlertDialog;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    iput-object p2, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    iput-object p3, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$dialog:Landroid/app/AlertDialog;

    .line 1826
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    const/4 v2, 0x0

    const v3, 0x7f0a02a0

    .line 1829
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 1855
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$dialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 1856
    return-void

    .line 1833
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "pref_key_vibrate"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1834
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1835
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    goto :goto_0

    .line 1839
    :pswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    const-string/jumbo v1, "audio"

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    .line 1845
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1846
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    goto :goto_0

    .line 1850
    :pswitch_2
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "pref_key_vibrate"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1851
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->val$editor:Landroid/content/SharedPreferences$Editor;

    const-string/jumbo v1, "index_position"

    const/4 v2, 0x2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1852
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$11;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v0, v3}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    goto :goto_0

    .line 1829
    :pswitch_data_0
    .packed-switch 0x7f0f0156
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
