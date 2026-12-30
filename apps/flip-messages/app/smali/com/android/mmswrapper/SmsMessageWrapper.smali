.class public Lcom/android/mmswrapper/SmsMessageWrapper;
.super Ljava/lang/Object;
.source "SmsMessageWrapper.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 34
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getSubId(Landroid/telephony/SmsMessage;)I
    .locals 4

    .prologue
    .line 38
    invoke-virtual {p0}, Landroid/telephony/SmsMessage;->getSubId()I

    move-result v0

    .line 39
    const-string/jumbo v1, "SmsMessageWrapper"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getSubId="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/android/mmswrapper/LogUtils;->logi(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    return v0
.end method
