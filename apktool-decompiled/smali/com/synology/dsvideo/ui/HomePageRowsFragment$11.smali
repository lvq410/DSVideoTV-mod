.class Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;
.super Ljava/lang/Object;
.source "HomePageRowsFragment.java"

# interfaces
.implements Lcom/synology/sylib/net/NetworkTask$OnExceptionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/HomePageRowsFragment;->loadVideos(Lcom/synology/dsvideo/model/vo/Library;Landroid/support/v17/leanback/widget/ArrayObjectAdapter;Landroid/support/v17/leanback/widget/ListRow;)Lcom/synology/sylib/net/NetworkTask;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/HomePageRowsFragment;)V
    .locals 0

    .line 288
    iput-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onException(Ljava/lang/Exception;)V
    .locals 1

    .line 290
    instance-of v0, p1, Lcom/synology/dsvideo/exception/WebApiException;

    if-eqz v0, :cond_0

    .line 291
    check-cast p1, Lcom/synology/dsvideo/exception/WebApiException;

    invoke-virtual {p1}, Lcom/synology/dsvideo/exception/WebApiException;->getError()I

    move-result p1

    const/16 v0, 0x69

    if-ne p1, v0, :cond_0

    .line 293
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->isAdded()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 294
    iget-object p1, p0, Lcom/synology/dsvideo/ui/HomePageRowsFragment$11;->this$0:Lcom/synology/dsvideo/ui/HomePageRowsFragment;

    invoke-virtual {p1}, Lcom/synology/dsvideo/ui/HomePageRowsFragment;->getActivity()Landroid/support/v4/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Lcom/synology/dsvideo/Utils;->showWelcomePage(Landroid/app/Activity;)V

    :cond_0
    return-void
.end method
