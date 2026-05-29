.class public Lcom/synology/dsvideo/model/CastItem;
.super Ljava/lang/Object;
.source "CastItem.java"


# instance fields
.field private cast:Ljava/lang/String;

.field private castType:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 7
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 8
    iput-object p1, p0, Lcom/synology/dsvideo/model/CastItem;->castType:Ljava/lang/String;

    .line 9
    iput-object p2, p0, Lcom/synology/dsvideo/model/CastItem;->cast:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCast()Ljava/lang/String;
    .locals 1

    .line 17
    iget-object v0, p0, Lcom/synology/dsvideo/model/CastItem;->cast:Ljava/lang/String;

    return-object v0
.end method

.method public getCastShort()Ljava/lang/String;
    .locals 5

    .line 21
    iget-object v0, p0, Lcom/synology/dsvideo/model/CastItem;->cast:Ljava/lang/String;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    const-string v2, " "

    .line 24
    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 25
    array-length v2, v0

    if-lez v2, :cond_3

    const/4 v1, 0x0

    .line 26
    aget-object v2, v0, v1

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    .line 27
    array-length v4, v0

    if-le v4, v3, :cond_2

    .line 28
    invoke-virtual {v2}, Ljava/lang/String;->getBytes()[B

    move-result-object v4

    array-length v4, v4

    if-le v4, v3, :cond_1

    return-object v2

    .line 31
    :cond_1
    aget-object v0, v0, v3

    invoke-virtual {v0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v0

    .line 32
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    return-object v2

    :cond_3
    return-object v1
.end method

.method public getCastType()Ljava/lang/String;
    .locals 1

    .line 13
    iget-object v0, p0, Lcom/synology/dsvideo/model/CastItem;->castType:Ljava/lang/String;

    return-object v0
.end method
