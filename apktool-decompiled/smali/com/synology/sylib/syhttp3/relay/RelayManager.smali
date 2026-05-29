.class public Lcom/synology/sylib/syhttp3/relay/RelayManager;
.super Ljava/lang/Object;
.source "RelayManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;,
        Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String; = "RelayManager"

.field public static final UPDATE_RELAY_ACTION:Ljava/lang/String; = "com.synology.sylib.syhttp3.UPDATE_RELAY"

.field private static sInstance:Lcom/synology/sylib/syhttp3/relay/RelayManager;


# instance fields
.field private mSubjectPunchIdleTimeout:Lio/reactivex/subjects/PublishSubject;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lio/reactivex/subjects/PublishSubject<",
            "Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;",
            ">;"
        }
    .end annotation
.end field

.field private mUseHolePunch:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 49
    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mUseHolePunch:Ljava/lang/Boolean;

    .line 50
    invoke-static {}, Lio/reactivex/subjects/PublishSubject;->create()Lio/reactivex/subjects/PublishSubject;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mSubjectPunchIdleTimeout:Lio/reactivex/subjects/PublishSubject;

    return-void
.end method

.method private fetchDSMInfo(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    .line 243
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 246
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 249
    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 253
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;-><init>()V

    .line 254
    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->setRelayServers(Ljava/util/List;)V

    .line 255
    invoke-virtual {v0, p2}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->setServerId(Ljava/lang/String;)V

    .line 256
    invoke-virtual {v0, p3}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->setServiceId(Ljava/lang/String;)V

    .line 257
    invoke-virtual {v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiDSM;->call()Landroid/util/Pair;

    move-result-object p1

    return-object p1

    .line 250
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serviceId is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 247
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "serverId is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 244
    :cond_2
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "relayServers is empty"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private fetchRelayOrEnv(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    .line 178
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v4

    .line 179
    new-instance v5, Ljava/util/concurrent/ExecutorCompletionService;

    invoke-direct {v5, v4}, Ljava/util/concurrent/ExecutorCompletionService;-><init>(Ljava/util/concurrent/Executor;)V

    .line 181
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 182
    new-instance v6, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;

    new-instance v7, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    const/4 v8, 0x0

    invoke-direct {v7, v2, v3, v8}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-direct {v6, v1, v7}, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayManager;Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;)V

    .line 184
    invoke-direct/range {p0 .. p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->isDeviceInChina(Landroid/content/Context;)Z

    move-result v7

    const/4 v9, 0x1

    if-eqz v7, :cond_0

    .line 185
    new-instance v7, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;

    new-instance v10, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    invoke-direct {v10, v2, v3, v9}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-direct {v7, v1, v10}, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;-><init>(Lcom/synology/sylib/syhttp3/relay/RelayManager;Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;)V

    .line 186
    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 189
    :cond_0
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 193
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v10, 0x0

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;

    .line 194
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Send query to "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;->access$000(Lcom/synology/sylib/syhttp3/relay/RelayManager$CallRelayServersTask;)Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;

    move-result-object v12

    invoke-virtual {v12}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRelayServers;->isCallChinaSite()Z

    move-result v12

    const-string v13, "CN"

    const-string v14, "WW"

    if-eqz v12, :cond_2

    move-object v12, v13

    goto :goto_1

    :cond_2
    move-object v12, v14

    :goto_1
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " site"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    .line 195
    invoke-interface {v5, v0}, Ljava/util/concurrent/CompletionService;->submit(Ljava/util/concurrent/Callable;)Ljava/util/concurrent/Future;

    .line 198
    :try_start_0
    invoke-interface {v5}, Ljava/util/concurrent/CompletionService;->take()Ljava/util/concurrent/Future;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_0 .. :try_end_0} :catch_0

    .line 205
    iget-object v11, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    if-eqz v11, :cond_7

    .line 206
    iget-object v10, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    invoke-virtual {v10}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v10

    .line 208
    iget-object v11, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    instance-of v11, v11, Lcom/synology/sylib/syhttp3/relay/RelayException;

    if-eqz v11, :cond_3

    .line 209
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "RelayException ["

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    check-cast v11, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-virtual {v11}, Lcom/synology/sylib/syhttp3/relay/RelayException;->getErrno()I

    move-result v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "] with ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ")"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    goto :goto_2

    :cond_3
    if-nez v10, :cond_4

    .line 212
    iget-object v10, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    invoke-virtual {v10}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v10

    :cond_4
    const/4 v11, 0x0

    .line 214
    :goto_2
    sget-object v12, Lcom/synology/sylib/syhttp3/relay/RelayManager;->TAG:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v7, "Exception for "

    invoke-direct {v15, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v7, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->isChina:Z

    if-eqz v7, :cond_5

    goto :goto_3

    :cond_5
    move-object v13, v14

    :goto_3
    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " site : "

    invoke-virtual {v15, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 215
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "Fail with exception : "

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    if-nez v11, :cond_6

    .line 219
    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    move-object v10, v0

    goto/16 :goto_0

    .line 217
    :cond_6
    iget-object v0, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    check-cast v0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    throw v0

    .line 220
    :cond_7
    iget-object v7, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->dsmInfo:Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    if-eqz v7, :cond_1

    .line 221
    iget-object v7, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->dsmInfo:Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    .line 222
    invoke-direct/range {p0 .. p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-boolean v3, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->isChina:Z

    invoke-static {v2, v3}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->setUseChinaSite(Landroid/content/Context;Z)V

    .line 223
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Success with "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-boolean v0, v0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->isChina:Z

    if-eqz v0, :cond_8

    goto :goto_4

    :cond_8
    move-object v13, v14

    :goto_4
    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    goto :goto_6

    :catch_0
    move-exception v0

    goto :goto_5

    :catch_1
    move-exception v0

    .line 200
    :goto_5
    sget-object v7, Lcom/synology/sylib/syhttp3/relay/RelayManager;->TAG:Ljava/lang/String;

    const-string v11, "Get ApiTask result fail"

    invoke-static {v7, v11, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 201
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "Request fail : "

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    goto/16 :goto_0

    :cond_9
    const/4 v7, 0x0

    .line 227
    :goto_6
    invoke-interface {v4}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    if-nez v7, :cond_c

    .line 230
    instance-of v0, v10, Ljava/lang/RuntimeException;

    if-nez v0, :cond_b

    .line 232
    instance-of v0, v10, Ljava/io/IOException;

    if-eqz v0, :cond_a

    .line 233
    check-cast v10, Ljava/io/IOException;

    throw v10

    .line 235
    :cond_a
    new-instance v0, Ljava/io/IOException;

    const-string v2, "response DSMInfo == null"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 231
    :cond_b
    check-cast v10, Ljava/lang/RuntimeException;

    throw v10

    :cond_c
    return-object v7
.end method

.method private getContext()Landroid/content/Context;
    .locals 1

    .line 326
    invoke-static {}, Lcom/synology/sylib/syhttp3/SyHttpClient;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method public static getInstance()Lcom/synology/sylib/syhttp3/relay/RelayManager;
    .locals 2

    .line 53
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    if-nez v0, :cond_1

    .line 54
    const-class v0, Lcom/synology/sylib/syhttp3/relay/RelayManager;

    monitor-enter v0

    .line 55
    :try_start_0
    sget-object v1, Lcom/synology/sylib/syhttp3/relay/RelayManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    if-nez v1, :cond_0

    .line 56
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-direct {v1}, Lcom/synology/sylib/syhttp3/relay/RelayManager;-><init>()V

    sput-object v1, Lcom/synology/sylib/syhttp3/relay/RelayManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    .line 58
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1

    .line 60
    :cond_1
    :goto_0
    sget-object v0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->sInstance:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    return-object v0
.end method

.method private modifyRecord(Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 0

    .line 71
    invoke-virtual {p1, p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setServerId2(Ljava/lang/String;)V

    .line 72
    invoke-virtual {p1, p4}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setRealPingPongPath(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p1, p5}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setRelayRegion(Ljava/lang/String;)V

    .line 74
    invoke-virtual {p1, p6}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setControlHost(Ljava/lang/String;)V

    .line 76
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getURL()Ljava/net/URL;

    move-result-object p3

    invoke-virtual {p1, p3}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setRealURL(Ljava/net/URL;)V

    .line 77
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->setConnectivity(I)V

    .line 78
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->setRelayRecord(Lcom/synology/sylib/syhttp3/relay/RelayRecord;)V

    return-object p1
.end method

.method private ping(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 262
    invoke-virtual {p2}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId()Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-direct/range {p0 .. p5}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->pingDSM(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v1

    const-string v2, ", connectivity: "

    if-eqz v1, :cond_0

    .line 266
    sget-object p1, Lcom/synology/sylib/syhttp3/relay/RelayManager;->TAG:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "[success] direct ping: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getRealURL()Ljava/net/URL;

    move-result-object p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result p3

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 266
    invoke-static {p1, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object v1

    .line 271
    :cond_0
    invoke-virtual {p3}, Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;->hasRelayInfo()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 273
    invoke-direct/range {p0 .. p5}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->pingTunnel(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 276
    sget-object p2, Lcom/synology/sylib/syhttp3/relay/RelayManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "[success] tunnel ping: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getRealURL()Ljava/net/URL;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 277
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 276
    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 283
    :cond_1
    invoke-direct {p0, p6, v0, p4}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->requestTunnel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 286
    sget-object p2, Lcom/synology/sylib/syhttp3/relay/RelayManager;->TAG:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "[success] tunnel request: "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getRealURL()Ljava/net/URL;

    move-result-object p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    invoke-virtual {p1}, Lcom/synology/sylib/syhttp3/relay/RelayResult;->getConnectivity()I

    move-result p4

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    .line 286
    invoke-static {p2, p3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method private pingDSM(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 9

    .line 299
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 300
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->isUseChinaSite(Landroid/content/Context;)Z

    move-result v0

    move v7, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v7, 0x0

    .line 303
    :goto_0
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;

    invoke-virtual {p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getUseHolePunch()Z

    move-result v6

    iget-object v8, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mSubjectPunchIdleTimeout:Lio/reactivex/subjects/PublishSubject;

    move-object v1, v0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v1 .. v8}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;-><init>(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;ZILio/reactivex/Observer;)V

    .line 305
    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingDSM;->call(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1

    return-object p1
.end method

.method private pingTunnel(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 1

    .line 311
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;

    invoke-direct {v0, p2, p3, p4, p5}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;-><init>(Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;)V

    .line 312
    invoke-virtual {v0, p1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiPingTunnel;->call(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1

    return-object p1
.end method

.method private requestTunnel(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 316
    invoke-direct {p0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 318
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;

    move-result-object v0

    .line 320
    new-instance v1, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;

    invoke-direct {v1, p1, p2, p3, v0}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 322
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/apis/ApiRequestTunnel;->call()Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public fetchRealURL(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 83
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;

    invoke-direct {v0}, Lcom/synology/sylib/syhttp3/relay/ping/DefaultServicePingBuilder;-><init>()V

    invoke-virtual {p0, p1, v0}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->fetchRealURL(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object p1

    return-object p1
.end method

.method public fetchRealURL(Ljava/lang/String;Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;
    .locals 16
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v8, p0

    move-object/from16 v9, p1

    .line 87
    invoke-static/range {p1 .. p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 91
    invoke-static/range {p1 .. p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getRelayRecord(Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v10

    if-eqz v10, :cond_9

    .line 96
    invoke-virtual {v10}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getServiceIds()[Ljava/lang/String;

    move-result-object v11

    .line 97
    invoke-virtual {v10}, Lcom/synology/sylib/syhttp3/relay/RelayRecord;->getPingPongPaths()[Ljava/lang/String;

    move-result-object v12

    const/4 v0, 0x0

    const/4 v0, 0x0

    const/4 v14, 0x0

    .line 101
    :goto_0
    array-length v1, v11

    if-ge v14, v1, :cond_7

    .line 102
    aget-object v5, v11, v14

    .line 103
    aget-object v0, v12, v14

    .line 110
    :try_start_0
    invoke-direct {v8, v9, v5}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->fetchRelayOrEnv(Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    move-result-object v1
    :try_end_0
    .catch Lcom/synology/sylib/syhttp3/relay/RelayException; {:try_start_0 .. :try_end_0} :catch_0

    .line 116
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getRelayServers()Ljava/util/List;

    move-result-object v2

    const/16 v3, 0x64

    if-eqz v2, :cond_2

    .line 117
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lez v4, :cond_2

    .line 119
    invoke-direct {v8, v2, v9, v5}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->fetchDSMInfo(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Landroid/util/Pair;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 120
    iget-object v2, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    if-nez v2, :cond_0

    goto :goto_1

    .line 124
    :cond_0
    iget-object v2, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    .line 125
    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    goto :goto_2

    .line 121
    :cond_1
    :goto_1
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-direct {v0, v3}, Lcom/synology/sylib/syhttp3/relay/RelayException;-><init>(I)V

    goto/16 :goto_4

    .line 126
    :cond_2
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getServerInfo()Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v2

    if-eqz v2, :cond_6

    .line 127
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getEnvInfo()Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    move-result-object v2

    if-nez v2, :cond_3

    .line 129
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-direct {v0, v3}, Lcom/synology/sylib/syhttp3/relay/RelayException;-><init>(I)V

    goto/16 :goto_4

    .line 132
    :cond_3
    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->getControlHost()Ljava/lang/String;

    move-result-object v2

    :goto_2
    move-object v7, v2

    .line 137
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getServerInfo()Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;

    move-result-object v15

    .line 138
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getServiceInfo()Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;

    move-result-object v4

    .line 141
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getEnvInfo()Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    move-result-object v2

    if-eqz v2, :cond_4

    .line 142
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getEnvInfo()Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->getRelayRegion()Ljava/lang/String;

    move-result-object v2

    .line 143
    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;->getEnvInfo()Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;

    move-result-object v1

    invoke-virtual {v1}, Lcom/synology/sylib/syhttp3/relay/models/EnvInfo;->getControlHost()Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    move-object v6, v2

    goto :goto_3

    :cond_4
    const/4 v3, 0x0

    const/4 v6, 0x0

    :goto_3
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    move-object v13, v3

    move-object v3, v15

    move-object v8, v6

    move-object v6, v0

    .line 147
    invoke-direct/range {v1 .. v7}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->ping(Lcom/synology/sylib/syhttp3/relay/ping/ServicePingBuilder;Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;Lcom/synology/sylib/syhttp3/relay/models/ServiceInfo;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayResult;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 150
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Region : "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " , control host : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/synology/sylib/syhttp3/util/QuickConnectUtil;->log(Ljava/lang/String;)V

    .line 151
    invoke-virtual {v15}, Lcom/synology/sylib/syhttp3/relay/models/ServerInfo;->getServerId2()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v1, p0

    move-object v2, v10

    move-object v5, v0

    move-object v6, v8

    move-object v7, v13

    invoke-direct/range {v1 .. v7}, Lcom/synology/sylib/syhttp3/relay/RelayManager;->modifyRecord(Lcom/synology/sylib/syhttp3/relay/RelayRecord;Lcom/synology/sylib/syhttp3/relay/RelayResult;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/syhttp3/relay/RelayRecord;

    move-result-object v0

    return-object v0

    .line 155
    :cond_5
    new-instance v0, Ljava/io/IOException;

    const-string v1, "no successful ping pong"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_4

    .line 134
    :cond_6
    new-instance v0, Lcom/synology/sylib/syhttp3/relay/RelayException;

    invoke-direct {v0, v3}, Lcom/synology/sylib/syhttp3/relay/RelayException;-><init>(I)V

    throw v0

    :catch_0
    move-exception v0

    :goto_4
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v8, p0

    goto/16 :goto_0

    :cond_7
    if-nez v0, :cond_8

    const/4 v1, 0x0

    return-object v1

    .line 159
    :cond_8
    throw v0

    .line 93
    :cond_9
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "record == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_a
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "invalid serverId: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method getObservablePunchIdleTimeout()Lio/reactivex/Observable;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lio/reactivex/Observable<",
            "Lcom/synology/sylib/syhttp3/relay/models/PunchIdleTimeoutInfo;",
            ">;"
        }
    .end annotation

    .line 64
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mSubjectPunchIdleTimeout:Lio/reactivex/subjects/PublishSubject;

    return-object v0
.end method

.method public getUseHolePunch()Z
    .locals 1

    .line 170
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mUseHolePunch:Ljava/lang/Boolean;

    if-nez v0, :cond_0

    .line 171
    invoke-static {}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->getUseHolePunch()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mUseHolePunch:Ljava/lang/Boolean;

    .line 173
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mUseHolePunch:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public setUseHolePunch(Z)V
    .locals 1

    .line 165
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager;->mUseHolePunch:Ljava/lang/Boolean;

    .line 166
    invoke-static {p1}, Lcom/synology/sylib/syhttp3/relay/utils/RelayUtil;->saveUseHolePunch(Z)V

    return-void
.end method
