.class Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;
.super Ljava/lang/Object;
.source "RelayManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/sylib/syhttp3/relay/RelayManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ApiTaskResult"
.end annotation


# instance fields
.field final dsmInfo:Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

.field final isChina:Z

.field final synthetic this$0:Lcom/synology/sylib/syhttp3/relay/RelayManager;

.field final throwable:Ljava/lang/Throwable;


# direct methods
.method constructor <init>(Lcom/synology/sylib/syhttp3/relay/RelayManager;Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;Ljava/lang/Throwable;Z)V
    .locals 0

    .line 334
    iput-object p1, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->this$0:Lcom/synology/sylib/syhttp3/relay/RelayManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 335
    iput-object p2, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->dsmInfo:Lcom/synology/sylib/syhttp3/relay/models/DSMInfo;

    .line 336
    iput-object p3, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->throwable:Ljava/lang/Throwable;

    .line 337
    iput-boolean p4, p0, Lcom/synology/sylib/syhttp3/relay/RelayManager$ApiTaskResult;->isChina:Z

    return-void
.end method
