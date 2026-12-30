.class Lcom/android/mms/ui/AttachmentItemView$1;
.super Landroid/os/Handler;
.source "AttachmentItemView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/AttachmentItemView;->setImage(Lcom/android/mms/model/ImageModel;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/AttachmentItemView;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/AttachmentItemView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentItemView$1;->this$0:Lcom/android/mms/ui/AttachmentItemView;

    .line 109
    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    .prologue
    .line 112
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView$1;->this$0:Lcom/android/mms/ui/AttachmentItemView;

    invoke-static {v0}, Lcom/android/mms/ui/AttachmentItemView;->-get0(Lcom/android/mms/ui/AttachmentItemView;)Landroid/widget/ImageView;

    move-result-object v1

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/graphics/Bitmap;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 113
    return-void
.end method
