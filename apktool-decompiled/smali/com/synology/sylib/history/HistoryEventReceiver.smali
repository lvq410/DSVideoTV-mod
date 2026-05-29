.class public Lcom/synology/sylib/history/HistoryEventReceiver;
.super Landroid/content/BroadcastReceiver;
.source "HistoryEventReceiver.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;
    }
.end annotation


# static fields
.field public static final ACTION_ADD_OR_UPDATE:Ljava/lang/String; = "com.synology.history.ADD_OR_UPDATE"

.field public static final ACTION_DELETE_ALL:Ljava/lang/String; = "com.synology.history.DELETE_ALL"

.field public static final ACTION_DELETE_ONE:Ljava/lang/String; = "com.synology.history.DELETE_ONE"

.field public static final ACTION_REQUEST_ALL:Ljava/lang/String; = "com.synology.history.REQUEST_ALL"

.field public static final ACTION_SEND_ALL:Ljava/lang/String; = "com.synology.history.SEND_ALL"

.field public static final KEY_HISTORY_ALL_RECORD:Ljava/lang/String; = "com.synology.history.ALL_REOCRD"

.field public static final KEY_HISTORY_RECORD:Ljava/lang/String; = "com.synology.history.HISTORY_RECORD"

.field public static final KEY_IS_AUTO_LOGIN:Ljava/lang/String; = "com.synology.history.AUTO_LOGIN"

.field public static final KEY_SOURCE_PACKAGE:Ljava/lang/String; = "com.synology.history.source_package"

.field public static final KEY_SYNO_APP:Ljava/lang/String; = "com.synology.history.SYNO_APP"

.field public static final PERMISSION:Ljava/lang/String; = "com.synology.PERMISSION_HISTORY_DATA"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .line 39
    invoke-static {p1}, Lcom/synology/sylib/history/DistributeSyncStorage;->getInstance(Landroid/content/Context;)Lcom/synology/sylib/history/DistributeSyncStorage;

    move-result-object p1

    .line 40
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.synology.history.ADD_OR_UPDATE"

    .line 41
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "com.synology.history.HISTORY_RECORD"

    const-string v3, "HistoryEventReceiver"

    if-eqz v1, :cond_0

    const-string v0, "ACTION_ADD_OR_UPDATE"

    .line 42
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    const-string v0, "com.synology.history.SYNO_APP"

    .line 44
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 45
    new-instance v1, Lcom/google/gson/Gson;

    invoke-direct {v1}, Lcom/google/gson/Gson;-><init>()V

    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-class v3, Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v1, v2, v3}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/synology/sylib/history/HistoryRecord;

    const-string v2, "com.synology.history.AUTO_LOGIN"

    const/4 v3, 0x0

    .line 46
    invoke-virtual {p2, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p2

    .line 47
    invoke-interface {p1, v0, v1, p2}, Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;->onReceiveAddOrUpdate(Ljava/lang/String;Lcom/synology/sylib/history/HistoryRecord;Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception p1

    .line 49
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_0

    :cond_0
    const-string v1, "com.synology.history.DELETE_ONE"

    .line 51
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "ACTION_DELETE_ONE"

    .line 52
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 54
    :try_start_1
    invoke-virtual {p2, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 55
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/synology/sylib/history/HistoryRecord;

    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/sylib/history/HistoryRecord;

    .line 56
    invoke-interface {p1, p2}, Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;->onReceiveDeleteOne(Lcom/synology/sylib/history/HistoryRecord;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 58
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0

    :cond_1
    const-string v1, "com.synology.history.DELETE_ALL"

    .line 60
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p2, "ACTION_DELETE_ALL"

    .line 61
    invoke-static {v3, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 62
    invoke-interface {p1}, Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;->onReceiveDeleteAll()V

    goto :goto_0

    :cond_2
    const-string v1, "com.synology.history.REQUEST_ALL"

    .line 63
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "ACTION_REQUEST_ALL"

    .line 64
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "com.synology.history.source_package"

    .line 65
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;->onReceiveRequestAll(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const-string v1, "com.synology.history.SEND_ALL"

    .line 66
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "ACTION_SEND_ALL"

    .line 67
    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_2
    const-string v0, "com.synology.history.ALL_REOCRD"

    .line 69
    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 70
    new-instance v0, Lcom/google/gson/Gson;

    invoke-direct {v0}, Lcom/google/gson/Gson;-><init>()V

    const-class v1, Lcom/synology/sylib/history/ShareHistoryVo;

    invoke-virtual {v0, p2, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/synology/sylib/history/ShareHistoryVo;

    .line 71
    invoke-interface {p1, p2}, Lcom/synology/sylib/history/HistoryEventReceiver$HistoryEventListener;->onReceiveSendAll(Lcom/synology/sylib/history/ShareHistoryVo;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_0

    :catch_2
    move-exception p1

    .line 73
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_4
    :goto_0
    return-void
.end method
