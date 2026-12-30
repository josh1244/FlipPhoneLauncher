.class Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;
.super Ljava/lang/Object;
.source "MoretAtachmentView.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/mms/ui/MoretAtachmentView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ViewOnFocusChanageListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MoretAtachmentView;


# direct methods
.method private constructor <init>(Lcom/android/mms/ui/MoretAtachmentView;)V
    .locals 0

    .prologue
    .line 186
    iput-object p1, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/mms/ui/MoretAtachmentView;Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;-><init>(Lcom/android/mms/ui/MoretAtachmentView;)V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 190
    const v0, 0x7f0f0013

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 191
    if-eqz p2, :cond_0

    .line 192
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    invoke-static {v1, v2}, Lcom/android/mms/ui/MoretAtachmentView;->-set0(Lcom/android/mms/ui/MoretAtachmentView;I)I

    .line 193
    const v1, 0x7f0200d3

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 196
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-static {v0}, Lcom/android/mms/ui/MoretAtachmentView;->-get0(Lcom/android/mms/ui/MoretAtachmentView;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->-set2(Lcom/android/mms/ui/MoretAtachmentView;Ljava/lang/String;)Ljava/lang/String;

    .line 197
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/android/mms/ui/MoretAtachmentView;->-set1(Lcom/android/mms/ui/MoretAtachmentView;Z)Z

    .line 198
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->setMenubar()V

    .line 199
    iget-object v1, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-static {v0}, Lcom/android/mms/ui/MoretAtachmentView;->-get1(Lcom/android/mms/ui/MoretAtachmentView;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    invoke-static {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->-set3(Lcom/android/mms/ui/MoretAtachmentView;Landroid/net/Uri;)Landroid/net/Uri;

    .line 207
    :goto_0
    return-void

    .line 201
    :cond_0
    const v1, 0x7f0200d4

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 202
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/android/mms/ui/MoretAtachmentView;->-set1(Lcom/android/mms/ui/MoretAtachmentView;Z)Z

    .line 203
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-static {v0, v2}, Lcom/android/mms/ui/MoretAtachmentView;->-set2(Lcom/android/mms/ui/MoretAtachmentView;Ljava/lang/String;)Ljava/lang/String;

    .line 204
    iget-object v0, p0, Lcom/android/mms/ui/MoretAtachmentView$ViewOnFocusChanageListener;->this$0:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-static {v0, v2}, Lcom/android/mms/ui/MoretAtachmentView;->-set3(Lcom/android/mms/ui/MoretAtachmentView;Landroid/net/Uri;)Landroid/net/Uri;

    goto :goto_0
.end method
