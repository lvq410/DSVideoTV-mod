.class Lcom/synology/dsvideo/player/PlaybackControlHelper$3;
.super Ljava/lang/Object;
.source "PlaybackControlHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/player/PlaybackControlHelper;->updateProgress()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V
    .locals 0

    .line 173
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->getTotalTime()I

    move-result v0

    .line 177
    iget-object v1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getCurrentPosition()I

    move-result v1

    .line 178
    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v2}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setCurrentTime(I)V

    .line 180
    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->access$100(Lcom/synology/dsvideo/player/PlaybackControlHelper;)Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getBufferedPosition()J

    move-result-wide v2

    long-to-int v3, v2

    .line 181
    iget-object v2, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v2}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->getControlsRow()Landroid/support/v17/leanback/widget/PlaybackControlsRow;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/support/v17/leanback/widget/PlaybackControlsRow;->setBufferedProgress(I)V

    if-lez v0, :cond_0

    if-gt v0, v1, :cond_0

    .line 184
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->access$200(Lcom/synology/dsvideo/player/PlaybackControlHelper;)V

    goto :goto_0

    .line 186
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$3;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->updateProgress()V

    :goto_0
    return-void
.end method
