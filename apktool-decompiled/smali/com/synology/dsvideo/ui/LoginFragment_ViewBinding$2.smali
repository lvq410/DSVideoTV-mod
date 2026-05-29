.class Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;
.super Lbutterknife/internal/DebouncingOnClickListener;
.source "LoginFragment_ViewBinding.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;-><init>(Lcom/synology/dsvideo/ui/LoginFragment;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;

.field final synthetic val$target:Lcom/synology/dsvideo/ui/LoginFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;Lcom/synology/dsvideo/ui/LoginFragment;)V
    .locals 0

    .line 42
    iput-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;->this$0:Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;->val$target:Lcom/synology/dsvideo/ui/LoginFragment;

    invoke-direct {p0}, Lbutterknife/internal/DebouncingOnClickListener;-><init>()V

    return-void
.end method


# virtual methods
.method public doClick(Landroid/view/View;)V
    .locals 0

    .line 45
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginFragment_ViewBinding$2;->val$target:Lcom/synology/dsvideo/ui/LoginFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/LoginFragment;->onSettingClick()V

    return-void
.end method
