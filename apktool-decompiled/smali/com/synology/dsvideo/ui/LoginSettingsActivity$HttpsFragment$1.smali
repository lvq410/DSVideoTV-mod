.class Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment$1;
.super Ljava/lang/Object;
.source "LoginSettingsActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;->onGuidedActionClicked(Landroid/support/v17/leanback/widget/GuidedAction;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;

.field final synthetic val$fm:Landroid/support/v4/app/FragmentManager;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;Landroid/support/v4/app/FragmentManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 158
    iput-object p1, p0, Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment$1;->this$0:Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment$1;->val$fm:Landroid/support/v4/app/FragmentManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 160
    iget-object p1, p0, Lcom/synology/dsvideo/ui/LoginSettingsActivity$HttpsFragment$1;->val$fm:Landroid/support/v4/app/FragmentManager;

    invoke-virtual {p1}, Landroid/support/v4/app/FragmentManager;->popBackStack()V

    return-void
.end method
