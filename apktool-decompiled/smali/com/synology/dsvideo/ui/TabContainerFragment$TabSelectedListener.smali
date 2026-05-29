.class final Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;
.super Ljava/lang/Object;
.source "TabContainerFragment.java"

# interfaces
.implements Lcom/synology/dsvideo/ui/widget/TabHost$OnTabSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/TabContainerFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "TabSelectedListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V
    .locals 0

    .line 324
    iput-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/TabContainerFragment;Lcom/synology/dsvideo/ui/TabContainerFragment$1;)V
    .locals 0

    .line 324
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;-><init>(Lcom/synology/dsvideo/ui/TabContainerFragment;)V

    return-void
.end method


# virtual methods
.method public onTabSelected(Lcom/synology/dsvideo/ui/widget/Tab;I)V
    .locals 1

    .line 327
    iget-object v0, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {v0, p1}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$202(Lcom/synology/dsvideo/ui/TabContainerFragment;Lcom/synology/dsvideo/ui/widget/Tab;)Lcom/synology/dsvideo/ui/widget/Tab;

    .line 328
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$402(Lcom/synology/dsvideo/ui/TabContainerFragment;I)I

    .line 329
    iget-object p1, p0, Lcom/synology/dsvideo/ui/TabContainerFragment$TabSelectedListener;->this$0:Lcom/synology/dsvideo/ui/TabContainerFragment;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/synology/dsvideo/ui/TabContainerFragment;->access$500(Lcom/synology/dsvideo/ui/TabContainerFragment;Z)V

    return-void
.end method
