.class public Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;
.super Ljava/lang/Object;
.source "SyFormEncodingBuilder.java"


# static fields
.field private static final CONTENT_TYPE:Lokhttp3/MediaType;


# instance fields
.field private final content:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "application/x-www-form-urlencoded"

    .line 14
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->CONTENT_TYPE:Lokhttp3/MediaType;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    return-void
.end method


# virtual methods
.method public add(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;
    .locals 3

    const-string v0, "UTF-8"

    .line 22
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_0

    .line 23
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    const/16 v2, 0x26

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 26
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    invoke-static {p1, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3d

    .line 27
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 28
    invoke-static {p2, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 30
    new-instance p2, Ljava/lang/AssertionError;

    invoke-direct {p2, p1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw p2
.end method

.method public addAll(Ljava/util/List;)Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;",
            ">;)",
            "Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;"
        }
    .end annotation

    if-eqz p1, :cond_0

    .line 39
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 40
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;

    .line 41
    iget-object v1, v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    .line 42
    iget-object v0, v0, Lcom/synology/sylib/syhttp3/tuple/BasicKeyValuePair;->second:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    .line 43
    invoke-virtual {p0, v1, v0}, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->add(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;

    goto :goto_0

    :cond_0
    return-object p0
.end method

.method public build()Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 2

    .line 50
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-eqz v0, :cond_0

    .line 55
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->content:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-static {v1}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 56
    sget-object v1, Lcom/synology/sylib/syhttp3/requestBody/SyFormEncodingBuilder;->CONTENT_TYPE:Lokhttp3/MediaType;

    invoke-static {v1, v0}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->create(Lokhttp3/MediaType;[B)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;

    move-result-object v0

    return-object v0

    .line 51
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Form encoded body must have at least one part."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
