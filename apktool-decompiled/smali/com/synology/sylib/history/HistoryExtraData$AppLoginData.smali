.class public Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;
.super Ljava/lang/Object;
.source "HistoryExtraData.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/HistoryExtraData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AppLoginData"
.end annotation


# instance fields
.field private mIsHttps:Z

.field private mIsSavePassword:Z

.field private mService:Ljava/lang/String;

.field private mSession:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;ZZLjava/lang/String;)V
    .locals 0

    .line 178
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 179
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mService:Ljava/lang/String;

    .line 180
    iput-boolean p2, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsHttps:Z

    .line 181
    iput-boolean p3, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsSavePassword:Z

    .line 182
    iput-object p4, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mSession:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getService()Lcom/synology/sylib/history/ShareHistoryManager$SynoService;
    .locals 1

    .line 203
    :try_start_0
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mService:Ljava/lang/String;

    invoke-static {v0}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->valueOf(Ljava/lang/String;)Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 207
    :catch_0
    sget-object v0, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->DSM:Lcom/synology/sylib/history/ShareHistoryManager$SynoService;

    return-object v0
.end method

.method public getSession()Ljava/lang/String;
    .locals 1

    .line 219
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mSession:Ljava/lang/String;

    return-object v0
.end method

.method public isHttps()Z
    .locals 1

    .line 186
    iget-boolean v0, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsHttps:Z

    return v0
.end method

.method public isSavePassword()Z
    .locals 1

    .line 194
    iget-boolean v0, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsSavePassword:Z

    return v0
.end method

.method public setIsHttps(Z)V
    .locals 0

    .line 190
    iput-boolean p1, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsHttps:Z

    return-void
.end method

.method public setIsSavePassword(Z)V
    .locals 0

    .line 198
    iput-boolean p1, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mIsSavePassword:Z

    return-void
.end method

.method public setSession(Ljava/lang/String;)V
    .locals 0

    .line 215
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mSession:Ljava/lang/String;

    return-void
.end method

.method public setSynoService(Lcom/synology/sylib/history/ShareHistoryManager$SynoService;)V
    .locals 0

    .line 211
    invoke-virtual {p1}, Lcom/synology/sylib/history/ShareHistoryManager$SynoService;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/sylib/history/HistoryExtraData$AppLoginData;->mService:Ljava/lang/String;

    return-void
.end method
