.class public final Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
.super Ljava/lang/Object;
.source "SyMultipartBuilder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;
    }
.end annotation


# static fields
.field public static final ALTERNATIVE:Lokhttp3/MediaType;

.field private static final COLONSPACE:[B

.field private static final CRLF:[B

.field private static final DASHDASH:[B

.field public static final DIGEST:Lokhttp3/MediaType;

.field public static final FORM:Lokhttp3/MediaType;

.field public static final MIXED:Lokhttp3/MediaType;

.field public static final PARALLEL:Lokhttp3/MediaType;


# instance fields
.field private final boundary:Lokio/ByteString;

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

.field private type:Lokhttp3/MediaType;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "multipart/mixed"

    .line 42
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->MIXED:Lokhttp3/MediaType;

    const-string v0, "multipart/alternative"

    .line 49
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->ALTERNATIVE:Lokhttp3/MediaType;

    const-string v0, "multipart/digest"

    .line 57
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->DIGEST:Lokhttp3/MediaType;

    const-string v0, "multipart/parallel"

    .line 64
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->PARALLEL:Lokhttp3/MediaType;

    const-string v0, "multipart/form-data"

    .line 72
    invoke-static {v0}, Lokhttp3/MediaType;->parse(Ljava/lang/String;)Lokhttp3/MediaType;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->FORM:Lokhttp3/MediaType;

    const/4 v0, 0x2

    new-array v1, v0, [B

    .line 74
    fill-array-data v1, :array_0

    sput-object v1, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->COLONSPACE:[B

    new-array v1, v0, [B

    .line 75
    fill-array-data v1, :array_1

    sput-object v1, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->CRLF:[B

    new-array v0, v0, [B

    .line 76
    fill-array-data v0, :array_2

    sput-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->DASHDASH:[B

    return-void

    nop

    :array_0
    .array-data 1
        0x3at
        0x20t
    .end array-data

    nop

    :array_1
    .array-data 1
        0xdt
        0xat
    .end array-data

    nop

    :array_2
    .array-data 1
        0x2dt
        0x2dt
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 89
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 79
    sget-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->MIXED:Lokhttp3/MediaType;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->type:Lokhttp3/MediaType;

    .line 82
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partHeaders:Ljava/util/List;

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partBodies:Ljava/util/List;

    .line 98
    invoke-static {p1}, Lokio/ByteString;->encodeUtf8(Ljava/lang/String;)Lokio/ByteString;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->boundary:Lokio/ByteString;

    return-void
.end method

.method static synthetic access$000()[B
    .locals 1

    .line 35
    sget-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->DASHDASH:[B

    return-object v0
.end method

.method static synthetic access$100()[B
    .locals 1

    .line 35
    sget-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->CRLF:[B

    return-object v0
.end method

.method static synthetic access$200()[B
    .locals 1

    .line 35
    sget-object v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->COLONSPACE:[B

    return-object v0
.end method

.method private static appendQuotedString(Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/lang/StringBuilder;
    .locals 5

    const/16 v0, 0x22

    .line 155
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 156
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    .line 157
    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0xa

    if-eq v3, v4, :cond_2

    const/16 v4, 0xd

    if-eq v3, v4, :cond_1

    if-eq v3, v0, :cond_0

    .line 169
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_0
    const-string v3, "%22"

    .line 166
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const-string v3, "%0D"

    .line 163
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const-string v3, "%0A"

    .line 160
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 173
    :cond_3
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-object p0
.end method


# virtual methods
.method public addFormDataPart(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 181
    invoke-static {v0, p2}, Lokhttp3/RequestBody;->create(Lokhttp3/MediaType;Ljava/lang/String;)Lokhttp3/RequestBody;

    move-result-object p2

    invoke-virtual {p0, p1, v0, p2}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;

    move-result-object p1

    return-object p1
.end method

.method public addFormDataPart(Ljava/lang/String;Ljava/lang/String;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
    .locals 2

    if-eqz p1, :cond_1

    .line 191
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "form-data; name="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 192
    invoke-static {v0, p1}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->appendQuotedString(Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p2, :cond_0

    const-string p1, "; filename="

    .line 195
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 196
    invoke-static {v0, p2}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->appendQuotedString(Ljava/lang/StringBuilder;Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    const/4 p1, 0x2

    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x0

    const-string v1, "Content-Disposition"

    aput-object v1, p1, p2

    const/4 p2, 0x1

    .line 199
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    aput-object v0, p1, p2

    invoke-static {p1}, Lokhttp3/Headers;->of([Ljava/lang/String;)Lokhttp3/Headers;

    move-result-object p1

    invoke-virtual {p0, p1, p3}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->addPart(Lokhttp3/Headers;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;

    move-result-object p1

    return-object p1

    .line 189
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "name == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addPart(Lokhttp3/Headers;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
    .locals 1

    if-eqz p2, :cond_4

    if-eqz p1, :cond_1

    const-string v0, "Content-Type"

    .line 131
    invoke-virtual {p1, v0}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 132
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unexpected header: Content-Type"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-eqz p1, :cond_3

    const-string v0, "Content-Length"

    .line 134
    invoke-virtual {p1, v0}, Lokhttp3/Headers;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_1

    .line 135
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Unexpected header: Content-Length"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 138
    :cond_3
    :goto_1
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partHeaders:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    iget-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partBodies:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p0

    .line 129
    :cond_4
    new-instance p1, Ljava/lang/NullPointerException;

    const-string p2, "body == null"

    invoke-direct {p1, p2}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public addPart(Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
    .locals 1

    const/4 v0, 0x0

    .line 121
    invoke-virtual {p0, v0, p1}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->addPart(Lokhttp3/Headers;Lokhttp3/RequestBody;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;

    move-result-object p1

    return-object p1
.end method

.method public build()Lokhttp3/RequestBody;
    .locals 5

    .line 206
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partHeaders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 209
    new-instance v0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->type:Lokhttp3/MediaType;

    iget-object v2, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->boundary:Lokio/ByteString;

    iget-object v3, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partHeaders:Ljava/util/List;

    iget-object v4, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->partBodies:Ljava/util/List;

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder$MultipartRequestBody;-><init>(Lokhttp3/MediaType;Lokio/ByteString;Ljava/util/List;Ljava/util/List;)V

    return-object v0

    .line 207
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Multipart body must have at least one part."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public type(Lokhttp3/MediaType;)Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;
    .locals 3

    if-eqz p1, :cond_1

    .line 110
    invoke-virtual {p1}, Lokhttp3/MediaType;->type()Ljava/lang/String;

    move-result-object v0

    const-string v1, "multipart"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 113
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/requestBody/SyMultipartBuilder;->type:Lokhttp3/MediaType;

    return-object p0

    .line 111
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "multipart != "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 108
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "type == null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
