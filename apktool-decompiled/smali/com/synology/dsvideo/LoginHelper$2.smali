.class Lcom/synology/dsvideo/LoginHelper$2;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Lcom/synology/sylib/history/ShareHistoryManager$QueryLoginInfoListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper;->autoLoginIfNeed()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/LoginHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper;)V
    .locals 0

    .line 79
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$2;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGetAutoLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 4

    .line 81
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$2;->this$0:Lcom/synology/dsvideo/LoginHelper;

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getDisplayAddress()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getAccount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1}, Lcom/synology/sylib/history/HistoryRecord;->getPassword()Ljava/lang/String;

    move-result-object p1

    const/4 v3, 0x1

    invoke-virtual {v0, v1, v2, p1, v3}, Lcom/synology/dsvideo/LoginHelper;->login(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method public onGetLatestLoginFullInfo(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 0

    return-void
.end method

.method public onGetLatestLoginInfo(Lcom/synology/sylib/history/HistoryRecord;)V
    .locals 0

    return-void
.end method

.method public onQueryLoginInfoFail()V
    .locals 0

    return-void
.end method
