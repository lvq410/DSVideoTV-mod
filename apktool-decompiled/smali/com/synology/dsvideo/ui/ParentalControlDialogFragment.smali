.class public Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;
.super Landroid/support/v4/app/DialogFragment;
.source "ParentalControlDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;
    }
.end annotation


# static fields
.field private static final MESSAGE:Ljava/lang/String; = "message"


# instance fields
.field private mCallback:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

.field private mMessage:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroid/support/v4/app/DialogFragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;
    .locals 0

    .line 19
    iget-object p0, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->mCallback:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    return-object p0
.end method

.method public static newInstance(Ljava/lang/String;)Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;
    .locals 2

    .line 32
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "message"

    .line 33
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 34
    new-instance p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;

    invoke-direct {p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;-><init>()V

    .line 35
    invoke-virtual {p0, v0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 40
    invoke-super {p0, p1}, Landroid/support/v4/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    .line 41
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string v0, "message"

    .line 42
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->mMessage:Ljava/lang/String;

    const/4 p1, 0x0

    .line 43
    invoke-virtual {p0, p1}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->setCancelable(Z)V

    return-void
.end method

.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 4

    .line 51
    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    const v0, 0x7f0c0094

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f0a011e

    .line 52
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    .line 53
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 54
    iget-object v2, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->mMessage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 55
    invoke-virtual {v2, p1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;

    invoke-direct {v2, p0, v0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$2;-><init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;Landroid/widget/EditText;)V

    const v3, 0x7f10015b

    .line 56
    invoke-virtual {p1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v2, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$1;

    invoke-direct {v2, p0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$1;-><init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;)V

    const v3, 0x7f100140

    .line 65
    invoke-virtual {p1, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 73
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 74
    new-instance v1, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;

    invoke-direct {v1, p0, p1, v0}, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$3;-><init>(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;Landroid/app/AlertDialog;Landroid/widget/EditText;)V

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    return-object p1
.end method

.method public setCallback(Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/synology/dsvideo/ui/ParentalControlDialogFragment;->mCallback:Lcom/synology/dsvideo/ui/ParentalControlDialogFragment$ParentalControlCallback;

    return-void
.end method
