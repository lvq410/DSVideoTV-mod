.class public Lcom/synology/sylib/syhttp3/SyRequest$Builder;
.super Ljava/lang/Object;
.source "SyRequest.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/SyRequest;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Builder"
.end annotation


# instance fields
.field private body:Lokhttp3/RequestBody;

.field private headers:Lokhttp3/Headers$Builder;

.field private method:Ljava/lang/String;

.field private tag:Ljava/lang/Object;

.field private url:Ljava/net/URL;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "GET"

    .line 133
    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method:Ljava/lang/String;

    .line 134
    new-instance v0, Lokhttp3/Headers$Builder;

    invoke-direct {v0}, Lokhttp3/Headers$Builder;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    return-void
.end method

.method private constructor <init>(Lcom/synology/sylib/syhttp3/SyRequest;)V
    .locals 1

    .line 137
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 138
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest;->access$600(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/net/URL;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->url:Ljava/net/URL;

    .line 139
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest;->access$700(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method:Ljava/lang/String;

    .line 140
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest;->access$800(Lcom/synology/sylib/syhttp3/SyRequest;)Lokhttp3/RequestBody;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->body:Lokhttp3/RequestBody;

    .line 141
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest;->access$900(Lcom/synology/sylib/syhttp3/SyRequest;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->tag:Ljava/lang/Object;

    .line 142
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/SyRequest;->access$1000(Lcom/synology/sylib/syhttp3/SyRequest;)Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {p1}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/sylib/syhttp3/SyRequest;Lcom/synology/sylib/syhttp3/SyRequest$1;)V
    .locals 0

    .line 125
    invoke-direct {p0, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;-><init>(Lcom/synology/sylib/syhttp3/SyRequest;)V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/net/URL;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->url:Ljava/net/URL;

    return-object p0
.end method

.method static synthetic access$100(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/lang/String;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$200(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Lokhttp3/Headers$Builder;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    return-object p0
.end method

.method static synthetic access$300(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Lokhttp3/RequestBody;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->body:Lokhttp3/RequestBody;

    return-object p0
.end method

.method static synthetic access$400(Lcom/synology/sylib/syhttp3/SyRequest$Builder;)Ljava/lang/Object;
    .locals 0

    .line 125
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->tag:Ljava/lang/Object;

    return-object p0
.end method


# virtual methods
.method public addHeader(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    .line 175
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    invoke-virtual {v0, p1, p2}, Lokhttp3/Headers$Builder;->add(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    return-object p0
.end method

.method public build()Lcom/synology/sylib/syhttp3/SyRequest;
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->url:Ljava/net/URL;

    if-eqz v0, :cond_0

    .line 256
    new-instance v0, Lcom/synology/sylib/syhttp3/SyRequest;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/synology/sylib/syhttp3/SyRequest;-><init>(Lcom/synology/sylib/syhttp3/SyRequest$Builder;Lcom/synology/sylib/syhttp3/SyRequest$1;)V

    return-object v0

    .line 255
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "url == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public cacheControl(Lokhttp3/CacheControl;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    .line 196
    invoke-virtual {p1}, Lokhttp3/CacheControl;->toString()Ljava/lang/String;

    move-result-object p1

    .line 197
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "Cache-Control"

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->removeHeader(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1

    .line 198
    :cond_0
    invoke-virtual {p0, v1, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->header(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public delete()Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    const-string v0, "DELETE"

    const/4 v1, 0x0

    .line 218
    invoke-virtual {p0, v0, v1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object v0

    return-object v0
.end method

.method public delete(Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    const-string v0, "DELETE"

    .line 214
    invoke-virtual {p0, v0, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public get()Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    const-string v0, "GET"

    const/4 v1, 0x0

    .line 202
    invoke-virtual {p0, v0, v1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object v0

    return-object v0
.end method

.method public head()Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    const-string v0, "HEAD"

    const/4 v1, 0x0

    .line 206
    invoke-virtual {p0, v0, v1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object v0

    return-object v0
.end method

.method public header(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    .line 166
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    invoke-virtual {v0, p1, p2}, Lokhttp3/Headers$Builder;->set(Ljava/lang/String;Ljava/lang/String;)Lokhttp3/Headers$Builder;

    return-object p0
.end method

.method public headers(Lokhttp3/Headers;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 0

    .line 186
    invoke-virtual {p1}, Lokhttp3/Headers;->newBuilder()Lokhttp3/Headers$Builder;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    return-object p0
.end method

.method public method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 2

    if-eqz p1, :cond_3

    .line 230
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_3

    if-eqz p2, :cond_1

    .line 233
    invoke-static {p1}, Lokhttp3/internal/http/HttpMethod;->permitsRequestBody(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 234
    :cond_0
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "method "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " must not have a request body."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_1
    :goto_0
    if-nez p2, :cond_2

    .line 236
    invoke-static {p1}, Lokhttp3/internal/http/HttpMethod;->permitsRequestBody(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 p2, 0x0

    .line 237
    sget-object v0, Lokhttp3/internal/Util;->EMPTY_BYTE_ARRAY:[B

    invoke-static {p2, v0}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;[B)Lokhttp3/RequestBody;

    move-result-object p2

    .line 239
    :cond_2
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method:Ljava/lang/String;

    .line 240
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->body:Lokhttp3/RequestBody;

    return-object p0

    .line 231
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "method == null || method.length() == 0"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public patch(Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    const-string v0, "PATCH"

    .line 226
    invoke-virtual {p0, v0, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public post(Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    const-string v0, "POST"

    .line 210
    invoke-virtual {p0, v0, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public put(Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    const-string v0, "PUT"

    .line 222
    invoke-virtual {p0, v0, p1}, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->method(Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;

    move-result-object p1

    return-object p1
.end method

.method public removeHeader(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    .line 180
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->headers:Lokhttp3/Headers$Builder;

    invoke-virtual {v0, p1}, Lokhttp3/Headers$Builder;->removeAll(Ljava/lang/String;)Lokhttp3/Headers$Builder;

    return-object p0
.end method

.method public tag(Ljava/lang/Object;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 0

    .line 250
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->tag:Ljava/lang/Object;

    return-object p0
.end method

.method public url(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 148
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->url:Ljava/net/URL;
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 150
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_0
    return-object p0

    .line 146
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "uriString == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public url(Ljava/net/URL;)Lcom/synology/sylib/syhttp3/SyRequest$Builder;
    .locals 1

    if-eqz p1, :cond_0

    .line 157
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/SyRequest$Builder;->url:Ljava/net/URL;

    return-object p0

    .line 156
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "url == null"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
