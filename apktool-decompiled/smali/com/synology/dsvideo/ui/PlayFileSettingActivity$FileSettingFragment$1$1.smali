.class Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;
.super Ljava/lang/Object;
.source "PlayFileSettingActivity.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;->onFileSelected(Lcom/synology/dsvideo/model/VideoItem$File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;)V
    .locals 0

    .line 83
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetAudioTrack([Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V
    .locals 1

    .line 86
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->isAdded()Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 89
    :cond_0
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;->this$1:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;

    iget-object p1, p1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->access$000(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;Ljava/util/List;)V

    return-void
.end method
