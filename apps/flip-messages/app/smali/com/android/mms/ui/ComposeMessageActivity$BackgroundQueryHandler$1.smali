.class Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler$1;
.super Ljava/lang/Object;
.source "ComposeMessageActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler$1;->this$1:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    .line 8086
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .prologue
    .line 8089
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "updateAttachTypeRunnable after onDeleteComplete"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 8090
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler$1;->this$1:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    iget-object v0, v0, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;->this$0:Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->-wrap72(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 8091
    return-void
.end method
