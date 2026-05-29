.class final Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;
.super Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.source "SyRequestBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->create(Lokhttp3/MediaType;Ljava/io/InputStream;JLcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$contentType:Lokhttp3/MediaType;

.field final synthetic val$is:Ljava/io/InputStream;

.field final synthetic val$length:J

.field final synthetic val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;


# direct methods
.method constructor <init>(Lokhttp3/MediaType;JLjava/io/InputStream;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V
    .locals 0

    .line 154
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$contentType:Lokhttp3/MediaType;

    iput-wide p2, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$length:J

    iput-object p4, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$is:Ljava/io/InputStream;

    iput-object p5, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;

    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 162
    iget-wide v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$length:J

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 157
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$contentType:Lokhttp3/MediaType;

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 167
    iget-object v2, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$is:Ljava/io/InputStream;

    iget-wide v3, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$length:J

    iget-object v5, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;

    move-object v0, p0

    move-object v1, p1

    invoke-virtual/range {v0 .. v5}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$3;->writeToInternal(Lokio/BufferedSink;Ljava/io/InputStream;JLcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V

    return-void
.end method
