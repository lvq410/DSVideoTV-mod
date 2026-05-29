.class public Lcom/synology/sylib/security/data/CipherData;
.super Ljava/lang/Object;
.source "CipherData.java"


# instance fields
.field private data:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "long"
    .end annotation
.end field

.field private iv:Ljava/lang/String;
    .annotation runtime Lcom/google/gson/annotations/SerializedName;
        value = "short"
    .end annotation
.end field

.field private transient mGson:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/gson/Gson;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromEncoded(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 50
    :cond_0
    :try_start_0
    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x2

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/lang/String;-><init>([B)V

    invoke-static {v1}, Lcom/synology/sylib/security/data/CipherData;->fromJson(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method public static fromJson(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 30
    :cond_0
    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 31
    const-class v2, Lcom/synology/sylib/security/data/CipherData;

    invoke-virtual {v1, p0, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/security/data/CipherData;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v0
.end method

.method private initGson()Lcom/google/gson/Gson;
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->mGson:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_1

    .line 155
    :cond_0
    new-instance v0, Ljava/lang/ref/WeakReference;

    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->mGson:Ljava/lang/ref/WeakReference;

    .line 157
    :cond_1
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->mGson:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/Gson;

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 144
    :cond_0
    instance-of v1, p1, Lcom/synology/sylib/security/data/CipherData;

    if-nez v1, :cond_1

    return v0

    .line 147
    :cond_1
    check-cast p1, Lcom/synology/sylib/security/data/CipherData;

    .line 148
    iget-object v1, p0, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    const/4 v2, 0x1

    if-nez v1, :cond_3

    iget-object v1, p1, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    if-nez v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    goto :goto_0

    :cond_3
    iget-object v3, p1, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 149
    :goto_0
    iget-object v3, p0, Lcom/synology/sylib/security/data/CipherData;->iv:Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/security/data/CipherData;->iv:Ljava/lang/String;

    if-nez v3, :cond_5

    if-nez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_1

    :cond_4
    const/4 p1, 0x0

    goto :goto_1

    :cond_5
    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    :goto_1
    if-eqz v1, :cond_6

    if-eqz p1, :cond_6

    const/4 v0, 0x1

    :cond_6
    return v0
.end method

.method public getDateBytes()[B
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    return-object v0
.end method

.method public getEncoded()Ljava/lang/String;
    .locals 2

    .line 129
    invoke-virtual {p0}, Lcom/synology/sylib/security/data/CipherData;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getIVBytes()[B
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->iv:Ljava/lang/String;

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 135
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 136
    iget-object v2, p0, Lcom/synology/sylib/security/data/CipherData;->iv:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public isDataEmpty()Z
    .locals 1

    .line 118
    iget-object v0, p0, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0
.end method

.method public setData([B)Lcom/synology/sylib/security/data/CipherData;
    .locals 1

    const/4 v0, 0x2

    .line 79
    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/security/data/CipherData;->data:Ljava/lang/String;

    return-object p0
.end method

.method public setIV([B)Lcom/synology/sylib/security/data/CipherData;
    .locals 1

    const/4 v0, 0x2

    .line 90
    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/security/data/CipherData;->iv:Ljava/lang/String;

    return-object p0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 123
    invoke-direct {p0}, Lcom/synology/sylib/security/data/CipherData;->initGson()Lcom/google/gson/Gson;

    move-result-object v0

    .line 124
    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
