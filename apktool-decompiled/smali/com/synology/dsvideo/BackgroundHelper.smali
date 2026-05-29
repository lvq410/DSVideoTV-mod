.class public Lcom/synology/dsvideo/BackgroundHelper;
.super Ljava/lang/Object;
.source "BackgroundHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;
    }
.end annotation


# static fields
.field private static final BACKGROUND_UPDATE_DELAY:I = 0x12c


# instance fields
.field private mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

.field private mBackgroundTimer:Ljava/util/Timer;

.field private mBackgroundURI:Ljava/lang/String;

.field private mDefaultBackground:Landroid/graphics/drawable/Drawable;

.field private mFragment:Landroid/support/v4/app/Fragment;

.field private final mHandler:Landroid/os/Handler;

.field private mMetrics:Landroid/util/DisplayMetrics;

.field private mTarget:Lcom/bumptech/glide/request/target/Target;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/bumptech/glide/request/target/Target<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/support/v4/app/Fragment;)V
    .locals 2

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mHandler:Landroid/os/Handler;

    .line 43
    invoke-virtual {p1}, Landroid/support/v4/app/Fragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    .line 44
    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mFragment:Landroid/support/v4/app/Fragment;

    .line 45
    invoke-static {v0}, Landroid/support/v17/leanback/app/BackgroundManager;->getInstance(Landroid/app/Activity;)Landroid/support/v17/leanback/app/BackgroundManager;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

    .line 46
    invoke-virtual {p1}, Landroid/support/v17/leanback/app/BackgroundManager;->isAttached()Z

    move-result p1

    if-nez p1, :cond_0

    .line 47
    iget-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/support/v17/leanback/app/BackgroundManager;->attach(Landroid/view/Window;)V

    :cond_0
    const p1, 0x7f080066

    .line 49
    invoke-virtual {v0, p1}, Landroid/app/Activity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mDefaultBackground:Landroid/graphics/drawable/Drawable;

    .line 50
    new-instance p1, Landroid/util/DisplayMetrics;

    invoke-direct {p1}, Landroid/util/DisplayMetrics;-><init>()V

    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mMetrics:Landroid/util/DisplayMetrics;

    .line 51
    invoke-virtual {v0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mMetrics:Landroid/util/DisplayMetrics;

    invoke-virtual {p1, v0}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/BackgroundHelper;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 0

    .line 30
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/BackgroundHelper;->getDimmedBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/dsvideo/BackgroundHelper;)Landroid/support/v17/leanback/app/BackgroundManager;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/dsvideo/BackgroundHelper;)Landroid/os/Handler;
    .locals 0

    .line 30
    iget-object p0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mHandler:Landroid/os/Handler;

    return-object p0
.end method

.method private getDimmedBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 5

    .line 122
    invoke-static {p1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 123
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 124
    new-instance v1, Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 125
    new-instance v2, Landroid/graphics/LightingColorFilter;

    const v3, 0x7f7f7f

    const/4 v4, 0x0

    invoke-direct {v2, v3, v4}, Landroid/graphics/LightingColorFilter;-><init>(II)V

    .line 126
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 127
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v0, p1, v2, v1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    return-object p1
.end method

.method private startBackgroundTimer()V
    .locals 4

    .line 74
    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundTimer:Ljava/util/Timer;

    .line 75
    new-instance v1, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/synology/dsvideo/BackgroundHelper$UpdateBackgroundTask;-><init>(Lcom/synology/dsvideo/BackgroundHelper;Lcom/synology/dsvideo/BackgroundHelper$1;)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;J)V

    return-void
.end method


# virtual methods
.method public clearBackgroundTask()V
    .locals 3

    .line 79
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundTimer:Ljava/util/Timer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 80
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 81
    iput-object v1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundTimer:Ljava/util/Timer;

    .line 83
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mTarget:Lcom/bumptech/glide/request/target/Target;

    if-eqz v0, :cond_1

    .line 84
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v0

    iget-object v2, p0, Lcom/synology/dsvideo/BackgroundHelper;->mTarget:Lcom/bumptech/glide/request/target/Target;

    invoke-virtual {v0, v2}, Lcom/bumptech/glide/RequestManager;->clear(Lcom/bumptech/glide/request/target/Target;)V

    .line 85
    iput-object v1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mTarget:Lcom/bumptech/glide/request/target/Target;

    :cond_1
    return-void
.end method

.method public loadBackgroundDrawable(Ljava/lang/String;Z)V
    .locals 0

    .line 59
    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundURI:Ljava/lang/String;

    .line 60
    invoke-virtual {p0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    if-eqz p2, :cond_0

    .line 62
    invoke-virtual {p0}, Lcom/synology/dsvideo/BackgroundHelper;->updateBackground()V

    goto :goto_0

    .line 64
    :cond_0
    invoke-direct {p0}, Lcom/synology/dsvideo/BackgroundHelper;->startBackgroundTimer()V

    :goto_0
    return-void
.end method

.method public release()V
    .locals 1

    .line 55
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

    invoke-virtual {v0}, Landroid/support/v17/leanback/app/BackgroundManager;->release()V

    return-void
.end method

.method public setBackgroundToDefault()V
    .locals 2

    .line 69
    invoke-virtual {p0}, Lcom/synology/dsvideo/BackgroundHelper;->clearBackgroundTask()V

    .line 70
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundManager:Landroid/support/v17/leanback/app/BackgroundManager;

    iget-object v1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mDefaultBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/app/BackgroundManager;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method protected updateBackground()V
    .locals 5

    .line 90
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mFragment:Landroid/support/v4/app/Fragment;

    invoke-virtual {v0}, Landroid/support/v4/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundURI:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    .line 93
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mMetrics:Landroid/util/DisplayMetrics;

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 94
    iget-object v1, p0, Lcom/synology/dsvideo/BackgroundHelper;->mMetrics:Landroid/util/DisplayMetrics;

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 100
    invoke-static {}, Lcom/synology/dsvideo/App;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/bumptech/glide/Glide;->with(Landroid/content/Context;)Lcom/bumptech/glide/RequestManager;

    move-result-object v2

    .line 101
    invoke-virtual {v2}, Lcom/bumptech/glide/RequestManager;->asBitmap()Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/BackgroundHelper;->mBackgroundURI:Ljava/lang/String;

    .line 102
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->load(Ljava/lang/String;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    new-instance v3, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v3}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    .line 103
    invoke-virtual {v3}, Lcom/bumptech/glide/request/RequestOptions;->centerCrop()Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    new-instance v3, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v3}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    sget-object v4, Lcom/bumptech/glide/load/engine/DiskCacheStrategy;->ALL:Lcom/bumptech/glide/load/engine/DiskCacheStrategy;

    .line 104
    invoke-virtual {v3, v4}, Lcom/bumptech/glide/request/RequestOptions;->diskCacheStrategy(Lcom/bumptech/glide/load/engine/DiskCacheStrategy;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    new-instance v3, Lcom/bumptech/glide/request/RequestOptions;

    invoke-direct {v3}, Lcom/bumptech/glide/request/RequestOptions;-><init>()V

    iget-object v4, p0, Lcom/synology/dsvideo/BackgroundHelper;->mDefaultBackground:Landroid/graphics/drawable/Drawable;

    .line 105
    invoke-virtual {v3, v4}, Lcom/bumptech/glide/request/RequestOptions;->error(Landroid/graphics/drawable/Drawable;)Lcom/bumptech/glide/request/RequestOptions;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->apply(Lcom/bumptech/glide/request/RequestOptions;)Lcom/bumptech/glide/RequestBuilder;

    move-result-object v2

    new-instance v3, Lcom/synology/dsvideo/BackgroundHelper$1;

    invoke-direct {v3, p0, v0, v1}, Lcom/synology/dsvideo/BackgroundHelper$1;-><init>(Lcom/synology/dsvideo/BackgroundHelper;II)V

    .line 106
    invoke-virtual {v2, v3}, Lcom/bumptech/glide/RequestBuilder;->into(Lcom/bumptech/glide/request/target/Target;)Lcom/bumptech/glide/request/target/Target;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper;->mTarget:Lcom/bumptech/glide/request/target/Target;

    :cond_1
    :goto_0
    return-void
.end method
