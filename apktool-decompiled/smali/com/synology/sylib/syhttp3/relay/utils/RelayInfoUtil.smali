.class Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;
.super Ljava/lang/Object;
.source "RelayInfoUtil.java"


# static fields
.field private static final PREF_RELAY_INFOS:Ljava/lang/String; = "pref_relay_infos"

.field private static final TAG:Ljava/lang/String; = "RelayInfoUtil"

.field private static sRelayInfoMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayInfo;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRelayInfo(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 1

    .line 22
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 25
    sget-object p2, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    if-nez p2, :cond_0

    .line 26
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p2

    sput-object p2, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    .line 28
    :cond_0
    sget-object p2, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ":"

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 31
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->saveToSharedPreferences(Landroid/content/Context;Lcom/synology/sylib/syhttp3/relay/RelayInfo;)V

    return-void
.end method

.method private static getContext()Landroid/content/Context;
    .locals 2

    .line 43
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 45
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mContext is null, call SyHttpClient.setContext() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static getDefaultRelayInfo()Ljava/util/Map;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayInfo;",
            ">;"
        }
    .end annotation

    .line 75
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "com.synology.DScam"

    const-string v2, "com.synology.DSdownload"

    const-string v3, "com.synology.DSfinder"

    const-string v4, "com.synology.dsmail"

    const-string v5, "com.synology.dsnote"

    const-string v6, "com.synology.dsrouter"

    const-string v7, "com.synology.dsvideo"

    .line 78
    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    :goto_0
    const-string v3, "dsm_https"

    const-string v4, "dsm"

    const-string v5, "/webman/pingpong.cgi"

    const-string v6, "https"

    const-string v7, "http"

    const/4 v8, 0x7

    if-ge v2, v8, :cond_0

    .line 87
    aget-object v8, v1, v2

    .line 90
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, ":http"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 91
    new-instance v10, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v8, v7, v4, v11}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-interface {v0, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 96
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":https"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 97
    new-instance v7, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-direct {v7, v8, v6, v3, v5}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    invoke-interface {v0, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 107
    :cond_0
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "audio_http"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v8, "/webman/pingpong.php"

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "com.synology.DSaudio"

    invoke-direct {v1, v10, v7, v2, v9}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.DSaudio:http"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 113
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "audio_https"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v9

    invoke-direct {v1, v10, v6, v2, v9}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.DSaudio:https"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 123
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "webdav_http"

    filled-new-array {v4, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "/~DSFile/queryWebdav.cgi"

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v9

    const-string v10, "com.synology.DSfile"

    invoke-direct {v1, v10, v7, v2, v9}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.DSfile:http"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 129
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "webdavs_https"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v10, v6, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.DSfile:https"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "photo_http"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "com.synology.dsphoto"

    invoke-direct {v1, v4, v7, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.dsphoto:http"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 146
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    const-string v2, "photo_https"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v8}, [Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v4, v6, v2, v3}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;-><init>(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    const-string v2, "com.synology.dsphoto:https"

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v0
.end method

.method public static getRelayInfo(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;
    .locals 1

    .line 35
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    if-nez v0, :cond_0

    .line 37
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    .line 39
    :cond_0
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->sRelayInfoMap:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    return-object p0
.end method

.method private static restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayInfo;",
            ">;"
        }
    .end annotation

    .line 59
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->getDefaultRelayInfo()Ljava/util/Map;

    move-result-object v0

    const-string v1, "pref_relay_infos"

    const/4 v2, 0x0

    .line 62
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 64
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 65
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 66
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 67
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 68
    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->decode(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    move-result-object v1

    .line 69
    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static saveToSharedPreferences(Landroid/content/Context;Lcom/synology/sylib/syhttp3/relay/RelayInfo;)V
    .locals 2

    const-string v0, "pref_relay_infos"

    const/4 v1, 0x0

    .line 52
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 54
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 55
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->encode()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
