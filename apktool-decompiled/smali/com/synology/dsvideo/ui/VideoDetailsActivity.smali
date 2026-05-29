.class public Lcom/synology/dsvideo/ui/VideoDetailsActivity;
.super Landroid/support/v4/app/FragmentActivity;
.source "VideoDetailsActivity.java"


# static fields
.field public static final COLLECTION_ID:Ljava/lang/String; = "collection_id"

.field public static final SHARED_ELEMENT_NAME:Ljava/lang/String; = "hero"

.field public static final TVSHOW_ID:Ljava/lang/String; = "tvshow_id"

.field public static final VIDEO:Ljava/lang/String; = "Video"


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

    .line 36
    invoke-super {p0, p1}, Landroid/support/v4/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0025

    .line 37
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/VideoDetailsActivity;->setContentView(I)V

    return-void
.end method
