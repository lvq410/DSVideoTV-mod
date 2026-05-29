.class public Lcom/synology/dsvideo/ErrorFragment;
.super Landroid/support/v17/leanback/app/ErrorFragment;
.source "ErrorFragment.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ErrorFragment"

.field private static final TRANSLUCENT:Z = true


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroid/support/v17/leanback/app/ErrorFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    const-string v0, "ErrorFragment"

    const-string v1, "onCreate"

    .line 29
    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 30
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/ErrorFragment;->onCreate(Landroid/os/Bundle;)V

    .line 31
    invoke-virtual {p0}, Lcom/synology/dsvideo/ErrorFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f100023

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ErrorFragment;->setTitle(Ljava/lang/CharSequence;)V

    return-void
.end method

.method setErrorContent()V
    .locals 2

    .line 35
    invoke-virtual {p0}, Lcom/synology/dsvideo/ErrorFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0800c0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ErrorFragment;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x1

    .line 37
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ErrorFragment;->setDefaultBackground(Z)V

    .line 40
    new-instance v0, Lcom/synology/dsvideo/ErrorFragment$1;

    invoke-direct {v0, p0}, Lcom/synology/dsvideo/ErrorFragment$1;-><init>(Lcom/synology/dsvideo/ErrorFragment;)V

    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ErrorFragment;->setButtonClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
