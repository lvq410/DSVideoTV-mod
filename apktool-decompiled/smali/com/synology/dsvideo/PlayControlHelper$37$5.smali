.class Lcom/synology/dsvideo/PlayControlHelper$37$5;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper$37;->onException(Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/PlayControlHelper$37;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper$37;)V
    .locals 0

    .line 888
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37$5;->this$1:Lcom/synology/dsvideo/PlayControlHelper$37;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 891
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$37$5;->this$1:Lcom/synology/dsvideo/PlayControlHelper$37;

    iget-object p1, p1, Lcom/synology/dsvideo/PlayControlHelper$37;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    iget-object p2, p0, Lcom/synology/dsvideo/PlayControlHelper$37$5;->this$1:Lcom/synology/dsvideo/PlayControlHelper$37;

    iget-boolean p2, p2, Lcom/synology/dsvideo/PlayControlHelper$37;->val$fromRemux:Z

    iget-object v0, p0, Lcom/synology/dsvideo/PlayControlHelper$37$5;->this$1:Lcom/synology/dsvideo/PlayControlHelper$37;

    iget-boolean v0, v0, Lcom/synology/dsvideo/PlayControlHelper$37;->val$autoFallback:Z

    const/4 v1, 0x1

    invoke-static {p1, v1, p2, v0}, Lcom/synology/dsvideo/PlayControlHelper;->access$3400(Lcom/synology/dsvideo/PlayControlHelper;ZZZ)V

    return-void
.end method
