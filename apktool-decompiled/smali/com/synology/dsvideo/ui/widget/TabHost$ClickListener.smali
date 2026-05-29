.class Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;
.super Ljava/lang/Object;
.source "TabHost.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/widget/TabHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/TabHost;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/widget/TabHost;)V
    .locals 0

    .line 172
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V
    .locals 0

    .line 172
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 176
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;

    move-result-object v0

    check-cast p1, Lcom/synology/dsvideo/ui/widget/Tab;

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 178
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost$ClickListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {v0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->selectTab(I)Lcom/synology/dsvideo/ui/widget/Tab;

    :cond_0
    return-void
.end method
