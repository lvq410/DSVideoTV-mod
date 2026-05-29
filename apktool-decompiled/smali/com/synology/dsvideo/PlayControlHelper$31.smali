.class Lcom/synology/dsvideo/PlayControlHelper$31;
.super Lcom/synology/sylib/net/NetworkTask;
.source "PlayControlHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->downloadSubtitle(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V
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
        "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$subObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;)V
    .locals 0

    .line 739
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->val$subObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-direct {p0}, Lcom/synology/sylib/net/NetworkTask;-><init>()V

    return-void
.end method


# virtual methods
.method protected doNetworkAction()Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 741
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$200(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/net/WebApiConnectionManager;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {v1}, Lcom/synology/dsvideo/PlayControlHelper;->access$600(Lcom/synology/dsvideo/PlayControlHelper;)Lcom/synology/dsvideo/model/VideoItem$File;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/dsvideo/model/VideoItem$File;->getId()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->val$subObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->getPluginId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/synology/dsvideo/PlayControlHelper$31;->val$subObject:Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;

    invoke-virtual {v3}, Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;->getDownloadId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/synology/dsvideo/net/WebApiConnectionManager;->downloadSubtitle(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    move-result-object v0

    return-object v0
.end method

.method protected bridge synthetic doNetworkAction()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 739
    invoke-virtual {p0}, Lcom/synology/dsvideo/PlayControlHelper$31;->doNetworkAction()Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    move-result-object v0

    return-object v0
.end method
