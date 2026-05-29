.class Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$3;
.super Ljava/lang/Object;
.source "CustomPlaybackControlGlue.java"

# interfaces
.implements Lcom/synology/dsvideo/leanback/app/CustomPlaybackOverlayFragment$InputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$3;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public handleInputEvent(Landroid/view/InputEvent;)Z
    .locals 3

    .line 278
    instance-of v0, p1, Landroid/view/KeyEvent;

    if-eqz v0, :cond_0

    .line 279
    check-cast p1, Landroid/view/KeyEvent;

    .line 280
    iget-object v0, p0, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$3;->this$0:Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;

    const/4 v1, 0x0

    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    invoke-virtual {v0, v1, v2, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
