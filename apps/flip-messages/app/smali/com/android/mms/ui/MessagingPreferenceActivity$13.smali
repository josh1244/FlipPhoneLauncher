.class Lcom/android/mms/ui/MessagingPreferenceActivity$13;
.super Ljava/lang/Object;
.source "MessagingPreferenceActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/mms/ui/MessagingPreferenceActivity;->showLimitNumberPicker()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

.field final synthetic val$pick_number:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/android/mms/ui/MessagingPreferenceActivity;Landroid/widget/TextView;)V
    .locals 0

    .prologue
    .line 1
    iput-object p1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    iput-object p2, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    .line 1963
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1
    return-void
.end method


# virtual methods
.method public onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 6

    .prologue
    const v5, 0x7f0a0269

    const/4 v4, 0x0

    const/4 v0, 0x0

    const/4 v2, 0x1

    .line 1967
    const/16 v1, 0x13

    if-eq p2, v1, :cond_0

    const/16 v1, 0x16

    if-ne p2, v1, :cond_1

    .line 1968
    :cond_0
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_1

    .line 1969
    iget-object v0, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 1970
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1972
    return v2

    .line 1973
    :cond_1
    const/16 v1, 0x15

    if-eq p2, v1, :cond_2

    const/16 v1, 0x14

    if-ne p2, v1, :cond_4

    .line 1974
    :cond_2
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_4

    .line 1975
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 1976
    if-nez v1, :cond_3

    .line 1977
    :goto_0
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1979
    return v2

    .line 1976
    :cond_3
    add-int/lit8 v0, v1, -0x1

    goto :goto_0

    .line 1980
    :cond_4
    if-ne p2, v2, :cond_5

    .line 1981
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_5

    .line 1982
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 1983
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get2(Lcom/android/mms/ui/MessagingPreferenceActivity;)Landroid/widget/MenuBar;

    move-result-object v1

    invoke-virtual {v1, v0, v5, v0, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 1984
    return v2

    .line 1985
    :cond_5
    const/4 v1, 0x2

    if-ne p2, v1, :cond_7

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_7

    .line 1987
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get4(Lcom/android/mms/ui/MessagingPreferenceActivity;)Lcom/android/mms/util/Recycler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    iget-object v3, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/mms/util/Recycler;->setMessageLimit(Landroid/content/Context;I)V

    .line 1988
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get3(Lcom/android/mms/ui/MessagingPreferenceActivity;)Lcom/android/mms/util/Recycler;

    move-result-object v1

    iget-object v2, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    iget-object v3, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->val$pick_number:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/android/mms/util/Recycler;->setMessageLimit(Landroid/content/Context;I)V

    .line 1989
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    const v2, 0x7f0a02a0

    invoke-static {v1, v2}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap6(Lcom/android/mms/ui/MessagingPreferenceActivity;I)V

    .line 1990
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-wrap5(Lcom/android/mms/ui/MessagingPreferenceActivity;)V

    .line 1992
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v1

    new-instance v2, Lcom/android/mms/ui/MessagingPreferenceActivity$13$1;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/MessagingPreferenceActivity$13$1;-><init>(Lcom/android/mms/ui/MessagingPreferenceActivity$13;)V

    .line 2007
    const v3, 0x7f0a00ca

    .line 1992
    invoke-virtual {v1, v2, v4, v3}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 2009
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2011
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get2(Lcom/android/mms/ui/MessagingPreferenceActivity;)Landroid/widget/MenuBar;

    move-result-object v1

    invoke-virtual {v1, v0, v5, v0, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 2020
    :cond_6
    return v0

    .line 2012
    :cond_7
    const/4 v1, 0x4

    if-ne p2, v1, :cond_6

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result v1

    if-ne v1, v2, :cond_6

    .line 2013
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    .line 2015
    iget-object v1, p0, Lcom/android/mms/ui/MessagingPreferenceActivity$13;->this$0:Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-static {v1}, Lcom/android/mms/ui/MessagingPreferenceActivity;->-get2(Lcom/android/mms/ui/MessagingPreferenceActivity;)Landroid/widget/MenuBar;

    move-result-object v1

    invoke-virtual {v1, v0, v5, v0, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 2016
    return v2
.end method
