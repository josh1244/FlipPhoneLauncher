.class public Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;
.super Ljava/lang/Object;
.source "MessageReportActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MessageReportActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "MessageReportItem"
.end annotation


# instance fields
.field recipient:Ljava/lang/String;

.field resId:I

.field statusText:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/mms/ui/MessageReportActivity;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/MessageReportActivity;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .prologue
    .line 623
    iput-object p1, p0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->this$0:Lcom/android/mms/ui/MessageReportActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 624
    iput-object p2, p0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->recipient:Ljava/lang/String;

    .line 625
    iput p3, p0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->resId:I

    .line 626
    iput-object p4, p0, Lcom/android/mms/ui/MessageReportActivity$MessageReportItem;->statusText:Ljava/lang/String;

    .line 627
    return-void
.end method
