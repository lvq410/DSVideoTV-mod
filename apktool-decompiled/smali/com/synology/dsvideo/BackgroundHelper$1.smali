.class Lcom/synology/dsvideo/BackgroundHelper$1;
.super Lcom/bumptech/glide/request/target/SimpleTarget;
.source "BackgroundHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/BackgroundHelper;->updateBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/bumptech/glide/request/target/SimpleTarget<",
        "Landroid/graphics/Bitmap;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/BackgroundHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/BackgroundHelper;II)V
    .locals 0

    .line 106
    iput-object p1, p0, Lcom/synology/dsvideo/BackgroundHelper$1;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-direct {p0, p2, p3}, Lcom/bumptech/glide/request/target/SimpleTarget;-><init>(II)V

    return-void
.end method


# virtual methods
.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 116
    iget-object v0, p0, Lcom/synology/dsvideo/BackgroundHelper$1;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/BackgroundHelper;->access$200(Lcom/synology/dsvideo/BackgroundHelper;)Landroid/support/v17/leanback/app/BackgroundManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/app/BackgroundManager;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/Bitmap;",
            "Lcom/bumptech/glide/request/transition/Transition<",
            "-",
            "Landroid/graphics/Bitmap;",
            ">;)V"
        }
    .end annotation

    .line 109
    iget-object p2, p0, Lcom/synology/dsvideo/BackgroundHelper$1;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-static {p2, p1}, Lcom/synology/dsvideo/BackgroundHelper;->access$100(Lcom/synology/dsvideo/BackgroundHelper;Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 111
    iget-object p2, p0, Lcom/synology/dsvideo/BackgroundHelper$1;->this$0:Lcom/synology/dsvideo/BackgroundHelper;

    invoke-static {p2}, Lcom/synology/dsvideo/BackgroundHelper;->access$200(Lcom/synology/dsvideo/BackgroundHelper;)Landroid/support/v17/leanback/app/BackgroundManager;

    move-result-object p2

    invoke-virtual {p2, p1}, Landroid/support/v17/leanback/app/BackgroundManager;->setBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0

    .line 106
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/BackgroundHelper$1;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
