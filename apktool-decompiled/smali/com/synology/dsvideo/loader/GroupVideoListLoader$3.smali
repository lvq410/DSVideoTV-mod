.class Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;
.super Ljava/lang/Object;
.source "GroupVideoListLoader.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/GroupVideoListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/GroupVideoListLoader;

.field final synthetic val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/GroupVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 53
    iput-object p1, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;->this$0:Lcom/synology/dsvideo/loader/GroupVideoListLoader;

    iput-object p2, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 55
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_0

    .line 56
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    .line 57
    iget-object v0, p0, Lcom/synology/dsvideo/loader/GroupVideoListLoader$3;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onGetError(I)V

    :cond_0
    return-void
.end method
