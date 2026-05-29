.class public Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist_ViewBinding;
.super Ljava/lang/Object;
.source "PlayFileSettingActivity$FileInfoStylist_ViewBinding.java"

# interfaces
.implements Lbutterknife/Unbinder;


# instance fields
.field private target:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;


# direct methods
.method public constructor <init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;Landroid/view/View;)V
    .locals 3

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist_ViewBinding;->target:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    const-string v0, "field \'mFileNameView\'"

    .line 22
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a008b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    const-string v0, "field \'mContainerView\'"

    .line 23
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0055

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    const-string v0, "field \'mDurationView\'"

    .line 24
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a007e

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    const-string v0, "field \'mResolutionView\'"

    .line 25
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0136

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    const-string v0, "field \'mSizeView\'"

    .line 26
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a015e

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    const-string v0, "field \'mBitrateView\'"

    .line 27
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a0035

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    const-string v0, "field \'mVideoCodecView\'"

    .line 28
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a018e

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    const-string v0, "field \'mAudioCodecView\'"

    .line 29
    const-class v1, Landroid/widget/TextView;

    const v2, 0x7f0a002b

    invoke-static {p2, v2, v0, v1}, Lbutterknife/internal/Utils;->findRequiredViewAsType(Landroid/view/View;ILjava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public unbind()V
    .locals 2

    .line 35
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist_ViewBinding;->target:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 37
    iput-object v1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist_ViewBinding;->target:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    .line 39
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    .line 40
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    .line 41
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    .line 42
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    .line 43
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    .line 44
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    .line 45
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    .line 46
    iput-object v1, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    return-void

    .line 36
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Bindings already cleared."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
