.class public Lcom/synology/sylib/history/HistoryRecord;
.super Ljava/lang/Object;
.source "HistoryRecord.java"


# instance fields
.field private mAccount:Ljava/lang/String;

.field private mAddress:Ljava/lang/String;

.field private mHttpPort:I

.field private mHttpsPort:I

.field private mIsHttps:Z

.field private mPassword:Ljava/lang/String;

.field private mPath:Ljava/lang/String;

.field private mService:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

.field private mSession:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 10

    .line 19
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    invoke-virtual {v0}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpPort()I

    move-result v5

    const-string v6, ""

    const/4 v7, 0x0

    sget-object v8, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v9, ""

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v1 .. v9}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryRecord;->setAddress(Ljava/lang/String;)V

    .line 57
    invoke-virtual {p0, p2}, Lcom/synology/sylib/history/HistoryRecord;->setAccount(Ljava/lang/String;)V

    .line 58
    invoke-virtual {p0, p3}, Lcom/synology/sylib/history/HistoryRecord;->setPath(Ljava/lang/String;)V

    .line 59
    invoke-virtual {p0, p4}, Lcom/synology/sylib/history/HistoryRecord;->setHttpPort(I)V

    .line 60
    invoke-virtual {p0, p5}, Lcom/synology/sylib/history/HistoryRecord;->setHttpsPort(I)V

    .line 61
    invoke-virtual {p0, p6}, Lcom/synology/sylib/history/HistoryRecord;->setPassword(Ljava/lang/String;)V

    .line 62
    invoke-virtual {p0, p7}, Lcom/synology/sylib/history/HistoryRecord;->setHttps(Z)V

    .line 63
    invoke-virtual {p0, p8}, Lcom/synology/sylib/history/HistoryRecord;->setService(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)V

    .line 64
    invoke-virtual {p0, p9}, Lcom/synology/sylib/history/HistoryRecord;->setSession(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Z)V
    .locals 9

    .line 24
    sget-object v7, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    const-string v8, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v8}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;)V
    .locals 9

    const-string v8, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move-object/from16 v7, p7

    .line 34
    invoke-direct/range {v0 .. v8}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p6, :cond_0

    .line 39
    invoke-virtual {p7}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpPort()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, p4

    :goto_0
    if-eqz p6, :cond_1

    goto :goto_1

    .line 40
    :cond_1
    invoke-virtual {p7}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpsPort()I

    move-result p4

    .line 42
    :goto_1
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryRecord;->setAddress(Ljava/lang/String;)V

    .line 43
    invoke-virtual {p0, p2}, Lcom/synology/sylib/history/HistoryRecord;->setAccount(Ljava/lang/String;)V

    .line 44
    invoke-virtual {p0, p3}, Lcom/synology/sylib/history/HistoryRecord;->setPath(Ljava/lang/String;)V

    .line 45
    invoke-virtual {p0, v0}, Lcom/synology/sylib/history/HistoryRecord;->setHttpPort(I)V

    .line 46
    invoke-virtual {p0, p4}, Lcom/synology/sylib/history/HistoryRecord;->setHttpsPort(I)V

    .line 47
    invoke-virtual {p0, p5}, Lcom/synology/sylib/history/HistoryRecord;->setPassword(Ljava/lang/String;)V

    .line 48
    invoke-virtual {p0, p6}, Lcom/synology/sylib/history/HistoryRecord;->setHttps(Z)V

    .line 49
    invoke-virtual {p0, p7}, Lcom/synology/sylib/history/HistoryRecord;->setService(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)V

    .line 50
    invoke-virtual {p0, p8}, Lcom/synology/sylib/history/HistoryRecord;->setSession(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLjava/lang/String;)V
    .locals 9

    .line 29
    sget-object v7, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    move-object/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/synology/sylib/history/HistoryRecord;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLcom/synology/sylib/history/ShareHistoryManager$SynoService;Ljava/lang/String;)V

    return-void
.end method

.method public static isQuickConnectId(Ljava/lang/String;)Z
    .locals 1

    .line 87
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


# virtual methods
.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mAccount:Ljava/lang/String;

    return-object v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 91
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mAddress:Ljava/lang/String;

    return-object v0
.end method

.method public getDisplayAddress()Ljava/lang/String;
    .locals 4

    .line 73
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mAddress:Ljava/lang/String;

    .line 74
    iget-boolean v1, p0, Lcom/synology/sylib/history/HistoryRecord;->mIsHttps:Z

    if-eqz v1, :cond_0

    iget v2, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpsPort:I

    goto :goto_0

    :cond_0
    iget v2, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpPort:I

    :goto_0
    if-eqz v1, :cond_1

    .line 75
    iget-object v1, p0, Lcom/synology/sylib/history/HistoryRecord;->mService:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpsPort()I

    move-result v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lcom/synology/sylib/history/HistoryRecord;->mService:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    invoke-virtual {v1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->getDefaultHttpPort()I

    move-result v1

    .line 76
    :goto_1
    invoke-static {v0}, Lcom/synology/sylib/history/HistoryRecord;->isQuickConnectId(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_2

    if-eq v2, v1, :cond_2

    .line 78
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 80
    :cond_2
    iget-object v1, p0, Lcom/synology/sylib/history/HistoryRecord;->mPath:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 81
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mPath:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_3
    return-object v0
.end method

.method public getHttpPort()I
    .locals 1

    .line 107
    iget v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpPort:I

    return v0
.end method

.method public getHttpsPort()I
    .locals 1

    .line 115
    iget v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpsPort:I

    return v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 131
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mPassword:Ljava/lang/String;

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .locals 1

    .line 99
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mPath:Ljava/lang/String;

    return-object v0
.end method

.method public getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mService:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object v0
.end method

.method public getSession()Ljava/lang/String;
    .locals 1

    .line 155
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mSession:Ljava/lang/String;

    return-object v0
.end method

.method public isHttps()Z
    .locals 1

    .line 139
    iget-boolean v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mIsHttps:Z

    return v0
.end method

.method public isSameRecord(Lcom/synology/sylib/history/HistoryRecord;)Z
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mAddress:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mAccount:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/synology/sylib/history/HistoryRecord;->mPath:Ljava/lang/String;

    .line 69
    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 127
    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mAccount:Ljava/lang/String;

    return-void
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 95
    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mAddress:Ljava/lang/String;

    return-void
.end method

.method public setHttpPort(I)V
    .locals 0

    .line 111
    iput p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpPort:I

    return-void
.end method

.method public setHttps(Z)V
    .locals 0

    .line 143
    iput-boolean p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mIsHttps:Z

    return-void
.end method

.method public setHttpsPort(I)V
    .locals 0

    .line 119
    iput p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mHttpsPort:I

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 135
    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mPassword:Ljava/lang/String;

    return-void
.end method

.method public setPath(Ljava/lang/String;)V
    .locals 0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, ""

    .line 103
    :goto_0
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mPath:Ljava/lang/String;

    return-void
.end method

.method public setService(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)V
    .locals 0

    .line 151
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mService:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-void
.end method

.method public setSession(Ljava/lang/String;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryRecord;->mSession:Ljava/lang/String;

    return-void
.end method
