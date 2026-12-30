.class Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;
.super Landroid/text/method/LinkMovementMethod;
.source "ViewMessageActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ViewMessageActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LinkOptionsMovementMethod"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/ViewMessageActivity;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/ViewMessageActivity;)V
    .locals 0

    .prologue
    .line 454
    iput-object p1, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-direct {p0}, Landroid/text/method/LinkMovementMethod;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/ViewMessageActivity;Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;-><init>(Lcom/android/mms/ui/ViewMessageActivity;)V

    return-void
.end method


# virtual methods
.method protected handleMovementKey(Landroid/widget/TextView;Landroid/text/Spannable;IILandroid/view/KeyEvent;)Z
    .locals 5

    .prologue
    const/4 v2, -0x1

    const/4 v4, 0x0

    .line 459
    invoke-super/range {p0 .. p5}, Landroid/text/method/LinkMovementMethod;->handleMovementKey(Landroid/widget/TextView;Landroid/text/Spannable;IILandroid/view/KeyEvent;)Z

    .line 461
    packed-switch p3, :pswitch_data_0

    .line 497
    return v4

    .line 466
    :pswitch_0
    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    .line 467
    invoke-virtual {p1}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    .line 468
    if-eq v0, v2, :cond_0

    if-ne v1, v2, :cond_1

    .line 469
    :cond_0
    return v4

    .line 471
    :cond_1
    if-le v0, v1, :cond_3

    move v2, v1

    move v1, v0

    .line 476
    :goto_0
    const-class v0, Landroid/text/style/URLSpan;

    invoke-interface {p2, v2, v1, v0}, Landroid/text/Spannable;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/URLSpan;

    .line 477
    iget-object v3, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-interface {p2, v2, v1}, Landroid/text/Spannable;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lcom/android/mms/ui/ViewMessageActivity;->-set0(Lcom/android/mms/ui/ViewMessageActivity;Ljava/lang/String;)Ljava/lang/String;

    .line 478
    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    iget-object v2, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-static {v2, v0}, Lcom/android/mms/ui/ViewMessageActivity;->-wrap0(Lcom/android/mms/ui/ViewMessageActivity;[Landroid/text/style/URLSpan;)I

    move-result v0

    invoke-static {v1, v0}, Lcom/android/mms/ui/ViewMessageActivity;->-set1(Lcom/android/mms/ui/ViewMessageActivity;I)I

    .line 479
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ViewMessageActivity;->-get1(Lcom/android/mms/ui/ViewMessageActivity;)I

    move-result v1

    invoke-static {v0, v1}, Lcom/android/mms/ui/ViewMessageActivity;->-wrap1(Lcom/android/mms/ui/ViewMessageActivity;I)V

    .line 481
    iget-object v0, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-static {v0}, Lcom/android/mms/ui/ViewMessageActivity;->-get2(Lcom/android/mms/ui/ViewMessageActivity;)I

    move-result v0

    iget-object v1, p0, Lcom/android/mms/ui/ViewMessageActivity$LinkOptionsMovementMethod;->this$0:Lcom/android/mms/ui/ViewMessageActivity;

    invoke-static {v1}, Lcom/android/mms/ui/ViewMessageActivity;->-get0(Lcom/android/mms/ui/ViewMessageActivity;)I

    move-result v1

    if-lt v0, v1, :cond_2

    .line 492
    return v4

    .line 495
    :cond_2
    const/4 v0, 0x1

    return v0

    :cond_3
    move v2, v0

    goto :goto_0

    .line 461
    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method
