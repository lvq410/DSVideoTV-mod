.class public Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;
.super Landroid/support/v17/leanback/app/GuidedStepSupportFragment;
.source "PlayFileSettingActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FileInfoFragment"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;
    }
.end annotation


# instance fields
.field private mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

.field private mFiles:[Lcom/synology/dsvideo/model/VideoItem$File;

.field private mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;

.field private mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 147
    invoke-direct {p0}, Landroid/support/v17/leanback/app/GuidedStepSupportFragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 163
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "video_files"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableArrayExtra(Ljava/lang/String;)[Landroid/os/Parcelable;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 165
    array-length v1, v0

    const-class v2, [Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-static {v0, v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;ILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/synology/dsvideo/model/VideoItem$File;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFiles:[Lcom/synology/dsvideo/model/VideoItem$File;

    .line 167
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "video_file"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Lcom/synology/dsvideo/model/VideoItem$File;

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    .line 168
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

    const/4 p2, 0x0

    .line 191
    :goto_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFiles:[Lcom/synology/dsvideo/model/VideoItem$File;

    array-length v1, v0

    if-ge p2, v1, :cond_1

    .line 192
    aget-object v0, v0, p2

    .line 193
    new-instance v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;-><init>(Landroid/content/Context;)V

    int-to-long v2, p2

    .line 194
    invoke-virtual {v1, v2, v3}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->id(J)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 195
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->title(Ljava/lang/CharSequence;)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    const/4 v2, 0x1

    .line 196
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->multilineDescription(Z)Landroid/support/v17/leanback/widget/GuidedAction$BuilderBase;

    move-result-object v1

    check-cast v1, Landroid/support/v17/leanback/widget/GuidedAction$Builder;

    .line 197
    invoke-virtual {v1}, Landroid/support/v17/leanback/widget/GuidedAction$Builder;->build()Landroid/support/v17/leanback/widget/GuidedAction;

    move-result-object v1

    .line 198
    invoke-virtual {v0}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mSelectedFile:Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 199
    invoke-virtual {v1, v2}, Landroid/support/v17/leanback/widget/GuidedAction;->setChecked(Z)V

    .line 201
    :cond_0
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public onCreateGuidance(Landroid/os/Bundle;)Landroid/support/v17/leanback/widget/GuidanceStylist$Guidance;
    .locals 9

    .line 174
    new-instance p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;

    const-string v1, "fileName"

    const-string v2, "container"

    const-string v3, "duration"

    const-string v4, "resolution"

    const-string v5, "size"

    const-string v6, "bitrate"

    const-string v7, "videoCodec"

    const-string v8, "audioCodec"

    move-object v0, p1

    invoke-direct/range {v0 .. v8}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist$FileInfoGuidance;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public onCreateGuidanceStylist()Landroid/support/v17/leanback/widget/GuidanceStylist;
    .locals 1

    .line 185
    new-instance v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    invoke-direct {v0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;-><init>()V

    iput-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    return-object v0
.end method

.method public onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 3

    .line 218
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFiles:[Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    aget-object p1, v0, p1

    .line 219
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;

    if-eqz v0, :cond_0

    .line 220
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;->onFileSelected(Lcom/synology/dsvideo/model/VideoItem$File;)V

    .line 222
    :cond_0
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->getFragmentManager()Landroid/support/v4/app/FragmentManager;

    move-result-object p1

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method

.method public onGuidedActionFocused(Landroid/support/v17/leanback/widget/GuidedAction;)V
    .locals 4

    .line 206
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFiles:[Lcom/synology/dsvideo/model/VideoItem$File;

    invoke-virtual {p1}, Landroid/support/v17/leanback/widget/GuidedAction;->getId()J

    move-result-wide v1

    long-to-int p1, v1

    aget-object p1, v0, p1

    .line 207
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mFileNameView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mContainerView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getContainerType()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mDurationView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getDuration()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 210
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mResolutionView:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionX()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionY()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 211
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mSizeView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getFileSize()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->valueOf(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const/4 v3, 0x0

    invoke-static {v1, v2, v3}, Lcom/synology/dsvideo/Utils;->humanReadableByteCount(JZ)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 212
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mBitrateView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getHumanReadableFrameBitrate()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 213
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mVideoCodecView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getVideoCodec()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 214
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mFileInfoStylist:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;

    iget-object v0, v0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoStylist;->mAudioCodecView:Landroid/widget/TextView;

    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getAudioCodec()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onProvideTheme()I
    .locals 1

    const v0, 0x7f110159

    return v0
.end method

.method public setFileSelectListener(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment;->mListener:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;

    return-void
.end method
