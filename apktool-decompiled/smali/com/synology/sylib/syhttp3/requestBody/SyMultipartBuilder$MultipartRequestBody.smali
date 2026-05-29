.class final Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;
.super Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.source "SyMultipartBuilder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "MultipartRequestBody"
.end annotation


# instance fields
.field private final boundary:Lokio/ByteString;

.field private contentLength:J

.field private final contentType:Lokhttp3/MediaType;

.field private final partBodies:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/RequestBody;",
            ">;"
        }
    .end annotation
.end field

.field private final partHeaders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lokhttp3/Headers;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lokhttp3/MediaType;Lokio/ByteString;Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lokhttp3/MediaType;",
            "Lokio/ByteString;",
            "Ljava/util/List<",
            "Lokhttp3/Headers;",
            ">;",
            "Ljava/util/List<",
            "Lokhttp3/RequestBody;",
            ">;)V"
        }
    .end annotation

    .line 220
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;-><init>()V

    const-wide/16 v0, -0x1

    .line 217
    iput-wide v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->contentLength:J

    if-eqz p1, :cond_0

    .line 223
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->boundary:Lokio/ByteString;

    .line 224
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "; boundary="

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Lokio/ByteString;->utf8()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->contentType:Lokhttp3/MediaType;

    .line 225
    invoke-static {p3}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partHeaders:Ljava/util/List;

    .line 226
    invoke-static {p4}, Lokhttp3/internal/Util;->immutableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partBodies:Ljava/util/List;

    return-void

    .line 221
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "type == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private writeOrCountBytes(Lokio/BufferedSink;Z)J
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p2, :cond_0

    .line 252
    new-instance p1, Lokio/Buffer;

    invoke-direct {p1}, Lokio/Buffer;-><init>()V

    move-object v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 255
    :goto_0
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partHeaders:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v1, :cond_6

    .line 256
    iget-object v6, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partHeaders:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lokhttp3/Headers;

    .line 257
    iget-object v7, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partBodies:Ljava/util/List;

    invoke-interface {v7, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lokhttp3/RequestBody;

    .line 259
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$000()[B

    move-result-object v8

    invoke-interface {p1, v8}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    .line 260
    iget-object v8, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->boundary:Lokio/ByteString;

    invoke-interface {p1, v8}, Lokio/BufferedSink;->write(Lokio/ByteString;)Lokio/BufferedSink;

    .line 261
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v8

    invoke-interface {p1, v8}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    if-eqz v6, :cond_1

    .line 264
    invoke-virtual {v6}, Lokhttp3/Headers;->size()I

    move-result v8

    const/4 v9, 0x0

    :goto_2
    if-ge v9, v8, :cond_1

    .line 265
    invoke-virtual {v6, v9}, Lokhttp3/Headers;->name(I)Ljava/lang/String;

    move-result-object v10

    invoke-interface {p1, v10}, Lokio/BufferedSink;->writeUtf8(Ljava/lang/String;)Lokio/BufferedSink;

    move-result-object v10

    .line 266
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$200()[B

    move-result-object v11

    invoke-interface {v10, v11}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    move-result-object v10

    .line 267
    invoke-virtual {v6, v9}, Lokhttp3/Headers;->value(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11}, Lokio/BufferedSink;->writeUtf8(Ljava/lang/String;)Lokio/BufferedSink;

    move-result-object v10

    .line 268
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v11

    invoke-interface {v10, v11}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    .line 272
    :cond_1
    invoke-virtual {v7}, Lokhttp3/RequestBody;->contentType()Lokhttp3/MediaType;

    move-result-object v6

    if-eqz v6, :cond_2

    const-string v8, "Content-Type: "

    .line 274
    invoke-interface {p1, v8}, Lokio/BufferedSink;->writeUtf8(Ljava/lang/String;)Lokio/BufferedSink;

    move-result-object v8

    .line 275
    invoke-virtual {v6}, Lokhttp3/MediaType;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v8, v6}, Lokio/BufferedSink;->writeUtf8(Ljava/lang/String;)Lokio/BufferedSink;

    move-result-object v6

    .line 276
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v8

    invoke-interface {v6, v8}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    .line 279
    :cond_2
    invoke-virtual {v7}, Lokhttp3/RequestBody;->contentLength()J

    move-result-wide v6

    const-wide/16 v8, -0x1

    cmp-long v10, v6, v8

    if-eqz v10, :cond_3

    goto :goto_3

    :cond_3
    if-eqz p2, :cond_4

    .line 286
    invoke-virtual {v0}, Lokio/Buffer;->clear()V

    return-wide v8

    .line 290
    :cond_4
    :goto_3
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v8

    invoke-interface {p1, v8}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    if-eqz p2, :cond_5

    add-long/2addr v3, v6

    goto :goto_4

    .line 295
    :cond_5
    iget-object v6, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->partBodies:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lokhttp3/RequestBody;

    invoke-virtual {v6, p1}, Lokhttp3/RequestBody;->writeTo(Lokio/BufferedSink;)V

    .line 298
    :goto_4
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v6

    invoke-interface {p1, v6}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_1

    .line 301
    :cond_6
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$000()[B

    move-result-object v1

    invoke-interface {p1, v1}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    .line 302
    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->boundary:Lokio/ByteString;

    invoke-interface {p1, v1}, Lokio/BufferedSink;->write(Lokio/ByteString;)Lokio/BufferedSink;

    .line 303
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$000()[B

    move-result-object v1

    invoke-interface {p1, v1}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    .line 304
    invoke-static {}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->access$100()[B

    move-result-object v1

    invoke-interface {p1, v1}, Lokio/BufferedSink;->write([B)Lokio/BufferedSink;

    if-eqz p2, :cond_7

    .line 307
    invoke-virtual {v0}, Lokio/Buffer;->size()J

    move-result-wide p1

    add-long/2addr v3, p1

    .line 308
    invoke-virtual {v0}, Lokio/Buffer;->clear()V

    :cond_7
    return-wide v3
.end method


# virtual methods
.method public contentLength()J
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 236
    iget-wide v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->contentLength:J

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    return-wide v0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 238
    invoke-direct {p0, v0, v1}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->writeOrCountBytes(Lokio/BufferedSink;Z)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->contentLength:J

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 231
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->contentType:Lokhttp3/MediaType;

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 316
    invoke-direct {p0, p1, v0}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;->writeOrCountBytes(Lokio/BufferedSink;Z)J

    return-void
.end method
