.class Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;
.super Ljava/lang/Object;
.source "PlayFileSettingActivity.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileInfoFragment$FileSelectListener;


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

    .line 81
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onFileSelected(Lcom/synology/dsvideo/model/VideoItem$File;)V
    .locals 2

    .line 83
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;->this$0:Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;->access$100(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v0

    new-instance v1, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;

    invoke-direct {v1, p0}, Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1$1;-><init>(Lcom/synology/dsvideo/ui/PlayFileSettingActivity$FileSettingFragment$1;)V

    invoke-virtual {v0, p1, v1}, Lcom/synology/dsvideo/PlayControlHelper;->selectFile(Lcom/synology/dsvideo/model/VideoItem$File;Lcom/synology/dsvideo/PlayControlHelper$GetAudioTrackListener;)V

    return-void
.end method
