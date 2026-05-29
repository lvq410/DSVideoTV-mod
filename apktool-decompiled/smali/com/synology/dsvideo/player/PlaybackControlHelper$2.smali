.class Lcom/synology/dsvideo/player/PlaybackControlHelper$2;
.super Ljava/lang/Object;
.source "PlaybackControlHelper.java"

# interfaces
.implements Landroid/support/v17/leanback/widget/OnActionClickedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/player/PlaybackControlHelper;->createControlsRowAndPresenter()Landroid/support/v17/leanback/widget/PlaybackControlsRowPresenter;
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

    .line 91
    iput-object p1, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$2;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionClicked(Landroid/support/v17/leanback/widget/Action;)V
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/synology/dsvideo/player/PlaybackControlHelper$2;->this$0:Lcom/synology/dsvideo/player/PlaybackControlHelper;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/player/PlaybackControlHelper;->dispatchAction(Landroid/support/v17/leanback/widget/Action;)V

    return-void
.end method
