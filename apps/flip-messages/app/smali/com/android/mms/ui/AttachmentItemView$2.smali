.class Lcom/android/mms/ui/AttachmentItemView$2;
.super Ljava/lang/Thread;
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

.field final synthetic val$bitmapHandler:Landroid/os/Handler;

.field final synthetic val$image:Lcom/android/mms/model/ImageModel;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/AttachmentItemView;Lcom/android/mms/model/ImageModel;Landroid/os/Handler;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/AttachmentItemView$2;->this$0:Lcom/android/mms/ui/AttachmentItemView;

    iput-object p2, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$image:Lcom/android/mms/model/ImageModel;

    iput-object p3, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$bitmapHandler:Landroid/os/Handler;

    .line 115
    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .prologue
    .line 118
    iget-object v0, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$image:Lcom/android/mms/model/ImageModel;

    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getRegion()Lcom/android/mms/model/RegionModel;

    move-result-object v0

    .line 119
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$image:Lcom/android/mms/model/ImageModel;

    invoke-virtual {v0}, Lcom/android/mms/model/RegionModel;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/android/mms/model/RegionModel;->getHeight()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/android/mms/model/ImageModel;->getBitmap(II)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 120
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$bitmapHandler:Landroid/os/Handler;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 121
    iget-object v1, p0, Lcom/android/mms/ui/AttachmentItemView$2;->val$bitmapHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    .line 122
    return-void
.end method
