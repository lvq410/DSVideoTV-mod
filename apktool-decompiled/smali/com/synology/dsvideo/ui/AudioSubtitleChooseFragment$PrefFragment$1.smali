.class Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;
.super Ljava/lang/Object;
.source "AudioSubtitleChooseFragment.java"

# interfaces
.implements Landroid/support/v7/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->createAudioListPref()Landroid/support/v7/preference/ListPreference;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;

.field final synthetic val$listPreference:Landroid/support/v7/preference/ListPreference;

.field final synthetic val$pch:Lcom/synology/dsvideo/PlayControlHelper;

.field final synthetic val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;


# direct methods
.method constructor <init>(Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;Lcom/synology/dsvideo/PlayControlHelper;Landroid/support/v7/preference/ListPreference;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 183
    iput-object p1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->this$0:Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;

    iput-object p2, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    iput-object p3, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$pch:Lcom/synology/dsvideo/PlayControlHelper;

    iput-object p4, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$listPreference:Landroid/support/v7/preference/ListPreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/support/v7/preference/Preference;Ljava/lang/Object;)Z
    .locals 4

    .line 185
    check-cast p2, Ljava/lang/String;

    .line 186
    iget-object p1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$trackInfos:[Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    .line 187
    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 188
    iget-object p1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$pch:Lcom/synology/dsvideo/PlayControlHelper;

    invoke-virtual {p1, v2}, Lcom/synology/dsvideo/PlayControlHelper;->selectAudioTrackAndSavePlayback(Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;)V

    .line 189
    iget-object p1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->val$listPreference:Landroid/support/v7/preference/ListPreference;

    invoke-virtual {v2}, Lcom/synology/dsvideo/model/vo/AudioTrackVo$TrackInfo;->getDisplayName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/support/v7/preference/ListPreference;->setSummary(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 193
    :cond_1
    :goto_1
    iget-object p1, p0, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment$1;->this$0:Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;

    invoke-static {p1}, Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;->access$000(Lcom/synology/dsvideo/ui/AudioSubtitleChooseFragment$PrefFragment;)V

    const/4 p1, 0x1

    return p1
.end method
