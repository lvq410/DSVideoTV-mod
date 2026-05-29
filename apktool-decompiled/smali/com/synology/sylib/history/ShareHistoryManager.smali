.class public Lcom/synology/sylib/history/ShareHistoryManager;
.super Ljava/lang/Object;
.source "ShareHistoryManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;,
        Lcom/synology/sylib/history/ShareHistoryManager$SynoService;,
        Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;,
        Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;
    }
.end annotation


# static fields
.field public static final DSM_DEFAULT_HTTPS_PORT:I = 0x1389

.field public static final DSM_DEFAULT_HTTP_PORT:I = 0x1388

.field private static final KEYSTORE_ALIAS:Ljava/lang/String; = "sylib.history"

.field public static final PHOTO_DEFAULT_HTTPS_PORT:I = 0x1bb

.field public static final PHOTO_DEFAULT_HTTP_PORT:I = 0x50

.field private static final TAG:Ljava/lang/String; = "ShareHistoryManager"

.field public static final WEBDAV_DEFAULT_HTTPS_PORT:I = 0x138e

.field public static final WEBDAV_DEFAULT_HTTP_PORT:I = 0x138d

.field private static sInstance:Lcom/synology/sylib/history/ShareHistoryManager;

.field private static sKeyStoreInstance:Lcom/synology/sylib/security/KeyStoreHelper;


# instance fields
.field private mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

.field private mFilter:Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;

.field private mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

.field private mSynoAPP:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    .line 116
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 117
    iput-object p2, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    .line 118
    invoke-static {p1}, Lcom/synology/sylib/history/DistributeSyncStorage;->getInstance(Landroid/content/Context;)Lcom/synology/sylib/history/DistributeSyncStorage;

    move-result-object p2

    iput-object p2, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    .line 119
    new-instance p2, Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-direct {p2, p1}, Lcom/synology/sylib/history/AutoLoginSetting;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    .line 120
    new-instance p1, Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/synology/sylib/history/ShareHistoryManager$DefaultFilter;-><init>(Lcom/synology/sylib/history/ShareHistoryManager;Lcom/synology/sylib/history/ShareHistoryManager$1;)V

    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mFilter:Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;

    return-void
.end method

.method public static getInstance(Landroid/content/Context;Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager;
    .locals 1

    .line 110
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager;->sInstance:Lcom/synology/sylib/history/ShareHistoryManager;

    if-nez v0, :cond_0

    .line 111
    new-instance v0, Lcom/synology/sylib/history/ShareHistoryManager;

    invoke-direct {v0, p0, p1}, Lcom/synology/sylib/history/ShareHistoryManager;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v0, Lcom/synology/sylib/history/ShareHistoryManager;->sInstance:Lcom/synology/sylib/history/ShareHistoryManager;

    .line 113
    :cond_0
    sget-object p0, Lcom/synology/sylib/history/ShareHistoryManager;->sInstance:Lcom/synology/sylib/history/ShareHistoryManager;

    return-object p0
.end method

.method public static getKeyStore(Landroid/content/Context;)Lcom/synology/sylib/security/KeyStoreHelper;
    .locals 3

    .line 81
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager;->sKeyStoreInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    if-nez v0, :cond_1

    .line 82
    const-class v0, Lcom/synology/sylib/history/ShareHistoryManager;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-object v1, Lcom/synology/sylib/history/ShareHistoryManager;->sKeyStoreInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    if-nez v1, :cond_0

    .line 84
    new-instance v1, Lcom/synology/sylib/security/KeyStoreHelper;

    const-string v2, "sylib.history"

    invoke-direct {v1, p0, v2}, Lcom/synology/sylib/security/KeyStoreHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v1, Lcom/synology/sylib/history/ShareHistoryManager;->sKeyStoreInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    .line 86
    :cond_0
    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 88
    :cond_1
    :goto_0
    sget-object p0, Lcom/synology/sylib/history/ShareHistoryManager;->sKeyStoreInstance:Lcom/synology/sylib/security/KeyStoreHelper;

    return-object p0
.end method


# virtual methods
.method public deleteAllHistory()V
    .locals 1

    .line 205
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0}, Lcom/synology/sylib/history/AutoLoginSetting;->disableAutoLogin()V

    .line 206
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    invoke-interface {v0}, Lcom/synology/sylib/history/HistoryOperation;->deleteAllHistory()V

    return-void
.end method

.method public deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 1

    .line 199
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0, p1}, Lcom/synology/sylib/history/AutoLoginSetting;->disableAutoLoginIfNeed(Lcom/synology/sylib/history/HistoryRecord;)V

    .line 200
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    invoke-interface {v0, p1}, Lcom/synology/sylib/history/HistoryOperation;->deleteHistory(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void
.end method

.method public disableAutoLogin()V
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0}, Lcom/synology/sylib/history/AutoLoginSetting;->disableAutoLogin()V

    return-void
.end method

.method public getAllHistory()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    .line 175
    invoke-virtual {p0, v0}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory(Z)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public getAllHistory(Z)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z)",
            "Ljava/util/List<",
            "Lcom/synology/sylib/history/HistoryRecord;",
            ">;"
        }
    .end annotation

    .line 179
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/synology/sylib/history/HistoryOperation;->getAllHistory(Ljava/lang/String;Z)Ljava/util/List;

    move-result-object p1

    .line 180
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mFilter:Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;

    if-eqz v0, :cond_0

    .line 181
    invoke-interface {v0, p1}, Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;->filterHistory(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method public getLatestLoginFullInfo()Lcom/synology/sylib/history/HistoryRecord;
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-interface {v0, v1}, Lcom/synology/sylib/history/HistoryOperation;->getLatestLoginFullInfo(Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v0

    return-object v0
.end method

.method public getLoginInfo(Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;)V
    .locals 5

    if-nez p1, :cond_0

    return-void

    .line 136
    :cond_0
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-static {v0}, Lcom/synology/sylib/history/SynoApplication;->needLatestFullInfo(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 138
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0}, Lcom/synology/sylib/history/AutoLoginSetting;->getDummyAutoLoginRecord()Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v0

    .line 139
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 140
    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v2, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v3

    .line 141
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 140
    invoke-interface {v1, v2, v3, v4, v0}, Lcom/synology/sylib/history/HistoryOperation;->getHistory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 143
    invoke-interface {p1, v0}, Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;->onGetAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void

    .line 147
    :cond_1
    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryManager;->getLatestLoginFullInfo()Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;->onGetLatestLoginFullInfo(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void

    .line 151
    :cond_2
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0}, Lcom/synology/sylib/history/AutoLoginSetting;->isAutoLogin()Z

    move-result v0

    .line 152
    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v1}, Lcom/synology/sylib/history/AutoLoginSetting;->getDummyAutoLoginRecord()Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v1

    if-eqz v0, :cond_4

    .line 154
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 155
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v2, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v3

    .line 156
    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 155
    invoke-interface {v0, v2, v3, v4, v1}, Lcom/synology/sylib/history/HistoryOperation;->getHistory(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/synology/sylib/history/HistoryRecord;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 157
    invoke-virtual {v0}, Lcom/synology/sylib/history/HistoryRecord;->getPassword()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 158
    invoke-interface {p1, v0}, Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;->onGetAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void

    .line 162
    :cond_3
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0}, Lcom/synology/sylib/history/AutoLoginSetting;->disableAutoLogin()V

    .line 165
    :cond_4
    invoke-virtual {p0}, Lcom/synology/sylib/history/ShareHistoryManager;->getAllHistory()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 166
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-lez v1, :cond_5

    const/4 v1, 0x0

    .line 167
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/synology/sylib/history/HistoryRecord;

    invoke-interface {p1, v0}, Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;->onGetLatestLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V

    return-void

    .line 171
    :cond_5
    invoke-interface {p1}, Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;->onQueryLoginInfoFail()V

    return-void
.end method

.method public queryHistoryFromOtherApp(Lcom/synology/sylib/history/HistoryQueryListener;)V
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-interface {v0, v1, p1}, Lcom/synology/sylib/history/HistoryOperation;->queryHistoryFromOtherApp(Ljava/lang/String;Lcom/synology/sylib/history/HistoryQueryListener;)V

    return-void
.end method

.method public saveLoginInfo(Lcom/synology/sylib/history/HistoryRecord;Z)V
    .locals 2

    .line 193
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mAutoLoginSetting:Lcom/synology/sylib/history/AutoLoginSetting;

    invoke-virtual {v0, p1, p2}, Lcom/synology/sylib/history/AutoLoginSetting;->saveAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;Z)V

    .line 194
    iget-object v0, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mHistoryOperationImpl:Lcom/synology/sylib/history/HistoryOperation;

    iget-object v1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mSynoAPP:Ljava/lang/String;

    invoke-interface {v0, v1, p1, p2}, Lcom/synology/sylib/history/HistoryOperation;->saveLoginInfo(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V

    return-void
.end method

.method public setHistoryFilter(Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;)V
    .locals 0

    .line 124
    iput-object p1, p0, Lcom/synology/sylib/history/ShareHistoryManager;->mFilter:Lcom/synology/sylib/history/ShareHistoryManager$HistoryFilter;

    return-void
.end method
