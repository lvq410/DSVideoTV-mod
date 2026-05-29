.class Lcom/synology/dsvideo/model/WebApi$1;
.super Lcom/google/gson/reflect/TypeToken;
.source "WebApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/model/WebApi;->readFromFile()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/google/gson/reflect/TypeToken<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Lcom/synology/dsvideo/model/API;",
        ">;>;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/model/WebApi;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/model/WebApi;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lcom/synology/dsvideo/model/WebApi$1;->this$0:Lcom/synology/dsvideo/model/WebApi;

    invoke-direct {p0}, Lcom/google/gson/reflect/TypeToken;-><init>()V

    return-void
.end method
