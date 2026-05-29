.class Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;
.super Ljava/lang/Object;
.source "PlayFileSettingActivity.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/PlayFileSettingActivity$AudioTrackFragment$AudioTrackSelectListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)V
    .locals 0

    .line 99
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioTrackSelected(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V
    .locals 1

    .line 101
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->access$100(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrackAndSavePlayback(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 102
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$2;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->access$000(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;Ljava/util/List;)V

    return-void
.end method
