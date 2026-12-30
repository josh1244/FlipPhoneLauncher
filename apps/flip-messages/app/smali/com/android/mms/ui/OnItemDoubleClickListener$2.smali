.class Lcom/android/mms/ui/OnItemDoubleClickListener$2;
.super Landroid/os/CountDownTimer;
.source "OnItemDoubleClickListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/OnItemDoubleClickListener;->handleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/OnItemDoubleClickListener;JJ)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$2;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    .line 102
    invoke-direct {p0, p2, p3, p4, p5}, Landroid/os/CountDownTimer;-><init>(JJ)V

    .line 1
    return-void
.end method


# virtual methods
.method public onFinish()V
    .locals 2

    .prologue
    .line 110
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$2;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    const-string/jumbo v1, "handleClick onFinish"

    invoke-static {v0, v1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->-wrap2(Lcom/android/mms/ui/OnItemDoubleClickListener;Ljava/lang/String;)V

    .line 111
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$2;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->-set1(Lcom/android/mms/ui/OnItemDoubleClickListener;I)I

    .line 112
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener$2;->this$0:Lcom/android/mms/ui/OnItemDoubleClickListener;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->-set0(Lcom/android/mms/ui/OnItemDoubleClickListener;Landroid/view/View;)Landroid/view/View;

    .line 113
    return-void
.end method

.method public onTick(J)V
    .locals 0

    .prologue
    .line 106
    return-void
.end method
