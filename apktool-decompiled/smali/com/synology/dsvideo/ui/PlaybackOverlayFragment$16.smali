.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;
.super Lcom/bumptech/glide/request/target/SimpleTarget;
.source "PlaybackOverlayFragment.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->updateMetadata(Lcom/synology/dsvideo/model/Video;)V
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
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

.field final synthetic val$metadataBuilder:Landroid/media/MediaMetadata$Builder;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;IILandroid/media/MediaMetadata$Builder;)V
    .locals 0

    .line 805
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    iput-object p4, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->val$metadataBuilder:Landroid/media/MediaMetadata$Builder;

    invoke-direct {p0, p2, p3}, Lcom/bumptech/glide/request/target/SimpleTarget;-><init>(II)V

    return-void
.end method


# virtual methods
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

    .line 808
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->val$metadataBuilder:Landroid/media/MediaMetadata$Builder;

    const-string v0, "android.media.metadata.ART"

    invoke-virtual {p2, v0, p1}, Landroid/media/MediaMetadata$Builder;->putBitmap(Ljava/lang/String;Landroid/graphics/Bitmap;)Landroid/media/MediaMetadata$Builder;

    .line 809
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Landroid/media/session/MediaSession;

    move-result-object p1

    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->val$metadataBuilder:Landroid/media/MediaMetadata$Builder;

    invoke-virtual {p2}, Landroid/media/MediaMetadata$Builder;->build()Landroid/media/MediaMetadata;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/media/session/MediaSession;->setMetadata(Landroid/media/MediaMetadata;)V

    return-void
.end method

.method public bridge synthetic onResourceReady(Ljava/lang/Object;Lcom/bumptech/glide/request/transition/Transition;)V
    .locals 0

    .line 805
    check-cast p1, Landroid/graphics/Bitmap;

    invoke-virtual {p0, p1, p2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$16;->onResourceReady(Landroid/graphics/Bitmap;Lcom/bumptech/glide/request/transition/Transition;)V

    return-void
.end method
