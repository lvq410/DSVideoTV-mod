.class public Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "PlayFileSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileSettingFragment"
.end annotation


# static fields
.field private static final OPTION_PLAY:I = 0x2

.field private static final OPTION_SELECT_AUDIO_TRACK:I = 0x1

.field private static final OPTION_SELECT_FILE:I


# instance fields
.field private mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 46
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;Ljava/util/List;)V
    .locals 0

    .line 46
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->createActions(Ljava/util/List;)V

    return-void
.end method

.method static synthetic access$100(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)Lcom/synology/dsvideo/PlayControlHelper;
    .locals 0

    .line 46
    iget-object p0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    return-object p0
.end method

.method private createActions(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/support/v17/leanback/widget/GuidedAction;",
            ">;)V"
        }
    .end annotation

    .line 115
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x0

    .line 116
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f100087

    .line 117
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 118
    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v1, 0x1

    .line 119
    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 120
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 115
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0}, Lcom/synology/dsvideo/PlayControlHelper;->needSelectAudioTrack()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 122
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x1

    .line 123
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f100024

    .line 124
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 125
    invoke-virtual {v1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedAudioTrack()Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getDisplayName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->description(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 126
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 122
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    :cond_0
    new-instance v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    const-wide/16 v1, 0x2

    .line 129
    invoke-virtual {v0, v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const v1, 0x7f10010c

    .line 130
    invoke-virtual {p0, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v0

    check-cast v0, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 131
    invoke-virtual {v0}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v0

    .line 128
    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 132
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->setActions(Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 142
    invoke-super {p0, p1, p2, p3}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onActivityResult(IILandroid/content/Intent;)V

    .line 143
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/synology/dsvideo/PlayControlHelper;->onActivityResult(IILandroid/content/Intent;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 55
    invoke-static {}, Lcom/synology/dsvideo/PlayControlHelper;->getInstance()Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    .line 56
    invoke-virtual {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    .line 57
    invoke-super {p0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateActions(Ljava/util/List;Landroid/os/Bundle;)V
    .locals 0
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

    .line 72
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->createActions(Ljava/util/List;)V

    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 3

    const p1, 0x7f10012e

    .line 63
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getString(I)Ljava/lang/String;

    move-result-object p1

    .line 66
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    const v1, 0x7f080092

    invoke-virtual {v0, v1}, Landroid/support/v4/app/FragmentActivity;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 67
    new-instance v1, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;

    const-string v2, ""

    invoke-direct {v1, p1, v2, v2, v0}, Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 77
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object v0

    .line 78
    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    if-eqz p1, :cond_2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_1

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 109
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->openPlayerPage()V

    goto :goto_0

    .line 98
    :cond_1
    new-instance p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;-><init>()V

    .line 99
    new-instance v1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;-><init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)V

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment;->setListener(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;)V

    .line 105
    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    goto :goto_0

    .line 80
    :cond_2
    new-instance p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;

    invoke-direct {p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;-><init>()V

    .line 81
    new-instance v1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;-><init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)V

    invoke-virtual {p1, v1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->setFileSelectListener(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;)V

    .line 94
    invoke-static {v0, p1}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->add(Landroid/support/v4/app/FragmentManager;Landroid/support/v17/leanback/app/GuidedStepSupportFragment;)I

    :goto_0
    return-void
.end method

.method public onResume()V
    .locals 1

    .line 137
    invoke-super {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;->onResume()V

    .line 138
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->mPlayControlHelper:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {v0, p0}, Lcom/synology/dsvideo/PlayControlHelper;->setBindFragment(Landroid/support/v4/app/Fragment;)V

    return-void
.end method
