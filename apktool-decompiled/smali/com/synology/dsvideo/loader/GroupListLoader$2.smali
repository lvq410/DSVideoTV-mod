.class Lcom/synology/dsvideo/loader/GroupListLoader$2;
.super Ljava/lang/Object;
.source "GroupListLoader.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/loader/GroupListLoader;->loadVideoListInternal(IILcom/synology/dsvideo/loader/OnItemListLoadListener;)Lcom/synology/sylib/net/NetworkTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/synology/sylib/net/NetworkTask$OnCompleteListener<",
        "Lcom/synology/dsvideo/model/GroupItems;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/loader/GroupListLoader;

.field final synthetic val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/loader/GroupListLoader;Lcom/synology/dsvideo/loader/OnItemListLoadListener;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 45
    iput-object p1, p0, Lcom/synology/dsvideo/loader/GroupListLoader$2;->this$0:Lcom/synology/dsvideo/loader/GroupListLoader;

    iput-object p2, p0, Lcom/synology/dsvideo/loader/GroupListLoader$2;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Lcom/synology/dsvideo/model/GroupItems;)V
    .locals 1

    .line 47
    iget-object v0, p0, Lcom/synology/dsvideo/loader/GroupListLoader$2;->this$0:Lcom/synology/dsvideo/loader/GroupListLoader;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/loader/GroupListLoader;->putVideoCache(Lcom/synology/dsvideo/model/GroupItems;)V

    .line 48
    iget-object v0, p0, Lcom/synology/dsvideo/loader/GroupListLoader$2;->val$listener:Lcom/synology/dsvideo/loader/OnItemListLoadListener;

    invoke-interface {v0, p1}, Lcom/synology/dsvideo/loader/OnItemListLoadListener;->onVideoListLoaded(Lcom/synology/dsvideo/model/GeneralItems;)V

    return-void
.end method

.method public bridge synthetic onComplete(Ljava/lang/Object;)V
    .locals 0

    .line 45
    check-cast p1, Lcom/synology/dsvideo/model/GroupItems;

    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/loader/GroupListLoader$2;->onComplete(Lcom/synology/dsvideo/model/GroupItems;)V

    return-void
.end method
