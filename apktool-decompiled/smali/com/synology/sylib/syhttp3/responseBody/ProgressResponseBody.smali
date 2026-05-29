.class public Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;
.super Lokhttp3/ResponseBody;
.source "ProgressResponseBody.java"


# instance fields
.field private bufferedSource:Lokio/BufferedSource;

.field private expectedContentLength:J

.field private final progressListener:Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;

.field private final responseBody:Lokhttp3/ResponseBody;


# direct methods
.method public constructor <init>(Lokhttp3/ResponseBody;Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;)V
    .locals 2

    .line 26
    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    const-wide/16 v0, -0x1

    .line 16
    iput-wide v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->expectedContentLength:J

    .line 27
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    .line 28
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->progressListener:Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;

    return-void
.end method

.method public constructor <init>(Lokhttp3/ResponseBody;Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;J)V
    .locals 0

    .line 20
    invoke-direct {p0}, Lokhttp3/ResponseBody;-><init>()V

    .line 21
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    .line 22
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->progressListener:Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;

    .line 23
    iput-wide p3, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->expectedContentLength:J

    return-void
.end method

.method static synthetic access$000(Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;)Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;
    .locals 0

    .line 13
    iget-object p0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->progressListener:Lcom/synology/sylib/syhttp3/responseBody/ProgressListener;

    return-object p0
.end method

.method private source(Lokio/Source;)Lokio/Source;
    .locals 1

    .line 53
    new-instance v0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody$1;

    invoke-direct {v0, p0, p1}, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody$1;-><init>(Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;Lokio/Source;)V

    return-object v0
.end method


# virtual methods
.method public contentLength()J
    .locals 5

    .line 38
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 39
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentLength()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->expectedContentLength:J

    .line 41
    :cond_0
    iget-wide v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->expectedContentLength:J

    return-wide v0
.end method

.method public contentType()Lokhttp3/MediaType;
    .locals 1

    .line 33
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->contentType()Lokhttp3/MediaType;

    move-result-object v0

    return-object v0
.end method

.method public source()Lokio/BufferedSource;
    .locals 1

    .line 46
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->bufferedSource:Lokio/BufferedSource;

    if-nez v0, :cond_0

    .line 47
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->responseBody:Lokhttp3/ResponseBody;

    invoke-virtual {v0}, Lokhttp3/ResponseBody;->source()Lokio/BufferedSource;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->source(Lokio/Source;)Lokio/Source;

    move-result-object v0

    invoke-static {v0}, Lokio/Okio;->buffer(Lokio/Source;)Lokio/BufferedSource;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->bufferedSource:Lokio/BufferedSource;

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/responseBody/ProgressResponseBody;->bufferedSource:Lokio/BufferedSource;

    return-object v0
.end method
