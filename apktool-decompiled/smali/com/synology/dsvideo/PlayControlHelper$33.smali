.class Lcom/synology/dsvideo/PlayControlHelper$33;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->downloadSubtitle(Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo$SubtitleSearchObject;Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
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

    .line 751
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$33;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$33;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 753
    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$33;->val$listener:Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;

    if-eqz v0, :cond_0

    .line 754
    invoke-interface {v0, p1}, Lcom/synology/dsvideo/PlayControlHelper$DownloadSubtitleListener;->onDownloadFail(Ljava/lang/Exception;)V

    :cond_0
    return-void
.end method
