.class public Lcom/android/mms/util/MaterialProgressBar;
.super Landroid/widget/ProgressBar;
.source "MaterialProgressBar.java"


# instance fields
.field private animator:Landroid/animation/Animator;

.field private final duration:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    .prologue
    .line 40
    const/4 v0, 0x0

    const/4 v1, -0x1

    invoke-direct {p0, p1, v0, v1}, Lcom/android/mms/util/MaterialProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 41
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 44
    const/4 v0, -0x1

    invoke-direct {p0, p1, p2, v0}, Lcom/android/mms/util/MaterialProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 45
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 48
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 35
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    .line 50
    sget-object v0, Lcom/android/mms/R$styleable;->MaterialProgressBar:[I

    invoke-virtual {p1, p2, v0, p3, v5}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v1

    .line 54
    const/4 v0, 0x2

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {v1, v0, v2}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    .line 55
    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v2

    .line 56
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x10e0001

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    .line 57
    const/4 v4, 0x3

    invoke-virtual {v1, v4, v3}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v3

    iput v3, p0, Lcom/android/mms/util/MaterialProgressBar;->duration:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 59
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 61
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 63
    const v3, 0x108006c

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/android/mms/util/MaterialProgressBar;->setProgressDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 64
    invoke-direct {p0, v0, v2}, Lcom/android/mms/util/MaterialProgressBar;->createIndeterminateProgressDrawable(II)V

    .line 65
    const/16 v0, 0x3e8

    invoke-virtual {p0, v0}, Lcom/android/mms/util/MaterialProgressBar;->setMax(I)V

    .line 66
    invoke-super {p0, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 67
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/android/mms/util/MaterialProgressBar;->setIndeterminate(Z)V

    .line 68
    return-void

    .line 58
    :catchall_0
    move-exception v0

    .line 59
    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

    .line 58
    throw v0
.end method

.method private createClipDrawable(I)Landroid/graphics/drawable/Drawable;
    .locals 4
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .prologue
    .line 81
    invoke-direct {p0, p1}, Lcom/android/mms/util/MaterialProgressBar;->createShapeDrawable(I)Landroid/graphics/drawable/ShapeDrawable;

    move-result-object v0

    .line 82
    new-instance v1, Landroid/graphics/drawable/ClipDrawable;

    const v2, 0x800003

    const/4 v3, 0x1

    invoke-direct {v1, v0, v2, v3}, Landroid/graphics/drawable/ClipDrawable;-><init>(Landroid/graphics/drawable/Drawable;II)V

    .line 83
    return-object v1
.end method

.method private createIndeterminateAnimator()Landroid/animation/Animator;
    .locals 5

    .prologue
    .line 120
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 121
    const-string/jumbo v1, "secondaryProgress"

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-direct {p0, v1, v2}, Lcom/android/mms/util/MaterialProgressBar;->getAnimator(Ljava/lang/String;Landroid/view/animation/Interpolator;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    .line 122
    const-string/jumbo v2, "progress"

    new-instance v3, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v3}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-direct {p0, v2, v3}, Lcom/android/mms/util/MaterialProgressBar;->getAnimator(Ljava/lang/String;Landroid/view/animation/Interpolator;)Landroid/animation/ObjectAnimator;

    move-result-object v2

    .line 123
    const/4 v3, 0x2

    new-array v3, v3, [Landroid/animation/Animator;

    const/4 v4, 0x0

    aput-object v1, v3, v4

    const/4 v1, 0x1

    aput-object v2, v3, v1

    invoke-virtual {v0, v3}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 124
    iget v1, p0, Lcom/android/mms/util/MaterialProgressBar;->duration:I

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    .line 125
    return-object v0
.end method

.method private createIndeterminateProgressDrawable(II)V
    .locals 3
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param
    .param p2    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .prologue
    .line 71
    invoke-virtual {p0}, Lcom/android/mms/util/MaterialProgressBar;->getProgressDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/LayerDrawable;

    .line 72
    if-eqz v0, :cond_0

    .line 73
    invoke-virtual {v0}, Landroid/graphics/drawable/LayerDrawable;->mutate()Landroid/graphics/drawable/Drawable;

    .line 74
    invoke-direct {p0, p1}, Lcom/android/mms/util/MaterialProgressBar;->createShapeDrawable(I)Landroid/graphics/drawable/ShapeDrawable;

    move-result-object v1

    const/high16 v2, 0x1020000

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    .line 75
    invoke-direct {p0, p1}, Lcom/android/mms/util/MaterialProgressBar;->createClipDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const v2, 0x102000d

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    .line 76
    invoke-direct {p0, p2}, Lcom/android/mms/util/MaterialProgressBar;->createClipDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const v2, 0x102000f

    invoke-virtual {v0, v2, v1}, Landroid/graphics/drawable/LayerDrawable;->setDrawableByLayerId(ILandroid/graphics/drawable/Drawable;)Z

    .line 78
    :cond_0
    return-void
.end method

.method private createShapeDrawable(I)Landroid/graphics/drawable/ShapeDrawable;
    .locals 5
    .param p1    # I
        .annotation build Landroid/support/annotation/ColorInt;
        .end annotation
    .end param

    .prologue
    const/16 v4, 0x8

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/high16 v2, 0x42c80000    # 100.0f

    .line 90
    new-array v0, v4, [F

    aput v2, v0, v1

    const/4 v1, 0x1

    aput v2, v0, v1

    const/4 v1, 0x2

    aput v2, v0, v1

    const/4 v1, 0x3

    aput v2, v0, v1

    const/4 v1, 0x4

    aput v2, v0, v1

    const/4 v1, 0x5

    aput v2, v0, v1

    const/4 v1, 0x6

    aput v2, v0, v1

    const/4 v1, 0x7

    aput v2, v0, v1

    .line 92
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, v3, v3, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 93
    new-array v2, v4, [F

    fill-array-data v2, :array_0

    .line 94
    new-instance v3, Landroid/graphics/drawable/shapes/RoundRectShape;

    invoke-direct {v3, v0, v1, v2}, Landroid/graphics/drawable/shapes/RoundRectShape;-><init>([FLandroid/graphics/RectF;[F)V

    .line 95
    new-instance v0, Landroid/graphics/drawable/ShapeDrawable;

    invoke-direct {v0, v3}, Landroid/graphics/drawable/ShapeDrawable;-><init>(Landroid/graphics/drawable/shapes/Shape;)V

    .line 96
    invoke-direct {p0, v0, p1}, Lcom/android/mms/util/MaterialProgressBar;->setColour(Landroid/graphics/drawable/ShapeDrawable;I)V

    .line 97
    return-object v0

    .line 93
    nop

    :array_0
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
    .end array-data
.end method

.method private getAnimator(Ljava/lang/String;Landroid/view/animation/Interpolator;)Landroid/animation/ObjectAnimator;
    .locals 4
    .annotation build Landroid/support/annotation/NonNull;
    .end annotation

    .prologue
    .line 130
    const/4 v0, 0x0

    const/16 v1, 0x3e8

    filled-new-array {v0, v1}, [I

    move-result-object v0

    invoke-static {p0, p1, v0}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 131
    invoke-virtual {v0, p2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 132
    iget v1, p0, Lcom/android/mms/util/MaterialProgressBar;->duration:I

    int-to-long v2, v1

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 133
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 134
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 135
    return-object v0
.end method

.method private isStarted()Z
    .locals 1

    .prologue
    .line 116
    iget-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->isStarted()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private setColour(Landroid/graphics/drawable/ShapeDrawable;I)V
    .locals 1

    .prologue
    .line 101
    invoke-virtual {p1}, Landroid/graphics/drawable/ShapeDrawable;->getPaint()Landroid/graphics/Paint;

    move-result-object v0

    .line 102
    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    return-void
.end method


# virtual methods
.method public declared-synchronized setIndeterminate(Z)V
    .locals 1

    .prologue
    monitor-enter p0

    .line 107
    :try_start_0
    invoke-direct {p0}, Lcom/android/mms/util/MaterialProgressBar;->isStarted()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    if-eqz v0, :cond_0

    monitor-exit p0

    .line 108
    return-void

    .line 110
    :cond_0
    :try_start_1
    invoke-direct {p0}, Lcom/android/mms/util/MaterialProgressBar;->createIndeterminateAnimator()Landroid/animation/Animator;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    .line 111
    iget-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    invoke-virtual {v0, p0}, Landroid/animation/Animator;->setTarget(Ljava/lang/Object;)V

    .line 112
    iget-object v0, p0, Lcom/android/mms/util/MaterialProgressBar;->animator:Landroid/animation/Animator;

    invoke-virtual {v0}, Landroid/animation/Animator;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    .line 113
    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method
