.class Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;
.super Ljava/lang/Object;
.source "PlaybackOverlayFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/PlayControlHelper$OpenStreamListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "OpenStreamListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V
    .locals 0

    .line 942
    iput-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$1;)V
    .locals 0

    .line 942
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;-><init>(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)V

    return-void
.end method

.method private getXY(Lcom/synology/dsvideo/model/VideoItem$File;)Landroid/util/Pair;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/synology/dsvideo/model/VideoItem$File;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 975
    :try_start_0
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getDisplayX()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_1

    .line 976
    :try_start_1
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getDisplayY()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    nop

    goto :goto_0

    :catch_1
    nop

    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_0

    if-nez v0, :cond_1

    .line 982
    :cond_0
    :try_start_2
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionX()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    .line 983
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/VideoItem$File;->getResolutionY()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_2
    .catch Ljava/lang/NumberFormatException; {:try_start_2 .. :try_end_2} :catch_2

    .line 988
    :catch_2
    :cond_1
    new-instance p1, Landroid/util/Pair;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p1, v1, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method


# virtual methods
.method public onGiveUpInputPinCode()V
    .locals 1

    .line 968
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void
.end method

.method public onStreamOpenFailed()V
    .locals 1

    .line 963
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/support/v4/app/FragmentActivity;->finish()V

    return-void
.end method

.method public onStreamOpened(Lcom/synology/dsvideo/model/vo/StreamInfoVo;)V
    .locals 3

    .line 946
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2302(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z

    .line 947
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getFormat()Ljava/lang/String;

    move-result-object v0

    .line 948
    invoke-static {}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getInstance()Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v1

    .line 949
    invoke-virtual {p1}, Lcom/synology/dsvideo/model/vo/StreamInfoVo;->getStreamId()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1, v0}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->getStreamUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 950
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v2}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2600(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Lcom/synology/dsvideo/PlayControlHelper;->needOpenThirdPartyPlayer(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 951
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2302(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Z)Z

    .line 952
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-virtual {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->getThirdPartySubtitles(Landroid/support/v4/app/Fragment;)V

    goto :goto_0

    .line 954
    :cond_0
    iget-object v1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/model/Video;

    move-result-object v1

    iput-object p1, v1, Lcom/synology/dsvideo/model/Video;->videoUrl:Ljava/lang/String;

    .line 955
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/model/Video;

    move-result-object p1

    iput-object v0, p1, Lcom/synology/dsvideo/model/Video;->studio:Ljava/lang/String;

    .line 956
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$1300(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/PlayControlHelper;

    move-result-object p1

    invoke-virtual {p1}, Lcom/synology/dsvideo/PlayControlHelper;->getSelectedFile()Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->getXY(Lcom/synology/dsvideo/model/VideoItem$File;)Landroid/util/Pair;

    move-result-object p1

    .line 957
    iget-object v0, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    iget-object v1, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$3000(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;II)V

    .line 958
    iget-object p1, p0, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment$OpenStreamListener;->this$0:Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$2400(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;)Lcom/synology/dsvideo/model/Video;

    move-result-object v0

    invoke-static {}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$3100()Landroid/os/Bundle;

    move-result-object v1

    invoke-static {p1, v0, v1}, Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;->access$3200(Lcom/synology/dsvideo/ui/PlaybackOverlayFragment;Lcom/synology/dsvideo/model/Video;Landroid/os/Bundle;)V

    :goto_0
    return-void
.end method
