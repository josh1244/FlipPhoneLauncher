.class public Lcom/android/mms/ui/PermissionGuardActivity;
.super Landroid/app/Activity;
.source "PermissionGuardActivity.java"


# static fields
.field private static PERMISSION_DENY_THRESHOLD_MILLLIS:J


# instance fields
.field private mExit:Landroid/widget/TextView;

.field private mExtPermissions:[Ljava/lang/String;

.field mGrantPermission:Z

.field private mNext:Landroid/widget/TextView;

.field private mOriginalIntent:Landroid/content/Intent;

.field private mRequestTime:J

.field private mSettings:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 59
    const-wide/16 v0, 0xfa

    sput-wide v0, Lcom/android/mms/ui/PermissionGuardActivity;->PERMISSION_DENY_THRESHOLD_MILLLIS:J

    .line 53
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 53
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mGrantPermission:Z

    .line 53
    return-void
.end method

.method private enter()V
    .locals 2

    .prologue
    .line 170
    iget-boolean v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mGrantPermission:Z

    if-nez v0, :cond_0

    .line 171
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mOriginalIntent:Landroid/content/Intent;

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Intent;)V

    .line 172
    const-string/jumbo v1, "com.android.mms.ui.PermissionGuardActivity"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 173
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->startActivity(Landroid/content/Intent;)V

    .line 177
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->finish()V

    .line 178
    return-void

    .line 175
    :cond_0
    const v0, 0x7f0a0256

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private redirectIfNeeded()Z
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 157
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 158
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasBasicPermissions()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 159
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    .line 158
    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->hasPermissions([Ljava/lang/String;)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_2

    .line 160
    return v1

    :cond_0
    move v0, v1

    .line 158
    goto :goto_0

    .line 162
    :cond_1
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasBasicPermissions()Z

    move-result v0

    if-nez v0, :cond_2

    .line 163
    return v1

    .line 165
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->enter()V

    .line 166
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method protected goRequestPermissions()V
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 106
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mRequestTime:J

    .line 107
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 108
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getMissingBasicPermissions()[Ljava/lang/String;

    move-result-object v3

    move v0, v1

    .line 109
    :goto_0
    array-length v4, v3

    if-ge v0, v4, :cond_0

    .line 110
    aget-object v4, v3, v0

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 109
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 112
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 113
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    array-length v0, v0

    if-ge v1, v0, :cond_1

    .line 114
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    aget-object v0, v0, v1

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 117
    :cond_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    .line 118
    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    .line 119
    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/PermissionGuardActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 120
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .prologue
    const/4 v1, 0x0

    .line 72
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 73
    invoke-virtual {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v2, "ext_permissions"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getStringArray(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExtPermissions:[Ljava/lang/String;

    .line 74
    invoke-virtual {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v2, "original_intent"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    iput-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mOriginalIntent:Landroid/content/Intent;

    .line 75
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mOriginalIntent:Landroid/content/Intent;

    invoke-virtual {v0}, Landroid/content/Intent;->getFlags()I

    move-result v0

    and-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mGrantPermission:Z

    .line 76
    invoke-direct {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->redirectIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 77
    return-void

    :cond_0
    move v0, v1

    .line 75
    goto :goto_0

    .line 79
    :cond_1
    const v0, 0x7f040044

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->setContentView(I)V

    .line 80
    const v0, 0x7f0f011b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExit:Landroid/widget/TextView;

    .line 81
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mExit:Landroid/widget/TextView;

    new-instance v1, Lcom/android/mms/ui/PermissionGuardActivity$1;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/PermissionGuardActivity$1;-><init>(Lcom/android/mms/ui/PermissionGuardActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    const v0, 0x7f0f011c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mNext:Landroid/widget/TextView;

    .line 88
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mNext:Landroid/widget/TextView;

    new-instance v1, Lcom/android/mms/ui/PermissionGuardActivity$2;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/PermissionGuardActivity$2;-><init>(Lcom/android/mms/ui/PermissionGuardActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    const v0, 0x7f0f011d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mSettings:Landroid/widget/TextView;

    .line 95
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mSettings:Landroid/widget/TextView;

    new-instance v1, Lcom/android/mms/ui/PermissionGuardActivity$3;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/PermissionGuardActivity$3;-><init>(Lcom/android/mms/ui/PermissionGuardActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    return-void
.end method

.method protected onDestroy()V
    .locals 0

    .prologue
    .line 183
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 184
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 6

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 125
    array-length v2, p3

    if-nez v2, :cond_0

    .line 126
    return-void

    .line 128
    :cond_0
    if-ne p1, v0, :cond_3

    move v2, v0

    move v0, v1

    .line 130
    :goto_0
    array-length v3, p3

    if-ge v0, v3, :cond_2

    .line 131
    aget v3, p3, v0

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    move v2, v1

    .line 130
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 135
    :cond_2
    if-eqz v2, :cond_4

    .line 136
    invoke-direct {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->enter()V

    .line 146
    :cond_3
    :goto_1
    return-void

    .line 138
    :cond_4
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 139
    iget-wide v4, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mRequestTime:J

    sub-long/2addr v2, v4

    sget-wide v4, Lcom/android/mms/ui/PermissionGuardActivity;->PERMISSION_DENY_THRESHOLD_MILLLIS:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_3

    .line 140
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mNext:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 141
    iget-object v0, p0, Lcom/android/mms/ui/PermissionGuardActivity;->mSettings:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 142
    const v0, 0x7f0f011a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/PermissionGuardActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1
.end method

.method protected onResume()V
    .locals 1

    .prologue
    .line 150
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 151
    invoke-direct {p0}, Lcom/android/mms/ui/PermissionGuardActivity;->redirectIfNeeded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 152
    return-void

    .line 154
    :cond_0
    return-void
.end method
