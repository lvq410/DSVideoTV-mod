.class Lcom/synology/dsvideo/ui/MainFragment$4;
.super Ljava/lang/Object;
.source "MainFragment.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/MainFragment;->setupHeaders()V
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

    .line 265
    iput-object p1, p0, Lcom/synology/dsvideo/ui/MainFragment$4;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    .line 267
    iget-object v0, p0, Lcom/synology/dsvideo/ui/MainFragment$4;->this$0:Lcom/synology/dsvideo/ui/MainFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, v1}, Lcom/synology/dsvideo/ui/MainFragment;->setSelectedPosition(IZ)V

    return-void
.end method
