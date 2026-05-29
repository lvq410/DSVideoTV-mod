.class Lcom/synology/dsvideo/PlayControlHelper$32;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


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
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$listener:Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 744
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$32;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$32;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V
    .locals 1

    .line 746
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$32;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;

    if-eqz v0, :cond_0

    .line 747
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;->onSubtitleDownload(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V

    :cond_0
    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 744
    check-cast p1, Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/PlayControlHelper$32;->onComplete(Lcom/synology/dsvideo/model/vo/SubtitleV2Vo;)V

    return-void
.end method
