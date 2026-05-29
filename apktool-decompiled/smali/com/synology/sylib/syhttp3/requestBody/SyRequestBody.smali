.class public abstract Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.super Lokhttp3/RequestBody;
.source "SyRequestBody.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;
    }
.end annotation


# static fields
.field private static final SEGMENT_SIZE:I = 0x800

.field private static final UPDATE_INTERVAL_MILLISECS:I = 0xc8


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 18
    invoke-direct {p0}, Lokhttp3/RequestBody;-><init>()V

    return-void
.end method

.method public static create(Lokhttp3/MediaType;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 1

    if-eqz p1, :cond_0

    .line 129
    new-instance v0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;-><init>(Lokhttp3/MediaType;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V

    return-object v0

    .line 127
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "content == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static create(Lokhttp3/MediaType;Ljava/io/InputStream;JLcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 7

    if-eqz p1, :cond_0

    .line 154
    new-instance v6, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;

    move-object v0, v6

    move-object v1, p0

    move-wide v2, p2

    move-object v4, p1

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;-><init>(Lokhttp3/MediaType;JLjava/io/InputStream;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V

    return-object v6

    .line 152
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "content == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static create(Lokhttp3/MediaType;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 2

    .line 79
    sget-object v0, Lokhttp3/internal/Util;->UTF_8:Ljava/nio/charset/Charset;

    if-eqz p0, :cond_0

    .line 81
    invoke-virtual {p0}, Lokhttp3/MediaType;->charset()Ljava/nio/charset/Charset;

    move-result-object v0

    if-nez v0, :cond_0

    .line 83
    sget-object v0, Lokhttp3/internal/Util;->UTF_8:Ljava/nio/charset/Charset;

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "; charset=utf-8"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object p0

    .line 87
    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    .line 88
    invoke-static {p0, p1}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->create(Lokhttp3/MediaType;[B)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lokhttp3/MediaType;[B)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 2

    const/4 v0, 0x0

    .line 95
    array-length v1, p1

    invoke-static {p0, p1, v0, v1}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->create(Lokhttp3/MediaType;[BII)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;

    move-result-object p0

    return-object p0
.end method

.method public static create(Lokhttp3/MediaType;[BII)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
    .locals 7

    if-eqz p1, :cond_0

    .line 104
    array-length v0, p1

    int-to-long v1, v0

    int-to-long v3, p2

    int-to-long v5, p3

    invoke-static/range {v1 .. v6}, Lokhttp3/internal/Util;->checkOffsetAndCount(JJJ)V

    .line 105
    new-instance v0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$1;

    invoke-direct {v0, p0, p3, p1, p2}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$1;-><init>(Lokhttp3/MediaType;I[BI)V

    return-object v0

    .line 103
    :cond_0
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "content == null"

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0
.end method


# virtual methods
.method public contentLength()J
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method public abstract contentType()Lokhttp3/MediaType;
.end method

.method public abstract writeTo(Lokio/BufferedSink;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation
.end method

.method writeToInternal(Lokio/BufferedSink;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 46
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-virtual {p2}, Ljava/io/File;->length()J

    move-result-wide v3

    move-object v0, p0

    move-object v1, p1

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->writeToInternal(Lokio/BufferedSink;Ljava/io/InputStream;JLcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V

    return-void
.end method

.method writeToInternal(Lokio/BufferedSink;Ljava/io/InputStream;JLcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V
    .locals 15
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    :try_start_0
    invoke-static/range {p2 .. p2}, Lokio/Okio;->source(Ljava/io/InputStream;)Lokio/Source;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const-wide/16 v2, 0x0

    move-wide v5, v2

    .line 58
    :cond_0
    :goto_0
    :try_start_1
    invoke-interface/range {p1 .. p1}, Lokio/BufferedSink;->buffer()Lokio/Buffer;

    move-result-object v0

    const-wide/16 v7, 0x800

    invoke-interface {v1, v0, v7, v8}, Lokio/Source;->read(Lokio/Buffer;J)J

    move-result-wide v7

    const-wide/16 v9, -0x1

    cmp-long v0, v7, v9

    if-eqz v0, :cond_2

    add-long/2addr v5, v7

    .line 60
    invoke-interface/range {p1 .. p1}, Lokio/BufferedSink;->flush()V

    .line 62
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    const-wide/16 v9, 0xc8

    sub-long v11, v7, v2

    cmp-long v0, v9, v11

    if-gez v0, :cond_0

    cmp-long v0, v5, p3

    if-gez v0, :cond_1

    const/4 v0, 0x1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    const/4 v14, 0x0

    :goto_1
    move-object/from16 v9, p5

    move-wide v10, v5

    move-wide/from16 v12, p3

    .line 65
    invoke-interface/range {v9 .. v14}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;->update(JJZ)V

    move-wide v2, v7

    goto :goto_0

    :cond_2
    const/4 v9, 0x1

    move-object/from16 v4, p5

    move-wide/from16 v7, p3

    .line 68
    invoke-interface/range {v4 .. v9}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;->update(JJZ)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 70
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    return-void

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    const/4 v1, 0x0

    :goto_2
    invoke-static {v1}, Lcom/synology/sylib/util/IOUtils;->closeSilently(Ljava/io/Closeable;)V

    .line 71
    throw v0
.end method
