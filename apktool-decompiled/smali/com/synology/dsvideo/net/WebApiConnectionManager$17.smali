.class Lcom/synology/dsvideo/net/WebApiConnectionManager$17;
.super Lcom/synology/dsvideo/model/JsonParser;
.source "WebApiConnectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/net/WebApiConnectionManager;->getAudioTracks(Ljava/lang/String;)Lcom/synology/dsvideo/model/vo/AudioTrackVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/JsonParser<",
        "Lcom/synology/dsvideo/model/vo/BaseVo<",
        "Lcom/synology/dsvideo/model/vo/AudioTrackVo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V
    .locals 0

    .line 880
    iput-object p1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager$17;->this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {p0}, Lcom/synology/dsvideo/model/JsonParser;-><init>()V

    return-void
.end method
