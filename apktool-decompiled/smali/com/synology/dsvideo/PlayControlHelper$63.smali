.class Lcom/synology/dsvideo/PlayControlHelper$63;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->savePlaybackSetting()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/sylib/net/NetworkTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 1485
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1485
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$63;->doNetworkAction()Ljava/lang/Void;

    move-result-object v0

    return-object v0
.end method

.method protected doNetworkAction()Ljava/lang/Void;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1487
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$4200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    move-result-object v0

    invoke-virtual {v0}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v0

    .line 1488
    :goto_0
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$4700(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v2

    if-nez v2, :cond_1

    move-object v2, v1

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v2}, Lcom/synology/dsvideo/PlayControlHelper;->access$4700(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/SubtitleItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/SubtitleItem;->getId()Ljava/lang/String;

    move-result-object v2

    .line 1489
    :goto_1
    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v3}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v3

    iget-object v4, p0, Lcom/synology/dsvideo/PlayControlHelper$63;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v4}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v4

    invoke-virtual {v4}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4, v0, v2}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->savePlaybackSetting(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method
