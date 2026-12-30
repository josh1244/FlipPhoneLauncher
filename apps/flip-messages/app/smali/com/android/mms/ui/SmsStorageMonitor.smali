.class public Lcom/android/mms/ui/SmsStorageMonitor;
.super Landroid/content/BroadcastReceiver;
.source "SmsStorageMonitor.java"


# static fields
.field private static mNotificationManager:Landroid/app/NotificationManager;


# instance fields
.field private final NOTIFICATION_STORAGE_LIMITED_ID:I

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 28
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    .line 30
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/SmsStorageMonitor;->NOTIFICATION_STORAGE_LIMITED_ID:I

    .line 28
    return-void
.end method

.method private cancelStorageLimitedWarning()V
    .locals 2

    .prologue
    .line 60
    sget-object v0, Lcom/android/mms/ui/SmsStorageMonitor;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 61
    return-void
.end method

.method private notifyReachStorageLimited()V
    .locals 3

    .prologue
    .line 51
    new-instance v0, Landroid/app/Notification$Builder;

    iget-object v1, p0, Lcom/android/mms/ui/SmsStorageMonitor;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    .line 52
    const v1, 0x7f030001

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 53
    iget-object v1, p0, Lcom/android/mms/ui/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const v2, 0x7f0a0198

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 54
    iget-object v1, p0, Lcom/android/mms/ui/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const v2, 0x7f0a0199

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 55
    const/4 v1, 0x1

    .line 51
    invoke-virtual {v0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v0

    .line 56
    sget-object v1, Lcom/android/mms/ui/SmsStorageMonitor;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/4 v2, -0x1

    invoke-virtual {v1, v2, v0}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    .line 57
    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 2

    .prologue
    .line 35
    iput-object p1, p0, Lcom/android/mms/ui/SmsStorageMonitor;->mContext:Landroid/content/Context;

    .line 36
    sget-object v0, Lcom/android/mms/ui/SmsStorageMonitor;->mNotificationManager:Landroid/app/NotificationManager;

    if-nez v0, :cond_0

    .line 38
    iget-object v0, p0, Lcom/android/mms/ui/SmsStorageMonitor;->mContext:Landroid/content/Context;

    const-string/jumbo v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 37
    sput-object v0, Lcom/android/mms/ui/SmsStorageMonitor;->mNotificationManager:Landroid/app/NotificationManager;

    .line 40
    :cond_0
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 41
    const-string/jumbo v1, "android.intent.action.DEVICE_STORAGE_FULL"

    .line 40
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 42
    invoke-direct {p0}, Lcom/android/mms/ui/SmsStorageMonitor;->notifyReachStorageLimited()V

    .line 47
    :cond_1
    :goto_0
    return-void

    .line 43
    :cond_2
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 44
    const-string/jumbo v1, "android.intent.action.DEVICE_STORAGE_NOT_FULL"

    .line 43
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 45
    invoke-direct {p0}, Lcom/android/mms/ui/SmsStorageMonitor;->cancelStorageLimitedWarning()V

    goto :goto_0
.end method
