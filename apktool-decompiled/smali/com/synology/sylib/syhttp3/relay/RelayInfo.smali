.class public Lcom/synology/sylib/syhttp3/relay/RelayInfo;
.super Ljava/lang/Object;
.source "RelayInfo.java"

# interfaces
.implements Ljava/io/Serializable;
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/io/Serializable;",
        "Ljava/lang/Comparable<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RelayInfo"


# instance fields
.field private mPackageName:Ljava/lang/String;

.field private mPingPongPaths:[Ljava/lang/String;

.field private mProtocol:Ljava/lang/String;

.field private mServiceIds:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 32
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 35
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p3, :cond_1

    .line 38
    array-length v0, p3

    if-lez v0, :cond_1

    if-eqz p4, :cond_0

    .line 41
    array-length v0, p4

    if-lez v0, :cond_0

    .line 45
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPackageName:Ljava/lang/String;

    .line 46
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mProtocol:Ljava/lang/String;

    .line 47
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mServiceIds:[Ljava/lang/String;

    .line 48
    iput-object p4, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPingPongPaths:[Ljava/lang/String;

    return-void

    .line 42
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "pingPongPath is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 39
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serviceIds is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 36
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "protocol name is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 33
    :cond_3
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "packageName name is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static changePackage(Lcom/synology/sylib/syhttp/relay/RelayInfo;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;
    .locals 4

    .line 105
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    .line 106
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayInfo;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 107
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayInfo;->getProtocol()Ljava/lang/String;

    move-result-object v2

    .line 108
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayInfo;->getServiceIds()[Ljava/lang/String;

    move-result-object v3

    .line 109
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayInfo;->getPingPongPaths()[Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-object v0
.end method

.method public static decode(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;
    .locals 2

    .line 85
    invoke-static {p0}, Lcom/synology/sylib/util/HashUtils;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p0

    .line 86
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 89
    :try_start_0
    new-instance p0, Ljava/io/ObjectInputStream;

    invoke-direct {p0, v0}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 90
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p0

    .line 91
    instance-of v0, p0, Lcom/synology/sylib/syhttp/relay/RelayInfo;

    if-eqz v0, :cond_0

    .line 92
    check-cast p0, Lcom/synology/sylib/syhttp/relay/RelayInfo;

    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->changePackage(Lcom/synology/sylib/syhttp/relay/RelayInfo;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    move-result-object p0

    .line 94
    :cond_0
    check-cast p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 98
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->TAG:Ljava/lang/String;

    const-string v1, "ClassNotFoundException in decode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    .line 96
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->TAG:Ljava/lang/String;

    const-string v1, "IOException in decode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    const/4 p0, 0x0

    :goto_1
    return-object p0
.end method

.method private readObject(Ljava/io/ObjectInputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/ClassNotFoundException;
        }
    .end annotation

    .line 120
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPackageName:Ljava/lang/String;

    .line 121
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mProtocol:Ljava/lang/String;

    .line 122
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mServiceIds:[Ljava/lang/String;

    .line 123
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    check-cast p1, [Ljava/lang/String;

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPingPongPaths:[Ljava/lang/String;

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 114
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mProtocol:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 115
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mServiceIds:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 116
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPingPongPaths:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 16
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compareTo(Ljava/lang/String;)I
    .locals 1

    .line 69
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public encode()Ljava/lang/String;
    .locals 3

    .line 73
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 75
    :try_start_0
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 76
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 81
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/util/HashUtils;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 78
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->TAG:Ljava/lang/String;

    const-string v2, "IOException in encode"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public getPackageName()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPackageName:Ljava/lang/String;

    return-object v0
.end method

.method public getPingPongPaths()[Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mPingPongPaths:[Ljava/lang/String;

    return-object v0
.end method

.method public getProtocol()Ljava/lang/String;
    .locals 1

    .line 56
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mProtocol:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceIds()[Ljava/lang/String;
    .locals 1

    .line 60
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->mServiceIds:[Ljava/lang/String;

    return-object v0
.end method
