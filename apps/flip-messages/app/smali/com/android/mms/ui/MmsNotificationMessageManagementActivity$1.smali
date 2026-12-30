.class Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;
.super Ljava/lang/Object;
.source "MmsNotificationMessageManagementActivity.java"

# interfaces
.implements Lcom/android/mms/ui/MmsNotificationMessageListAdapter$OnContentChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    .line 214
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onContentChanged(Lcom/android/mms/ui/MmsNotificationMessageListAdapter;)V
    .locals 2

    .prologue
    .line 218
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "onContentChange restart query data"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    iget-object v0, p0, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity$1;->this$0:Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;

    invoke-static {v0}, Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;->-wrap0(Lcom/android/mms/ui/MmsNotificationMessageManagementActivity;)V

    .line 220
    return-void
.end method
