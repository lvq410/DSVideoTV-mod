.class public Lcom/synology/sylib/history/DistributeSyncStorage;
.super Ljava/lang/Object;
.source "DistributeSyncStorage.java"

# interfaces
.implements Lcom/synology/sylib/history/HistoryOperation;
.implements Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;


# static fields
.field private static final KEY_HISTORY:Ljava/lang/String; = "key_history"

.field private static final KEY_VERSION:Ljava/lang/String; = "key_version"

.field private static final PREF_NAME:Ljava/lang/String; = "share_login_history.pref"

.field private static final VERSION:I = 0x2

.field private static sInstance:Lcom/synology/sylib/history/DistributeSyncStorage;


# instance fields
.field private mApp:Ljava/lang/String;

.field private mContext:Landroid/content/Context;

.field private mHistoryQueryListener:Lcom/synology/sylib/history/HistoryQueryListener;

.field private mPref:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 46
    iput-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    const-string v0, "share_login_history.pref"

    const/4 v1, 0x0

    .line 47
    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    .line 48
    const-class p1, Lcom/synology/sylib/history/DistributeSyncStorage;

    monitor-enter p1

    .line 49
    :try_start_0
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->migrateVersion()V

    .line 50
    monitor-exit p1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public static getInstance(Landroid/content/Context;)Lcom/synology/sylib/history/DistributeSyncStorage;
    .locals 1

    .line 34
    sget-object v0, Lcom/synology/sylib/history/DistributeSyncStorage;->sInstance:Lcom/synology/sylib/history/DistributeSyncStorage;

    if-nez v0, :cond_0

    .line 35
    new-instance v0, Lcom/synology/sylib/history/DistributeSyncStorage;

    invoke-direct {v0, p0}, Lcom/synology/sylib/history/DistributeSyncStorage;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/synology/sylib/history/DistributeSyncStorage;->sInstance:Lcom/synology/sylib/history/DistributeSyncStorage;

    .line 37
    :cond_0
    sget-object p0, Lcom/synology/sylib/history/DistributeSyncStorage;->sInstance:Lcom/synology/sylib/history/DistributeSyncStorage;

    return-object p0
.end method

.method public static migratePreferences(Landroid/content/Context;)V
    .locals 1

    .line 41
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 42
    :goto_0
    invoke-static {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->getInstance(Landroid/content/Context;)Lcom/synology/sylib/history/DistributeSyncStorage;

    return-void
.end method

.method private migrateVersion()V
    .locals 4

    .line 54
    iget-object v0, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "key_version"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    const/4 v3, 0x2

    if-ge v0, v3, :cond_2

    if-eqz v0, :cond_1

    const/4 v3, 0x1

    if-eq v0, v3, :cond_0

    goto :goto_1

    .line 61
    :cond_0
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->migrateVersion_1_to_2()V

    goto :goto_1

    .line 58
    :cond_1
    invoke-direct {p0, v2}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference(Z)Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/synology/sylib/history/DistributeSyncStorage;->saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V

    .line 64
    :goto_1
    iget-object v3, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    add-int/lit8 v0, v0, 0x1

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method private migrateVersion_1_to_2()V
    .locals 6

    const/4 v0, 0x0

    .line 235
    invoke-direct {p0, v0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference(Z)Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 236
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistories()Ljava/util/List;

    move-result-object v1

    .line 237
    iget-object v2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/synology/sylib/history/ShareHistoryManager;->getKeyStore(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;

    move-result-object v2

    .line 238
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 240
    :try_start_0
    invoke-virtual {v3}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getExtraData()Lcom/synology/sylib/history/HistoryExtraData;

    move-result-object v3

    invoke-virtual {v3}, Lcom/synology/sylib/history/HistoryExtraData;->listAppLoginData()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;

    .line 241
    invoke-virtual {v4}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->getSession()Ljava/lang/String;

    move-result-object v5

    .line 242
    invoke-virtual {v2, v5}, Lcom/synology/sylib/security/KeyStoreHelper;->encrypt(Ljava/lang/String;)Lcom/synology/sylib/security/data/CipherData;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 244
    invoke-virtual {v5}, Lcom/synology/sylib/security/data/CipherData;->getEncoded()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->setSession(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    goto :goto_0

    .line 250
    :cond_2
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, v0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 251
    iget-object v1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "key_history"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;
    .locals 1

    const/4 v0, 0x1

    .line 69
    invoke-direct {p0, v0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference(Z)Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    return-object v0
.end method

.method private readFromPreference(Z)Lcom/synology/sylib/history/ShareHistoryVo;
    .locals 4

    .line 74
    iget-object v0, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    const-string v1, "key_history"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 76
    :try_start_0
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    const-class v3, Lcom/synology/sylib/history/ShareHistoryVo;

    invoke-virtual {v1, v0, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/ShareHistoryVo;
    :try_end_0
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz p1, :cond_0

    .line 78
    :try_start_1
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v0, p1}, Lcom/synology/sylib/history/ShareHistoryVo;->decryptSensitiveData(Landroid/content/Context;)V
    :try_end_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    move-object v2, v0

    goto :goto_0

    :catch_1
    move-exception p1

    .line 81
    :goto_0
    invoke-virtual {p1}, Lcom/google/gson/JsonSyntaxException;->printStackTrace()V

    move-object v0, v2

    :cond_0
    :goto_1
    if-nez v0, :cond_1

    .line 84
    new-instance v0, Lcom/synology/sylib/history/ShareHistoryVo;

    invoke-direct {v0}, Lcom/synology/sylib/history/ShareHistoryVo;-><init>()V

    :cond_1
    return-object v0
.end method

.method private saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V
    .locals 2

    .line 90
    iget-object v0, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p1, v0}, Lcom/synology/sylib/history/ShareHistoryVo;->encryptSensitiveData(Landroid/content/Context;)V

    .line 91
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v0, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    .line 92
    iget-object v0, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "key_history"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public deleteAllHistory()V
    .locals 3

    .line 154
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.synology.history.DELETE_ALL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 155
    iget-object v1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    const-string v2, "com.synology.PERMISSION_HISTORY_DATA"

    invoke-virtual {v1, v0, v2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 2

    .line 147
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.synology.history.DELETE_ONE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 148
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.synology.history.HISTORY_RECORD"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 149
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    const-string v1, "com.synology.PERMISSION_HISTORY_DATA"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public getAllHistory(Ljava/lang/String;Z)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;"
        }
    .end annotation

    .line 107
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 108
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 109
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistories()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 111
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 112
    invoke-static {p1, v2, p2}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->convertToHistoryRecord(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v2

    .line 113
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public getHistory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;
    .locals 1

    .line 97
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 98
    invoke-virtual {v0, p2, p3, p4}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistoryData(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 100
    invoke-static {p1, p2}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->convertToHistoryRecord(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public getLatestLoginFullInfo(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;
    .locals 2

    .line 121
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 122
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 123
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistories()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 124
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_0

    const/4 v1, 0x0

    .line 125
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 126
    invoke-static {p1, v0}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;->getLatestLoginFullInfo(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object p1

    return-object p1

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public onReceiveAddOrUpdate(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
    .locals 2

    .line 189
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 190
    new-instance v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    invoke-direct {v1, p1, p2, p3}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;-><init>(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V

    .line 191
    invoke-virtual {v0, p1, v1, p3}, Lcom/synology/sylib/history/ShareHistoryVo;->addOrUpdateHistoryData(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)V

    .line 192
    invoke-direct {p0, v0}, Lcom/synology/sylib/history/DistributeSyncStorage;->saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V

    return-void
.end method

.method public onReceiveDeleteAll()V
    .locals 1

    .line 205
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 206
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->clear()V

    .line 207
    invoke-direct {p0, v0}, Lcom/synology/sylib/history/DistributeSyncStorage;->saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V

    return-void
.end method

.method public onReceiveDeleteOne(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 2

    .line 197
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 198
    new-instance v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    invoke-direct {v1, p1}, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;-><init>(Lcom/synology/sylib/history/HistoryRecord;)V

    .line 199
    invoke-virtual {v0, v1}, Lcom/synology/sylib/history/ShareHistoryVo;->deleteHistoryData(Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;)V

    .line 200
    invoke-direct {p0, v0}, Lcom/synology/sylib/history/DistributeSyncStorage;->saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V

    return-void
.end method

.method public onReceiveRequestAll(Ljava/lang/String;)V
    .locals 2

    .line 212
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.synology.history.SEND_ALL"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 213
    invoke-virtual {v0, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 214
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object p1

    .line 215
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {v1, p1}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "com.synology.history.ALL_REOCRD"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 216
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    const-string v1, "com.synology.PERMISSION_HISTORY_DATA"

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method public onReceiveSendAll(Lcom/synology/sylib/history/ShareHistoryVo;)V
    .locals 4

    .line 221
    invoke-direct {p0}, Lcom/synology/sylib/history/DistributeSyncStorage;->readFromPreference()Lcom/synology/sylib/history/ShareHistoryVo;

    move-result-object v0

    .line 222
    iget-object v1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mApp:Ljava/lang/String;

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistories()Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 223
    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryVo;->getShareHistories()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;

    .line 224
    iget-object v2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mApp:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-virtual {p1, v2, v1, v3}, Lcom/synology/sylib/history/ShareHistoryVo;->addOrUpdateHistoryData(Ljava/lang/String;Lcom/synology/sylib/history/ShareHistoryVo$ShareHistoryData;Z)V

    goto :goto_0

    .line 227
    :cond_0
    invoke-direct {p0, p1}, Lcom/synology/sylib/history/DistributeSyncStorage;->saveToPreference(Lcom/synology/sylib/history/ShareHistoryVo;)V

    .line 228
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mHistoryQueryListener:Lcom/synology/sylib/history/HistoryQueryListener;

    if-eqz p1, :cond_1

    .line 229
    invoke-interface {p1}, Lcom/synology/sylib/history/HistoryQueryListener;->onHistoryQueryComplete()V

    :cond_1
    return-void
.end method

.method public queryHistoryFromOtherApp(Ljava/lang/String;Lcom/synology/sylib/history/HistoryQueryListener;)V
    .locals 7

    .line 160
    iput-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mApp:Ljava/lang/String;

    .line 161
    iput-object p2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mHistoryQueryListener:Lcom/synology/sylib/history/HistoryQueryListener;

    .line 163
    new-instance p1, Landroid/content/Intent;

    const-string p2, "com.synology.history.REQUEST_ALL"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 164
    iget-object p2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    const/4 v0, 0x0

    .line 165
    invoke-virtual {p2, p1, v0}, Landroid/content/pm/PackageManager;->queryBroadcastReceivers(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 167
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    if-lez v2, :cond_2

    .line 168
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/pm/ResolveInfo;

    .line 169
    iget-object v2, v2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v2, v2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    const-string v3, "com.synology.PERMISSION_HISTORY_DATA"

    .line 170
    invoke-virtual {p2, v3, v2}, Landroid/content/pm/PackageManager;->checkPermission(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    const/4 v5, 0x1

    if-nez v4, :cond_1

    const/4 v4, 0x1

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    .line 171
    :goto_0
    iget-object v6, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    if-eqz v4, :cond_0

    .line 172
    invoke-virtual {p1, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 173
    iget-object p2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    const-string v0, "com.synology.history.source_package"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 174
    iget-object p2, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    invoke-virtual {p2, p1, v3}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    const/4 v0, 0x1

    :cond_2
    if-nez v0, :cond_3

    .line 181
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mHistoryQueryListener:Lcom/synology/sylib/history/HistoryQueryListener;

    if-eqz p1, :cond_3

    .line 182
    invoke-interface {p1}, Lcom/synology/sylib/history/HistoryQueryListener;->onHistoryQueryComplete()V

    :cond_3
    return-void
.end method

.method public saveLoginInfo(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
    .locals 2

    .line 136
    invoke-virtual {p0, p1, p2, p3}, Lcom/synology/sylib/history/DistributeSyncStorage;->onReceiveAddOrUpdate(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V

    .line 138
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.synology.history.ADD_OR_UPDATE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "com.synology.history.SYNO_APP"

    .line 139
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 140
    new-instance p1, Lcom/google/gson/Gson;

    invoke-direct {p1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p1, p2}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "com.synology.history.HISTORY_RECORD"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "com.synology.history.AUTO_LOGIN"

    .line 141
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 142
    iget-object p1, p0, Lcom/synology/sylib/history/DistributeSyncStorage;->mContext:Landroid/content/Context;

    const-string p2, "com.synology.PERMISSION_HISTORY_DATA"

    invoke-virtual {p1, v0, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method
