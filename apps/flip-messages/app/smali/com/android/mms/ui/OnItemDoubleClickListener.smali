.class public abstract Lcom/android/mms/ui/OnItemDoubleClickListener;
.super Ljava/lang/Object;
.source "OnItemDoubleClickListener.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private mClickedView:Landroid/view/View;

.field private mState:I

.field private mTimer:Landroid/os/CountDownTimer;


# direct methods
.method static synthetic -set0(Lcom/android/mms/ui/OnItemDoubleClickListener;Landroid/view/View;)Landroid/view/View;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mClickedView:Landroid/view/View;

    return-object p1
.end method

.method static synthetic -set1(Lcom/android/mms/ui/OnItemDoubleClickListener;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/OnItemDoubleClickListener;Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->handleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    return-void
.end method

.method static synthetic -wrap1(Lcom/android/mms/ui/OnItemDoubleClickListener;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logD(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/OnItemDoubleClickListener;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logV(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 45
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mClickedView:Landroid/view/View;

    .line 47
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    .line 39
    return-void
.end method

.method private handleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    const-wide/16 v2, 0x12c

    const/4 v1, 0x0

    .line 96
    const/4 v0, 0x2

    iput v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    .line 97
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    if-eqz v0, :cond_0

    .line 98
    const-string/jumbo v0, "handleClick reset timer"

    invoke-direct {p0, v0}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logV(Ljava/lang/String;)V

    .line 99
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->cancel()V

    .line 100
    iput-object v1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    .line 102
    :cond_0
    new-instance v0, Lcom/android/mms/ui/OnItemDoubleClickListener$2;

    move-object v1, p0

    move-wide v4, v2

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/OnItemDoubleClickListener$2;-><init>(Lcom/android/mms/ui/OnItemDoubleClickListener;JJ)V

    iput-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    .line 115
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 116
    return-void
.end method

.method private logD(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 122
    return-void
.end method

.method private logV(Ljava/lang/String;)V
    .locals 0

    .prologue
    .line 128
    return-void
.end method

.method private waitForNextClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 76
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    .line 77
    iput-object p2, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mClickedView:Landroid/view/View;

    .line 78
    new-instance v0, Lcom/android/mms/ui/OnItemDoubleClickListener$1;

    const-wide/16 v2, 0x12c

    const-wide/16 v4, 0x12c

    move-object v1, p0

    move-object v6, p1

    move-object v7, p2

    move v8, p3

    move-wide/from16 v9, p4

    invoke-direct/range {v0 .. v10}, Lcom/android/mms/ui/OnItemDoubleClickListener$1;-><init>(Lcom/android/mms/ui/OnItemDoubleClickListener;JJLandroid/widget/AdapterView;Landroid/view/View;IJ)V

    iput-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    .line 91
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mTimer:Landroid/os/CountDownTimer;

    invoke-virtual {v0}, Landroid/os/CountDownTimer;->start()Landroid/os/CountDownTimer;

    .line 92
    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .prologue
    .line 51
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "onItemClick mState = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logV(Ljava/lang/String;)V

    .line 52
    iget v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mState:I

    packed-switch v0, :pswitch_data_0

    .line 72
    :goto_0
    :pswitch_0
    return-void

    .line 54
    :pswitch_1
    invoke-direct/range {p0 .. p5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->waitForNextClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    goto :goto_0

    .line 57
    :pswitch_2
    invoke-direct/range {p0 .. p5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->handleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    .line 58
    iget-object v0, p0, Lcom/android/mms/ui/OnItemDoubleClickListener;->mClickedView:Landroid/view/View;

    if-ne v0, p2, :cond_0

    .line 59
    const-string/jumbo v0, "onItemDoubleClick"

    invoke-direct {p0, v0}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logD(Ljava/lang/String;)V

    .line 60
    invoke-virtual/range {p0 .. p5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->onItemDoubleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    goto :goto_0

    .line 62
    :cond_0
    const-string/jumbo v0, "Different view onItemSingleClick!"

    invoke-direct {p0, v0}, Lcom/android/mms/ui/OnItemDoubleClickListener;->logD(Ljava/lang/String;)V

    .line 63
    invoke-virtual/range {p0 .. p5}, Lcom/android/mms/ui/OnItemDoubleClickListener;->onItemSingleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V

    goto :goto_0

    .line 52
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method public abstract onItemDoubleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation
.end method

.method public abstract onItemSingleClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation
.end method
