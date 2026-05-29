.class Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;
.super Ljava/lang/Object;
.source "TabHost.java"

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/synology/dsvideo/ui/widget/TabHost;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "FocusChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/widget/TabHost;


# direct methods
.method private constructor <init>(Lcom/synology/dsvideo/ui/widget/TabHost;)V
    .locals 0

    .line 159
    iput-object p1, p0, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/synology/dsvideo/ui/widget/TabHost;Lcom/synology/dsvideo/ui/widget/TabHost$1;)V
    .locals 0

    .line 159
    invoke-direct {p0, p1}, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;-><init>(Lcom/synology/dsvideo/ui/widget/TabHost;)V

    return-void
.end method


# virtual methods
.method public onFocusChange(Landroid/view/View;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 164
    iget-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-static {p2}, Lcom/synology/dsvideo/ui/widget/TabHost;->access$200(Lcom/synology/dsvideo/ui/widget/TabHost;)Ljava/util/List;

    move-result-object p2

    check-cast p1, Lcom/synology/dsvideo/ui/widget/Tab;

    invoke-interface {p2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 p2, -0x1

    if-eq p1, p2, :cond_0

    .line 166
    iget-object p2, p0, Lcom/synology/dsvideo/ui/widget/TabHost$FocusChangeListener;->this$0:Lcom/synology/dsvideo/ui/widget/TabHost;

    invoke-virtual {p2, p1}, Lcom/synology/dsvideo/ui/widget/TabHost;->selectTab(I)Lcom/synology/dsvideo/ui/widget/Tab;

    :cond_0
    return-void
.end method
