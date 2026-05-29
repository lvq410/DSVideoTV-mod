.class Lcom/synology/dsvideo/ui/MainFragment$3;
.super Ljava/lang/Object;
.source "MainFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/MainFragment;->loadLibraries(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/MainFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/MainFragment;)V
    .locals 0

    .line 145
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$3;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 0

    .line 147
    iget-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$3;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/MainFragment;->dismissProgressDialog()V

    return-void
.end method
