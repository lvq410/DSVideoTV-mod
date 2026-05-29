.class public Lcom/synology/sylib/syhttp3/SyRequest;
.super Ljava/lang/Object;
.source "SyRequest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    }
.end annotation


# instance fields
.field private final body:Lokhttp3/RequestBody;

.field private final headers:Lokhttp3/Headers;

.field private final method:Ljava/lang/String;

.field private final tag:Ljava/lang/Object;

.field private final url:Ljava/net/URL;


# direct methods
.method private constructor <init>(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)V
    .locals 1

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$000(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    .line 34
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$100(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->method:Ljava/lang/String;

    .line 35
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$200(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Lokhttp3/Headers$Builder;

    move-result-object v0

    invoke-virtual {v0}, Lokhttp3/Headers$Builder;->build()Lokhttp3/Headers;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    .line 36
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$300(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Lokhttp3/RequestBody;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->body:Lokhttp3/RequestBody;

    .line 37
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$400(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->access$400(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_0

    :cond_0
    move-object p1, p0

    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->tag:Ljava/lang/Object;

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/syhttp3/SyRequest$Builder;Lcom/synology/sylib/syhttp3/SyRequest$1;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/SyRequest;-><init>(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)V

    return-void
.end method

.method static synthetic access$1000(Lcom/synology/sylib/syhttp3/SyRequest;)Lokhttp3/Headers;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    return-object p0
.end method

.method static synthetic access$600(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/net/URL;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    return-object p0
.end method

.method static synthetic access$700(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/lang/String;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->method:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$800(Lcom/synology/sylib/syhttp3/SyRequest;)Lokhttp3/RequestBody;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->body:Lokhttp3/RequestBody;

    return-object p0
.end method

.method static synthetic access$900(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/lang/Object;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->tag:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public body()Lokhttp3/RequestBody;
    .locals 1

    .line 61
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->body:Lokhttp3/RequestBody;

    return-object v0
.end method

.method public header(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 53
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    invoke-virtual {v0, p1}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public headers(Ljava/lang/String;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 57
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    invoke-virtual {v0, p1}, Lokhttp3/Headers;->values(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public headers()Lokhttp3/Headers;
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    return-object v0
.end method

.method public method()Ljava/lang/String;
    .locals 1

    .line 45
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->method:Ljava/lang/String;

    return-object v0
.end method

.method public newBuilder()Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    .line 69
    new-instance v0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;-><init>(Lcom/synology/sylib/syhttp3/SyRequest;Lcom/synology/sylib/syhttp3/SyRequest$1;)V

    return-object v0
.end method

.method public tag()Ljava/lang/Object;
    .locals 1

    .line 65
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->tag:Ljava/lang/Object;

    return-object v0
.end method

.method public toRequest()Lokhttp3/Request;
    .locals 3

    .line 83
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    .line 84
    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->method:Ljava/lang/String;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/SyRequest;->body:Lokhttp3/RequestBody;

    .line 85
    invoke-virtual {v0, v1, v2}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    .line 86
    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->tag:Ljava/lang/Object;

    .line 88
    invoke-virtual {v0, v1}, Lokhttp3/Request$Builder;->tag(Ljava/lang/Object;)Lokhttp3/Request$Builder;

    move-result-object v0

    .line 89
    invoke-virtual {v0}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object v0

    return-object v0
.end method

.method public toRequest(Ljava/net/URL;)Lokhttp3/Request;
    .locals 2

    .line 73
    new-instance v0, Lokhttp3/Request$Builder;

    invoke-direct {v0}, Lokhttp3/Request$Builder;-><init>()V

    .line 74
    invoke-virtual {v0, p1}, Lokhttp3/Request$Builder;->url(Ljava/net/URL;)Lokhttp3/Request$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->method:Ljava/lang/String;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->body:Lokhttp3/RequestBody;

    .line 75
    invoke-virtual {p1, v0, v1}, Lokhttp3/Request$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lokhttp3/Request$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->headers:Lokhttp3/Headers;

    .line 76
    invoke-virtual {p1, v0}, Lokhttp3/Request$Builder;->headers(Lokhttp3/Headers;)Lokhttp3/Request$Builder;

    move-result-object p1

    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->tag:Ljava/lang/Object;

    .line 78
    invoke-virtual {p1, v0}, Lokhttp3/Request$Builder;->tag(Ljava/lang/Object;)Lokhttp3/Request$Builder;

    move-result-object p1

    .line 79
    invoke-virtual {p1}, Lokhttp3/Request$Builder;->build()Lokhttp3/Request;

    move-result-object p1

    return-object p1
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 94
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 97
    :cond_0
    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public toURL()Ljava/lang/String;
    .locals 3

    .line 101
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    if-nez v0, :cond_0

    const-string v0, ""

    return-object v0

    .line 105
    :cond_0
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 106
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    invoke-virtual {v1}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 108
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 111
    :cond_1
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 117
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    .line 118
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    if-nez v0, :cond_2

    .line 120
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 122
    :cond_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 113
    :cond_3
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mContext is null, call SyHttpClient.setContext() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public url()Ljava/net/URL;
    .locals 1

    .line 41
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest;->url:Ljava/net/URL;

    return-object v0
.end method
