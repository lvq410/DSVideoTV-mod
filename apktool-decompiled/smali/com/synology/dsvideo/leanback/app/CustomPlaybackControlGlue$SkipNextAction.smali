.class public Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;
.super Landroid/support/v17/leanback/widget/Action;
.source "CustomPlaybackControlGlue.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SkipNextAction"
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2

    const-wide/32 v0, 0x7f0a00d2

    .line 891
    invoke-direct {p0, v0, v1}, Landroid/support/v17/leanback/widget/Action;-><init>(J)V

    const/16 v0, 0xa

    .line 892
    invoke-static {p1, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue;->access$300(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->setIcon(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f1000d5

    .line 894
    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->setLabel1(Ljava/lang/CharSequence;)V

    const/16 p1, 0x57

    .line 895
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->addKeyCode(I)V

    return-void
.end method


# virtual methods
.method public setEnable(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 900
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0xff

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_0

    .line 902
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/leanback/app/CustomPlaybackControlGlue$SkipNextAction;->getIcon()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    const/16 v0, 0x28

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    :goto_0
    return-void
.end method
