.class Lcom/synology/dsvideo/net/WebApiConnectionManager$21;
.super Lcom/synology/dsvideo/model/JsonParser;
.source "WebApiConnectionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/net/WebApiConnectionManager;->setIsWatched(Ljava/lang/String;Ljava/lang/String;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/synology/dsvideo/model/JsonParser<",
        "Lcom/synology/dsvideo/model/vo/BaseVo;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/net/WebApiConnectionManager;)V
    .locals 0

    .line 957
    iput-object p1, p0, Lcom/synology/dsvideo/net/WebApiConnectionManager$21;->this$0:Lcom/synology/dsvideo/net/WebApiConnectionManager;

    invoke-direct {p0}, Lcom/synology/dsvideo/model/JsonParser;-><init>()V

    return-void
.end method
