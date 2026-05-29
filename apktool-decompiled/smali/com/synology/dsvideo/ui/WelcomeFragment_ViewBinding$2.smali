.class Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding$2;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "WelcomeFragment_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding;-><init>(Lcom/synology/dsvideo/ui/WelcomeFragment;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding;

.field final synthetic val$target:Lcom/synology/dsvideo/ui/WelcomeFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding;Lcom/synology/dsvideo/ui/WelcomeFragment;)V
    .locals 0

    .line 36
    iput-object p1, p0, Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding$2;->this$0:Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding$2;->val$target:Lcom/synology/dsvideo/ui/WelcomeFragment;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 0

    .line 39
    iget-object p1, p0, Lcom/synology/dsvideo/ui/WelcomeFragment_ViewBinding$2;->val$target:Lcom/synology/dsvideo/ui/WelcomeFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/WelcomeFragment;->onHistoryClick()V

    return-void
.end method
