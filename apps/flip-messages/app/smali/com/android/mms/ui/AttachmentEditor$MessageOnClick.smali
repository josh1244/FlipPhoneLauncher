.class Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;
.super Ljava/lang/Object;
.source "AttachmentEditor.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/AttachmentEditor;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MessageOnClick"
.end annotation


# instance fields
.field private mWhat:I

.field final synthetic this$0:Lcom/android/mms/ui/AttachmentEditor;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/AttachmentEditor;I)V
    .locals 0

    .prologue
    .line 145
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;->this$0:Lcom/android/mms/ui/AttachmentEditor;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 146
    iput p2, p0, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;->mWhat:I

    .line 147
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .prologue
    .line 150
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;->this$0:Lcom/android/mms/ui/AttachmentEditor;

    invoke-static {v0}, Lcom/android/mms/ui/AttachmentEditor;->-get0(Lcom/android/mms/ui/AttachmentEditor;)Landroid/os/Handler;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/AttachmentEditor$MessageOnClick;->mWhat:I

    invoke-static {v0, v1}, Landroid/os/Message;->obtain(Landroid/os/Handler;I)Landroid/os/Message;

    move-result-object v0

    .line 151
    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 152
    return-void
.end method
