.class Lcom/android/mms/ui/ManageSimMessages$CopyThread;
.super Landroid/os/AsyncTask;
.source "ManageSimMessages.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/ManageSimMessages;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "CopyThread"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask",
        "<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Boolean;",
        ">;"
    }
.end annotation


# instance fields
.field private mAddress:Ljava/lang/String;

.field private mBody:Ljava/lang/String;

.field private mDate:Ljava/lang/Long;

.field private mStatus:I

.field private mSubId:I

.field final synthetic this$0:Lcom/android/mms/ui/ManageSimMessages;


# direct methods
.method public constructor <init>(Lcom/android/mms/ui/ManageSimMessages;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;II)V
    .locals 1

    .prologue
    const/4 v0, 0x0

    .line 893
    iput-object p1, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    .line 887
    iput-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mAddress:Ljava/lang/String;

    .line 888
    iput-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mBody:Ljava/lang/String;

    .line 890
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mSubId:I

    .line 894
    iput-object p2, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mAddress:Ljava/lang/String;

    .line 895
    iput-object p3, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mBody:Ljava/lang/String;

    .line 896
    iput-object p4, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mDate:Ljava/lang/Long;

    .line 897
    iput p5, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mSubId:I

    .line 898
    iput p6, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mStatus:I

    .line 899
    return-void
.end method


# virtual methods
.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;
    .locals 6

    .prologue
    .line 903
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    iget-object v1, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mAddress:Ljava/lang/String;

    iget-object v2, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mBody:Ljava/lang/String;

    iget-object v3, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mDate:Ljava/lang/Long;

    iget v4, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mSubId:I

    iget v5, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->mStatus:I

    invoke-static/range {v0 .. v5}, Lcom/android/mms/ui/ManageSimMessages;->-wrap1(Lcom/android/mms/ui/ManageSimMessages;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Long;II)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    .prologue
    .line 901
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method protected onPostExecute(Ljava/lang/Boolean;)V
    .locals 2

    .prologue
    .line 908
    iget-object v0, p0, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->this$0:Lcom/android/mms/ui/ManageSimMessages;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    invoke-static {v0, v1}, Lcom/android/mms/ui/ManageSimMessages;->-wrap4(Lcom/android/mms/ui/ManageSimMessages;Z)V

    .line 909
    return-void
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .prologue
    .line 906
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ManageSimMessages$CopyThread;->onPostExecute(Ljava/lang/Boolean;)V

    return-void
.end method
