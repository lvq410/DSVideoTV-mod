.class Lcom/synology/sylib/history/ui/ProfileActivity$3;
.super Lcom/synology/sylib/history/task/FindHost;
.source "ProfileActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/sylib/history/ui/ProfileActivity;->findHost()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/sylib/history/ui/ProfileActivity;


# direct methods
.method constructor <init>(Lcom/synology/sylib/history/ui/ProfileActivity;)V
    .locals 0

    .line 192
    iput-object p1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-direct {p0}, Lcom/synology/sylib/history/task/FindHost;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete()V
    .locals 8

    .line 195
    invoke-virtual {p0}, Lcom/synology/sylib/history/ui/ProfileActivity$3;->getDSInfoList()Ljava/util/Map;

    move-result-object v0

    .line 196
    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$400(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 198
    iget-object v1, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v1}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$400(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;

    move-result-object v1

    monitor-enter v1

    .line 199
    :try_start_0
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/synology/sylib/history/task/NASInfo;

    .line 200
    invoke-virtual {v2}, Lcom/synology/sylib/history/task/NASInfo;->isIPAvailable()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, "SRM"

    invoke-virtual {v2}, Lcom/synology/sylib/history/task/NASInfo;->getOSName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    .line 204
    :cond_1
    new-instance v3, Lcom/synology/sylib/history/ui/ProfileModel;

    invoke-direct {v3}, Lcom/synology/sylib/history/ui/ProfileModel;-><init>()V

    .line 205
    sget-object v4, Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;->PROFILE_DS_IN_LAN:Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;

    invoke-virtual {v3, v4}, Lcom/synology/sylib/history/ui/ProfileModel;->setType(Lcom/synology/sylib/history/ui/ProfileActivity$ProfileType;)V

    .line 206
    invoke-virtual {v2}, Lcom/synology/sylib/history/task/NASInfo;->getDSIP()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/sylib/history/ui/ProfileModel;->setAddress(Ljava/lang/String;)V

    .line 207
    invoke-virtual {v2}, Lcom/synology/sylib/history/task/NASInfo;->getDSName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/synology/sylib/history/ui/ProfileModel;->setName(Ljava/lang/String;)V

    .line 208
    invoke-virtual {v2}, Lcom/synology/sylib/history/task/NASInfo;->getAdminPort()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-nez v2, :cond_2

    const-wide/16 v4, 0x1388

    .line 212
    :cond_2
    invoke-virtual {v3, v4, v5}, Lcom/synology/sylib/history/ui/ProfileModel;->setAdminHttpPort(J)V

    .line 213
    iget-object v2, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v2}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$400(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 217
    :cond_3
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$400(Lcom/synology/sylib/history/ui/ProfileActivity;)Ljava/util/List;

    move-result-object v0

    new-instance v2, Lcom/synology/sylib/history/ui/ProfileActivity$3$1;

    invoke-direct {v2, p0}, Lcom/synology/sylib/history/ui/ProfileActivity$3$1;-><init>(Lcom/synology/sylib/history/ui/ProfileActivity$3;)V

    invoke-static {v0, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 223
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$300(Lcom/synology/sylib/history/ui/ProfileActivity;)V

    .line 224
    iget-object v0, p0, Lcom/synology/sylib/history/ui/ProfileActivity$3;->this$0:Lcom/synology/sylib/history/ui/ProfileActivity;

    invoke-static {v0}, Lcom/synology/sylib/history/ui/ProfileActivity;->access$500(Lcom/synology/sylib/history/ui/ProfileActivity;)Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;

    move-result-object v0

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lme/zhanghai/android/materialprogressbar/MaterialProgressBar;->setVisibility(I)V

    .line 225
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
