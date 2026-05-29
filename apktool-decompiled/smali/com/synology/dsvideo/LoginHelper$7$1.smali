.class Lcom/synology/dsvideo/LoginHelper$7$1;
.super Ljava/lang/Object;
.source "LoginHelper.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/LoginHelper$7;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/synology/dsvideo/LoginHelper$7;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/LoginHelper$7;)V
    .locals 0

    .line 225
    iput-object p1, p0, Lcom/synology/dsvideo/LoginHelper$7$1;->this$1:Lcom/synology/dsvideo/LoginHelper$7;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/synology/dsvideo/LoginHelper$7$1;->this$1:Lcom/synology/dsvideo/LoginHelper$7;

    iget-object v0, v0, Lcom/synology/dsvideo/LoginHelper$7;->this$0:Lcom/synology/dsvideo/LoginHelper;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/synology/dsvideo/LoginHelper;->access$900(Lcom/synology/dsvideo/LoginHelper;Z)V

    return-void
.end method
