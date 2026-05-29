.class Lcom/synology/dsvideo/net/WebApiConnectionManager$27;
.super Lcom/synology/dsvideo/model/JsonParser;
.source "WebApiConnectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/net/WebApiConnectionManager;->searchSubtitle(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/JsonParser<",
        "Lcom/synology/dsvideo/model/vo/BaseVo<",
        "Lcom/synology/dsvideo/model/vo/SubtitleSearchResultVo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V
    .locals 0

    .line 1138
    iput-object p1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager$27;->this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {p0}, Lcom/synology/dsvideo/model/JsonParser;-><init>()V

    return-void
.end method
