.class Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;
.super Lcom/bumptech/glide/request/target/SimpleTarget;
.source "VideoDetailsFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/VideoDetailsFragment;->loadPoster()V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)V
    .locals 0

    .line 326
    iput-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-direct {p0}, Lcom/bumptech/glide/request/target/SimpleTarget;-><init>()V

    return-void
.end method


# virtual methods
.method public onLoadFailed(Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 335
    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$600(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 336
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startEntranceTransition()V

    return-void
.end method

.method public onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 1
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

    .line 329
    iget-object p2, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->access$600(Lcom/synology/dsvideo/ui/VideoDetailsFragment;)Landroid/support/v17/leanback/widget/DetailsOverviewRow;

    move-result-object p2

    iget-object v0, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p2, v0, p1}, Landroid/support/v17/leanback/widget/DetailsOverviewRow;->setImageBitmap(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 330
    iget-object p1, p0, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->this$0:Lcom/synology/dsvideo/ui/VideoDetailsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/VideoDetailsFragment;->startEntranceTransition()V

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0

    .line 326
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/VideoDetailsFragment$4;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
