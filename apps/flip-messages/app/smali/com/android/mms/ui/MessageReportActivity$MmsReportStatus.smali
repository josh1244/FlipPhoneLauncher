.class final Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;
.super Ljava/lang/Object;
.source "MessageReportActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MessageReportActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MmsReportStatus"
.end annotation


# instance fields
.field final deliveryStatus:I

.field final readStatus:I


# direct methods
.method public constructor <init>(II)V
    .locals 0

    .prologue
    .line 588
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 589
    iput p1, p0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;->deliveryStatus:I

    .line 590
    iput p2, p0, Lcom/android/mms/ui/MessageReportActivity$MmsReportStatus;->readStatus:I

    .line 591
    return-void
.end method
