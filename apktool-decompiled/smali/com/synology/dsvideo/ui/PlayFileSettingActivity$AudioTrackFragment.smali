.class public Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "PlayFileSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AudioTrackFragment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;
    }
.end annotation


# instance fields
.field private mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;

.field private mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

.field private mTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 226
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 242
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 243
    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->getAudioTracks()[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    .line 244
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    .line 257
    iget-object p2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    .line 258
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    array-length v1, v0

    if-ge p2, v1, :cond_0

    .line 259
    aget-object v0, v0, p2

    .line 260
    new-instance v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v2, p2

    .line 261
    invoke-virtual {v1, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 262
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v2, 0x1

    .line 263
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 264
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v2}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrack()Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v1, v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->checked(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 265
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 260
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f100024

    .line 250
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 251
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080090

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 252
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 272
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;

    if-eqz v0, :cond_0

    .line 273
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mTracks:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v2

    long-to-int p1, v2

    aget-object p1, v1, p1

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;->onAudioTrackSelected(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 275
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method public setListener(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;)V
    .locals 0

    .line 237
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;

    return-void
.end method
