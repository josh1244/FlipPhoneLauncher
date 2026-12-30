.class Lcom/android/mms/ui/OnItemDoubleClickListener$1;
.super Landroid/os/CountDownTimer;
.source "OnItemDoubleClickListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/OnItemDoubleClickListener;->waitForNextClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

.field final synthetic val$id:J

.field final synthetic val$parent:Landroid/widget/AdapterView;

.field final synthetic val$position:I

.field final synthetic val$view:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/OnItemDoubleClickListener;JJLandroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    iput-object p6, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$parent:Landroid/widget/AdapterView;

    iput-object p7, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$view:Landroid/view/View;

    iput p8, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$position:I

    iput-wide p9, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$id:J

    .line 78
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 1
    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 6

    .prologue
    .line 86
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    const-string/jumbo v1, "onItemSingleClick"

    invoke-static {v0, v1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->-wrap1(Lcom/android/mms/ui/OnItemDoubleClickListener;Ljava/lang/String;)V

    .line 87
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    iget-object v1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$parent:Landroid/widget/AdapterView;

    iget-object v2, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$view:Landroid/view/View;

    iget v3, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$position:I

    iget-wide v4, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$id:J

    invoke-static/range {v0 .. v5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->-wrap0(Lcom/android/mms/ui/OnItemDoubleClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 88
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    iget-object v1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$parent:Landroid/widget/AdapterView;

    iget-object v2, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$view:Landroid/view/View;

    iget v3, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$position:I

    iget-wide v4, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;->val$id:J

    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->onItemSingleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 89
    return-void
.end method

.method public onTick(J)V
    .locals 0

    .prologue
    .line 82
    return-void
.end method
