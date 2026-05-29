.class Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;
.super Ljava/lang/Object;
.source "ApiDSM.java"

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->call()Landroid/util/Pair;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Landroid/util/Pair<",
        "Ljava/lang/String;",
        "Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

.field final synthetic val$relayServer:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;Ljava/lang/String;)V
    .locals 0

    .line 108
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->val$relayServer:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public call()Landroid/util/Pair;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 111
    new-instance v0, Lcom/google/gson/JsonObject;

    invoke-direct {v0}, Lcom/google/gson/JsonObject;-><init>()V

    const/4 v1, 0x1

    .line 112
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/Number;)V

    const-string v1, "command"

    const-string v2, "get_server_info"

    .line 113
    invoke-virtual {v0, v1, v2}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->access$000(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "serverID"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->access$100(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v0, v2, v1}, Lcom/google/gson/JsonObject;->addProperty(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "text/plain"

    .line 117
    invoke-static {v1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v1

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-static {v2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->access$200(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Lcom/google/gson/Gson;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/google/gson/Gson;->toJson(Lcom/google/gson/JsonElement;)Ljava/lang/String;

    move-result-object v0

    .line 116
    invoke-static {v1, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object v0

    .line 118
    new-instance v1, Lokhttp3/Request$Builder;

    invoke-direct {v1}, Lokhttp3/Request$Builder;-><init>()V

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "https://"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->val$relayServer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/Serv.php"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 119
    invoke-virtual {v1, v2}, Lokhttp3/Request$Builder;->url(Ljava/lang/String;)Lokhttp3/Request$Builder;

    move-result-object v1

    .line 120
    invoke-virtual {v1, v0}, Lokhttp3/Request$Builder;->post(Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 121
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    .line 122
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->access$300(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Lokhttp3/OkHttpClient;

    move-result-object v1

    invoke-virtual {v1, v0}, Lokhttp3/OkHttpClient;->newCall(Lokhttp3/Request;)Lokhttp3/Call;

    move-result-object v0

    invoke-interface {v0}, Lokhttp3/Call;->execute()Lokhttp3/Response;

    move-result-object v0

    .line 123
    invoke-virtual {v0}, Lokhttp3/Response;->body()Lokhttp3/ResponseBody;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->byteStream()Ljava/io/InputStream;

    move-result-object v0

    .line 125
    :try_start_0
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->this$0:Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->access$000(Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->parseServerInfo(Ljava/lang/String;Ljava/io/InputStream;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 126
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getServerInfo()Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 127
    new-instance v1, Landroid/util/Pair;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->val$relayServer:Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Lcom/synology/sylib/syhttp3/relay/RelayException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 131
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayException;->printStackTrace()V

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public bridge synthetic call()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 108
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM$1;->call()Landroid/util/Pair;

    move-result-object v0

    return-object v0
.end method
