.class public Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;
.super Ljava/lang/Object;
.source "RelayUtil.java"


# static fields
.field public static final GLOBAL_SERVER_CN:Ljava/lang/String; = "https://global.quickconnect.cn"

.field public static final GLOBAL_SERVER_WW:Ljava/lang/String; = "https://global.quickconnect.to"

.field private static final KEY_USE_HOLE_PUNCH:Ljava/lang/String; = "use_hole_punch"

.field private static final PREF_HOLE_PUNCH_RECORD:Ljava/lang/String; = "hole_punch_record"

.field private static final PREF_RELAY_RECORDS:Ljava/lang/String; = "pref_relay_records"
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field private static final REEF_RELAY_RECORDS2:Ljava/lang/String; = "pref_relay_records2"

.field private static final TAG:Ljava/lang/String; = "RelayUtil"

.field private static sRecordMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRelayInfo(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 233
    invoke-static {p0, p1, p2, p3}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->addRelayInfo(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized addRelayRecord(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    .line 68
    :try_start_0
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    if-eqz p1, :cond_2

    if-eqz p2, :cond_1

    .line 78
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-direct {v1, p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;-><init>(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 80
    sget-object p0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-nez p0, :cond_0

    .line 81
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    sput-object p0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    .line 83
    :cond_0
    sget-object p0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 86
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->saveToSharedPreferences(Landroid/content/Context;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 87
    monitor-exit v0

    return-void

    .line 75
    :cond_1
    :try_start_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "pingPongPaths == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 72
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "serviceIds == null"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 69
    :cond_3
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "serverId is empty"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized clearAllRelayRecords()V
    .locals 2

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    .line 149
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-eqz v1, :cond_0

    .line 150
    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 154
    :cond_0
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearSharedPreferences(Landroid/content/Context;)V

    .line 155
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->clearAllResolvedResult()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 156
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static declared-synchronized clearRelayRecord(Ljava/lang/String;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    :try_start_0
    const-string v1, "dsm"

    .line 133
    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "dsm_https"

    .line 134
    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V

    .line 135
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    move-result-object v1

    invoke-virtual {v1, p0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->clearResolvedResult(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 136
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized clearRelayRecord(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class p1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter p1

    .line 139
    :try_start_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    .line 140
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-nez v1, :cond_0

    .line 142
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    .line 144
    :cond_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 145
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->getInstance()Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/synology/sylib/syhttp3/relay/RelayResolveManager;->clearResolvedResult(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 146
    monitor-exit p1

    return-void

    :catchall_0
    move-exception p0

    monitor-exit p1

    throw p0
.end method

.method private static clearSharedPreferences(Landroid/content/Context;)V
    .locals 2

    const-string v0, "pref_relay_records"

    .line 209
    invoke-static {p0, v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->deletePrefsFile(Landroid/content/Context;Ljava/lang/String;)Z

    const-string v0, "pref_relay_records2"

    const/4 v1, 0x0

    .line 210
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 211
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static composeValidURL(Ljava/lang/String;Ljava/lang/String;I)Ljava/net/URL;
    .locals 2

    .line 46
    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, ""

    invoke-direct {v0, p0, p1, p2, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static declared-synchronized deletePrefsFile(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    const/4 v1, 0x0

    .line 453
    :try_start_0
    invoke-virtual {p0, p1, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 454
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :cond_0

    .line 455
    invoke-virtual {p0, p1}, Landroid/content/Context;->deleteSharedPreferences(Ljava/lang/String;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    .line 457
    :cond_0
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    const-string v2, "shared_prefs"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 458
    new-instance p0, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".xml"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 459
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 460
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return p0

    .line 463
    :cond_1
    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static declared-synchronized getAllRelayRecords()Ljava/util/Map;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            ">;"
        }
    .end annotation

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    .line 120
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-nez v1, :cond_0

    .line 122
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    .line 124
    :cond_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static getConnectivity(Ljava/lang/String;)I
    .locals 1

    .line 53
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 54
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p0

    .line 55
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getConnectivity()I

    move-result p0

    return p0

    :cond_0
    const/4 p0, 0x1

    return p0
.end method

.method private static getContext()Landroid/content/Context;
    .locals 2

    .line 159
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 161
    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "mContext is null, call SyHttpClient.setContext() first"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static getControlHostDomain(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 405
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "QuickConnect.to"

    if-nez v0, :cond_0

    return-object v1

    .line 409
    :cond_0
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v1

    .line 414
    :cond_1
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getControlHost()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".+\\.(quickconnect\\..+)"

    .line 415
    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p0, "$1"

    .line 416
    invoke-virtual {v0, v1, p0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 419
    :cond_2
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRelayRegion()Ljava/lang/String;

    move-result-object p0

    .line 420
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isRegionCn(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "Quickconnect.cn"

    goto :goto_0

    :cond_3
    const-string p0, "Quickconnect.to"

    :goto_0
    return-object p0
.end method

.method public static getExternalUrl(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 285
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 286
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 287
    invoke-static {v0, p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getExternalUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 289
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    return-object p0
.end method

.method public static getExternalUrl(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x50

    .line 306
    invoke-static {p0, p1, v0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getExternalUrl(Ljava/lang/String;Ljava/lang/String;ZI)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getExternalUrl(Ljava/lang/String;Ljava/lang/String;ZI)Ljava/lang/String;
    .locals 8

    const-string v0, "Compose external url with hole punch : "

    const-string v1, "direct"

    .line 318
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRealURL(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 320
    :try_start_0
    new-instance v3, Ljava/net/URL;

    invoke-direct {v3, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 321
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getConnectivity(Ljava/lang/String;)I

    move-result p1

    const/4 v4, 0x6

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne p1, v4, :cond_0

    .line 322
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p1

    .line 323
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRelayRegion()Ljava/lang/String;

    move-result-object p1

    .line 324
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getControlHostDomain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 325
    sget-object p3, Ljava/util/Locale;->US:Ljava/util/Locale;

    const-string v4, "%s.%s.%s"

    const/4 v7, 0x3

    new-array v7, v7, [Ljava/lang/Object;

    aput-object p0, v7, v6

    aput-object p1, v7, v5

    const/4 p0, 0x2

    aput-object p2, v7, p0

    invoke-static {p3, v4, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 326
    new-instance p1, Ljava/net/URL;

    invoke-virtual {v3}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p2, p0, p3}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    invoke-virtual {p1}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v2

    .line 328
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    goto :goto_2

    .line 329
    :cond_0
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getConnectivity(Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x7

    if-eq p0, p1, :cond_3

    .line 330
    new-instance p0, Ljava/net/URL;

    invoke-direct {p0, v2}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 331
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p1

    const-string v0, "https"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    .line 332
    :goto_0
    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object p1

    .line 333
    invoke-virtual {p0}, Ljava/net/URL;->getPort()I

    move-result p2

    if-eqz v5, :cond_2

    const-string p1, "http"

    goto :goto_1

    :cond_2
    move p3, p2

    .line 338
    :goto_1
    new-instance p2, Ljava/net/URL;

    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p1, v0, p3, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 339
    invoke-virtual {p2}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    .line 342
    invoke-virtual {p0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :cond_3
    :goto_2
    return-object v2
.end method

.method public static getExternalUrl(Ljava/lang/String;ZI)Ljava/lang/String;
    .locals 1

    .line 296
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 297
    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 298
    invoke-static {v0, p0, p1, p2}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getExternalUrl(Ljava/lang/String;Ljava/lang/String;ZI)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p1

    .line 300
    invoke-virtual {p1}, Ljava/net/MalformedURLException;->printStackTrace()V

    return-object p0
.end method

.method public static getRealURL(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 248
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 249
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRealURL(Ljava/net/URL;)Ljava/net/URL;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception v0

    .line 252
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    return-object p0
.end method

.method public static getRealURL(Ljava/net/URL;)Ljava/net/URL;
    .locals 5

    .line 258
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    .line 259
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 260
    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 261
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 264
    :cond_0
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    .line 266
    :try_start_0
    new-instance v1, Ljava/net/URL;

    invoke-virtual {v0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/net/URL;->getPort()I

    move-result v0

    .line 267
    invoke-virtual {p0}, Ljava/net/URL;->getFile()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v2, v3, v0, v4}, Ljava/net/URL;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v1

    :catch_0
    move-exception v0

    .line 269
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    nop

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static declared-synchronized getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 2

    const-class v0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v0

    .line 111
    :try_start_0
    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 112
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-nez v1, :cond_0

    .line 114
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    .line 116
    :cond_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    monitor-exit v0

    throw p0
.end method

.method public static getServiceTypeFromID(Ljava/lang/String;)I
    .locals 10

    .line 349
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x0

    const/4 v9, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "audio_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v9, 0x9

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "photo_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v9, 0x8

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "audio_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v9, 0x7

    goto :goto_0

    :sswitch_3
    const-string v0, "https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v9, 0x6

    goto :goto_0

    :sswitch_4
    const-string v0, "dsm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v9, 0x5

    goto :goto_0

    :sswitch_5
    const-string v0, "photo_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v9, 0x4

    goto :goto_0

    :sswitch_6
    const-string v0, "webdavs_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v9, 0x3

    goto :goto_0

    :sswitch_7
    const-string v0, "webdav_http"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v9, 0x2

    goto :goto_0

    :sswitch_8
    const-string v0, "dsm_https"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v9, 0x1

    goto :goto_0

    :sswitch_9
    const-string v0, "cloudstation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v9, 0x0

    :goto_0
    packed-switch v9, :pswitch_data_0

    const/4 v1, 0x0

    goto :goto_1

    :pswitch_0
    const/4 v1, 0x1

    goto :goto_1

    :pswitch_1
    const/4 v1, 0x4

    goto :goto_1

    :pswitch_2
    const/4 v1, 0x2

    goto :goto_1

    :pswitch_3
    const/4 v1, 0x3

    goto :goto_1

    :pswitch_4
    const/4 v1, 0x6

    goto :goto_1

    :pswitch_5
    const/4 v1, 0x5

    :goto_1
    :pswitch_6
    return v1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x63d152a1 -> :sswitch_9
        -0x3d09d4d6 -> :sswitch_8
        -0x388b333e -> :sswitch_7
        -0x30935546 -> :sswitch_6
        -0x1e466d8b -> :sswitch_5
        0x185be -> :sswitch_4
        0x5f008eb -> :sswitch_3
        0x2e2f4f42 -> :sswitch_2
        0x5578bc9e -> :sswitch_1
        0x5c541b51 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_2
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getUseHolePunch()Z
    .locals 3

    .line 242
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "hole_punch_record"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "use_hole_punch"

    .line 243
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static hasPrefsFile(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    .line 438
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p0

    const-string v1, "shared_prefs"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 439
    new-instance p0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".xml"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 440
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method public static isQuickConnectId(Ljava/lang/String;)Z
    .locals 1

    .line 41
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    const/16 v0, 0x3a

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static isRegionCn(Ljava/lang/String;)Z
    .locals 4

    .line 424
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    const-string v0, "cn"

    .line 427
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, "\\d"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public static isValidPingPong(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;)Z
    .locals 4

    if-eqz p1, :cond_1

    .line 385
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;->isSuccess()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 386
    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 387
    sget-object p0, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->TAG:Ljava/lang/String;

    const-string p1, "serverId2 is empty"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x1

    return p0

    .line 392
    :cond_0
    invoke-static {p0}, Lcom/synology/sylib/util/HashUtils;->getMD5Hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 393
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/vos/PingPongVo;->getEzId()Ljava/lang/String;

    move-result-object p1

    .line 394
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "serverId2: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 395
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v2, "hash: "

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", ezid: "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 396
    invoke-static {v0, p1}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p0

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static newRelayRecord(Ljava/lang/String;Z)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 4

    .line 215
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 216
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "create a template relay record from "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    const-string p1, "https"

    goto :goto_0

    :cond_0
    const-string p1, "http"

    .line 219
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 221
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayInfoUtil;->getRelayInfo(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayInfo;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 226
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->getServiceIds()[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayInfo;->getPingPongPaths()[Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, v0, p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->addRelayRecord(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    .line 227
    invoke-static {p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p0

    return-object p0

    .line 223
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "no valid relay record generated"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/RelayRecord;",
            ">;"
        }
    .end annotation

    .line 176
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "pref_relay_records"

    .line 178
    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->hasPrefsFile(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    .line 180
    :try_start_0
    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 181
    invoke-interface {v2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v4

    .line 182
    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 183
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 184
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 185
    invoke-static {v5}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->decode(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v5

    .line 186
    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 189
    :cond_0
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->clear()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 192
    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->deletePrefsFile(Landroid/content/Context;Ljava/lang/String;)Z

    .line 193
    throw v0

    .line 192
    :catch_0
    :goto_1
    invoke-static {p0, v1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->deletePrefsFile(Landroid/content/Context;Ljava/lang/String;)Z

    :cond_1
    const-string v1, "pref_relay_records2"

    .line 196
    invoke-virtual {p0, v1, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 197
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 198
    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    .line 199
    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 200
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 201
    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 202
    const-class v4, Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    invoke-virtual {v1, v2, v4}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :cond_2
    return-object v0
.end method

.method private static saveToSharedPreferences(Landroid/content/Context;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 2

    const-string v0, "pref_relay_records2"

    const/4 v1, 0x0

    .line 168
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 170
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v0

    .line 171
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    .line 172
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static saveUseHolePunch(Z)V
    .locals 3

    .line 237
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "hole_punch_record"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 238
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "use_hole_punch"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static declared-synchronized setRelayRecord(Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    .locals 5

    const-string v0, "[save relay record] serverId: "

    const-class v1, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;

    monitor-enter v1

    if-eqz p0, :cond_2

    .line 94
    :try_start_0
    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServerId()Ljava/lang/String;

    move-result-object v2

    .line 95
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 100
    sget-object v3, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    if-nez v3, :cond_0

    .line 101
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->restoreFromSharedPreferences(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v3

    sput-object v3, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    .line 103
    :cond_0
    sget-object v3, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->sRecordMap:Ljava/util/Map;

    invoke-interface {v3, v2, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 104
    sget-object v3, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->TAG:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", url: "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getRealURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 107
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->saveToSharedPreferences(Landroid/content/Context;Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 108
    monitor-exit v1

    return-void

    .line 96
    :cond_1
    :try_start_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "serverId is empty"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :catchall_0
    move-exception p0

    goto :goto_0

    .line 91
    :cond_2
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "record == null"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    monitor-exit v1

    throw p0
.end method
