.class public Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;
.super Ljava/lang/Object;
.source "HistoryItemVo.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/history/HistoryItemVo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "HistoryItem"
.end annotation


# instance fields
.field private account:Ljava/lang/String;

.field private address:Ljava/lang/String;

.field private isHttps:Z

.field private password:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 29
    invoke-virtual {p0, p1}, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->setAddress(Ljava/lang/String;)V

    .line 30
    invoke-virtual {p0, p2}, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->setAccount(Ljava/lang/String;)V

    .line 31
    invoke-virtual {p0, p3}, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->setPassword(Ljava/lang/String;)V

    .line 32
    invoke-virtual {p0, p4}, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->setHttps(Z)V

    return-void
.end method


# virtual methods
.method public getAccount()Ljava/lang/String;
    .locals 1

    .line 44
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->account:Ljava/lang/String;

    return-object v0
.end method

.method public getAddress()Ljava/lang/String;
    .locals 1

    .line 36
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->address:Ljava/lang/String;

    return-object v0
.end method

.method public getPassword()Ljava/lang/String;
    .locals 1

    .line 52
    iget-object v0, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->password:Ljava/lang/String;

    return-object v0
.end method

.method public isHttps()Z
    .locals 1

    .line 60
    iget-boolean v0, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->isHttps:Z

    return v0
.end method

.method public setAccount(Ljava/lang/String;)V
    .locals 0

    .line 48
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->account:Ljava/lang/String;

    return-void
.end method

.method public setAddress(Ljava/lang/String;)V
    .locals 0

    .line 40
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->address:Ljava/lang/String;

    return-void
.end method

.method public setHttps(Z)V
    .locals 0

    .line 64
    iput-boolean p1, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->isHttps:Z

    return-void
.end method

.method public setPassword(Ljava/lang/String;)V
    .locals 0

    .line 56
    iput-object p1, p0, Lcom/synology/sylib/history/HistoryItemVo$HistoryItem;->password:Ljava/lang/String;

    return-void
.end method
