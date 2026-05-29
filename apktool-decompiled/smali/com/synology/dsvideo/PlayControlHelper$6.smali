.class Lcom/synology/dsvideo/PlayControlHelper$6;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper;->getPlaybackSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/PlayControlHelper;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper;)V
    .locals 0

    .line 309
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$6;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 311
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$6;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$802(Lcom/synology/dsvideo/PlayControlHelper;Z)Z

    .line 312
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$6;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$900(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 313
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$6;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1000(Lcom/synology/dsvideo/PlayControlHelper;)V

    .line 314
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$6;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$1100(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method
