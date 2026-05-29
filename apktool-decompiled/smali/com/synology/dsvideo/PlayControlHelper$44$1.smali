.class Lcom/synology/dsvideo/PlayControlHelper$44$1;
.super Ljava/lang/Object;
.source "PlayControlHelper.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/PlayControlHelper$44;->onException(Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/PlayControlHelper$44;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/PlayControlHelper$44;)V
    .locals 0

    .line 1053
    iput-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$44$1;->this$1:Lcom/synology/dsvideo/PlayControlHelper$44;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1055
    iget-object p1, p0, Lcom/synology/dsvideo/PlayControlHelper$44$1;->this$1:Lcom/synology/dsvideo/PlayControlHelper$44;

    iget-object p1, p1, Lcom/synology/dsvideo/PlayControlHelper$44;->this$0:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-static {p1}, Lcom/synology/dsvideo/PlayControlHelper;->access$3100(Lcom/synology/dsvideo/PlayControlHelper;)V

    return-void
.end method
