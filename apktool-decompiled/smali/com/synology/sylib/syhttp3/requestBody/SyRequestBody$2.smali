.class final Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;
.super Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.source "SyRequestBody.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;->create(Lokhttp3/MediaType;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$contentType:Lokhttp3/MediaType;

.field final synthetic val$file:Ljava/io/File;

.field final synthetic val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;


# direct methods
.method constructor <init>(Lokhttp3/MediaType;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V
    .locals 0

    .line 129
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$contentType:Lokhttp3/MediaType;

    iput-object p2, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$file:Ljava/io/File;

    iput-object p3, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;

    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody;-><init>()V

    return-void
.end method


# virtual methods
.method public contentLength()J
    .locals 2

    .line 137
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v0

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$contentType:Lokhttp3/MediaType;

    return-object v0
.end method

.method public writeTo(Lokio/BufferedSink;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 142
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$file:Ljava/io/File;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->val$progressListener:Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;

    invoke-virtual {p0, p1, v0, v1}, Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$2;->writeToInternal(Lokio/BufferedSink;Ljava/io/File;Lcom/synology/sylib/syhttp3/requestBody/SyRequestBody$ProgressListener;)V

    return-void
.end method
