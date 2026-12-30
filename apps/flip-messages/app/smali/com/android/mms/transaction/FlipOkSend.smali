.class public final Lcom/android/mms/transaction/FlipOkSend;
.super Ljava/lang/Object;
.source "FlipOkSend.java"


# static fields
.field private static final SAME_PRESS_MS:J = 0x2bcL

.field private static lastSendAt:J


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static onEditorAction(Landroid/app/Activity;Landroid/view/KeyEvent;)V
    .locals 6

    .line 17
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 18
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 19
    sget-wide v2, Lcom/android/mms/transaction/FlipOkSend;->lastSendAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2bc

    cmp-long p1, v2, v4

    if-gez p1, :cond_1

    return-void

    .line 20
    :cond_1
    sput-wide v0, Lcom/android/mms/transaction/FlipOkSend;->lastSendAt:J

    .line 21
    new-instance p1, Landroid/view/KeyEvent;

    const/4 v0, 0x0

    const/16 v1, 0x17

    invoke-direct {p1, v0, v1}, Landroid/view/KeyEvent;-><init>(II)V

    invoke-virtual {p0, v1, p1}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    .line 22
    return-void
.end method
