.class public Lcom/synology/dsvideo/ui/TVShowDetailsActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "TVShowDetailsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Landroid/support/v4/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 31
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0024

    .line 32
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/TVShowDetailsActivity;->setContentView(I)V

    return-void
.end method
