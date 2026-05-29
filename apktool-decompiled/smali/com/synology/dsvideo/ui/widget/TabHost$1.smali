.class Lcom/synology/dsvideo/ui/widget/TabHost$1;
.super Landroid/widget/LinearLayout;
.source "TabHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/widget/TabHost;->init(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/TabHost;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/widget/TabHost;Landroid/content/Context;)V
    .locals 0

    .line 49
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost$1;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-direct {p0, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public focusSearch(Landroid/view/View;I)Landroid/view/View;
    .locals 2

    const/16 v0, 0x11

    const/16 v1, 0x42

    if-eq p2, v0, :cond_0

    if-eq p2, v1, :cond_0

    .line 54
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 57
    :cond_0
    iget-object v0, p0, Lcom/synology/dsvideo/ui/widget/TabHost$1;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-static {v0}, Lcom/synology/dsvideo/ui/widget/TabHost;->access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne p2, v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-gez v0, :cond_2

    .line 61
    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->focusSearch(Landroid/view/View;I)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 62
    :cond_2
    iget-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost$1;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/widget/TabHost;->access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lt v0, p2, :cond_3

    return-object p1

    .line 65
    :cond_3
    iget-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost$1;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1
.end method
