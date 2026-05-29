.class public Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "PlaybackOverlayActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 38
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0020

    .line 39
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->setContentView(I)V

    .line 40
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 41
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/high16 v0, -0x1000000

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/16 v0, 0x67

    const/4 v1, 0x1

    if-ne p1, v0, :cond_0

    .line 65
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->skipToNext()V

    return v1

    :cond_0
    const/16 v0, 0x66

    if-ne p1, v0, :cond_1

    .line 68
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object p1

    invoke-virtual {p1}, Landroid/media/session/MediaController$TransportControls;->skipToPrevious()V

    return v1

    .line 72
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/support/v4/app/FragmentActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method public onSearchRequested()Z
    .locals 2

    .line 58
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/synology/dsvideo/ui/SearchActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0
.end method

.method protected onStop()V
    .locals 0

    .line 46
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onStop()V

    return-void
.end method

.method public onVisibleBehindCanceled()V
    .locals 1

    .line 52
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlaybackOverlayActivity;->getMediaController()Landroid/media/session/MediaController;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController;->getTransportControls()Landroid/media/session/MediaController$TransportControls;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/session/MediaController$TransportControls;->pause()V

    .line 53
    invoke-super {p0}, Landroid/support/v4/app/FragmentActivity;->onVisibleBehindCanceled()V

    return-void
.end method
