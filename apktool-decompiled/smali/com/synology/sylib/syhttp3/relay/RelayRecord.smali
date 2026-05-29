.class public Lcom/synology/sylib/syhttp3/relay/RelayRecord;
.super Ljava/lang/Object;
.source "RelayRecord.java"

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
.field private static final TAG:Ljava/lang/String; = "RelayRecord"


# instance fields
.field private mConnectivity:I

.field private mControlHost:Ljava/lang/String;

.field private mPingPongPaths:[Ljava/lang/String;

.field private mRealPingPongPath:Ljava/lang/String;

.field private mRealURL:Ljava/net/URL;

.field private mRelayRegion:Ljava/lang/String;

.field private mServerId:Ljava/lang/String;

.field private mServerId2:Ljava/lang/String;

.field private mServiceIds:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    if-eqz p2, :cond_1

    .line 56
    array-length v0, p2

    if-lez v0, :cond_1

    if-eqz p3, :cond_0

    .line 59
    array-length v0, p3

    if-lez v0, :cond_0

    .line 63
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 64
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 65
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    const/4 p1, 0x0

    .line 66
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    return-void

    .line 60
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "pingPongPath is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 57
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serviceIds is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 54
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "quickConnectId is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static changePackage(Lcom/synology/sylib/syhttp/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 192
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    .line 193
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getPingPongPaths()[Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 194
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    iput-object v1, v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    .line 195
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getConnectivity()I

    move-result v1

    iput v1, v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    .line 196
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp/relay/RelayRecord;->getRelayRegion()Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-object v0
.end method

.method public static clone(Lcom/synology/sylib/syhttp3/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 4

    if-eqz p0, :cond_0

    .line 142
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v1

    .line 143
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getPingPongPaths()[Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setRealURL(Ljava/net/URL;)V

    .line 145
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealPingPongPath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setRealPingPongPath(Ljava/lang/String;)V

    .line 146
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getConnectivity()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setConnectivity(I)V

    .line 147
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getControlHost()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setControlHost(Ljava/lang/String;)V

    return-object v0

    .line 140
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "oldRecord == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static decode(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 171
    invoke-static {p0}, Lcom/synology/sylib/util/HashUtils;->hexStringToByteArray(Ljava/lang/String;)[B

    move-result-object p0

    .line 172
    new-instance v0, Ljava/io/ByteArrayInputStream;

    invoke-direct {v0, p0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    .line 175
    :try_start_0
    new-instance p0, Ljava/io/ObjectInputStream;

    invoke-direct {p0, v0}, Ljava/io/ObjectInputStream;-><init>(Ljava/io/InputStream;)V

    .line 176
    invoke-virtual {p0}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p0

    .line 177
    instance-of v0, p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;

    if-eqz v0, :cond_0

    .line 178
    check-cast p0, Lcom/synology/sylib/syhttp/relay/RelayRecord;

    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->changePackage(Lcom/synology/sylib/syhttp/relay/RelayRecord;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p0

    .line 180
    :cond_0
    check-cast p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    .line 184
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->TAG:Ljava/lang/String;

    const-string v1, "ClassNotFoundException in decode"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    move-exception p0

    .line 182
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->TAG:Ljava/lang/String;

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

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 213
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 214
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 215
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    .line 216
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/net/URL;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    .line 217
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readInt()I

    move-result v0

    iput v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    .line 218
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    .line 220
    :try_start_0
    invoke-virtual {p1}, Ljava/io/ObjectInputStream;->readObject()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/OptionalDataException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 222
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    :goto_0
    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 202
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 203
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 204
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 205
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 206
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeInt(I)V

    .line 207
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    .line 208
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 23
    check-cast p1, Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compareTo(Ljava/lang/String;)I
    .locals 1

    .line 153
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public encode()Ljava/lang/String;
    .locals 3
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 158
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 160
    :try_start_0
    new-instance v1, Ljava/io/ObjectOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ObjectOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 161
    invoke-virtual {v1, p0}, Ljava/io/ObjectOutputStream;->writeObject(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 166
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/util/HashUtils;->byteArrayToHexString([B)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :catch_0
    move-exception v0

    .line 163
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->TAG:Ljava/lang/String;

    const-string v2, "IOException in encode"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 3

    if-eqz p1, :cond_2

    .line 228
    instance-of v0, p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-ne p1, p0, :cond_1

    const/4 p1, 0x1

    return p1

    .line 235
    :cond_1
    check-cast p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    .line 236
    new-instance v0, Lorg/apache/commons/lang3/builder/EqualsBuilder;

    invoke-direct {v0}, Lorg/apache/commons/lang3/builder/EqualsBuilder;-><init>()V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    .line 237
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append(Ljava/lang/Object;Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    iget-object v2, p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    .line 238
    invoke-virtual {v0, v1, v2}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append([Ljava/lang/Object;[Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    iget-object p1, p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    .line 239
    invoke-virtual {v0, v1, p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->append([Ljava/lang/Object;[Ljava/lang/Object;)Lorg/apache/commons/lang3/builder/EqualsBuilder;

    move-result-object p1

    .line 244
    invoke-virtual {p1}, Lorg/apache/commons/lang3/builder/EqualsBuilder;->isEquals()Z

    move-result p1

    return p1

    :cond_2
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public getConnectivity()I
    .locals 1

    .line 104
    iget v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    return v0
.end method

.method public getControlHost()Ljava/lang/String;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    .line 122
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    return-object v0

    .line 125
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 126
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isRegionCn(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "https://global.quickconnect.cn"

    goto :goto_0

    :cond_1
    const-string v0, "https://global.quickconnect.to"

    .line 130
    :goto_0
    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    return-object v0
.end method

.method public getPingPongPaths()[Ljava/lang/String;
    .locals 1

    .line 78
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mPingPongPaths:[Ljava/lang/String;

    return-object v0
.end method

.method public getRealPingPongPath()Ljava/lang/String;
    .locals 1

    .line 97
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealPingPongPath:Ljava/lang/String;

    return-object v0
.end method

.method public getRealURL()Ljava/net/URL;
    .locals 1

    .line 82
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    return-object v0
.end method

.method public getRelayRegion()Ljava/lang/String;
    .locals 1

    .line 111
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId()Ljava/lang/String;
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId:Ljava/lang/String;

    return-object v0
.end method

.method public getServerId2()Ljava/lang/String;
    .locals 1

    .line 90
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId2:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceIds()[Ljava/lang/String;
    .locals 1

    .line 74
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServiceIds:[Ljava/lang/String;

    return-object v0
.end method

.method public setConnectivity(I)V
    .locals 0

    .line 107
    iput p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mConnectivity:I

    return-void
.end method

.method public setControlHost(Ljava/lang/String;)V
    .locals 0

    .line 135
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mControlHost:Ljava/lang/String;

    return-void
.end method

.method public setRealPingPongPath(Ljava/lang/String;)V
    .locals 0

    .line 100
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealPingPongPath:Ljava/lang/String;

    return-void
.end method

.method public setRealURL(Ljava/net/URL;)V
    .locals 2

    .line 85
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    .line 86
    sget-object p1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->TAG:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "real url: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRealURL:Ljava/net/URL;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public setRelayRegion(Ljava/lang/String;)V
    .locals 0

    .line 115
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mRelayRegion:Ljava/lang/String;

    return-void
.end method

.method public setServerId2(Ljava/lang/String;)V
    .locals 0

    .line 93
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->mServerId2:Ljava/lang/String;

    return-void
.end method
