.class Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;
.super Ljava/lang/Object;
.source "CollectionVideoListLoader.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/CollectionVideoListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/CollectionVideoListLoader;

.field final synthetic val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/CollectionVideoListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 56
    iput-object p1, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;->this$0:Lcom/synology/dsvideo/loader/CollectionVideoListLoader;

    iput-object p2, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 59
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_0

    .line 60
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    .line 61
    iget-object v0, p0, Lcom/synology/dsvideo/loader/CollectionVideoListLoader$3;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onGetError(I)V

    :cond_0
    return-void
.end method
