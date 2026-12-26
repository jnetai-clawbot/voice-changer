.class public final Lcom/zellolab/research/ResearchVoiceProcessor;
.super Ljava/lang/Object;
.source "ResearchVoiceProcessor.java"


# static fields
.field private static final LIVE:Lcom/zellolab/research/ResearchVoiceSession;

.field public static final MODE_ALIEN:I = 0x5

.field public static final MODE_ANONYMOUS:I = 0x15

.field public static final MODE_BOY:I = 0x14

.field public static final MODE_DEMON:I = 0x6

.field public static final MODE_FEMALE_BRIGHT:I = 0xf

.field public static final MODE_FEMALE_CLEAR:I = 0xe

.field public static final MODE_FEMALE_WARM:I = 0xd

.field public static final MODE_GHOST:I = 0x9

.field public static final MODE_GIANT:I = 0x8

.field public static final MODE_GIRL:I = 0x13

.field public static final MODE_GLITCH:I = 0xc

.field public static final MODE_HELIUM:I = 0x7

.field public static final MODE_MALE_BASS:I = 0x12

.field public static final MODE_MALE_DEEP:I = 0x11

.field public static final MODE_MALE_WARM:I = 0x10

.field public static final MODE_MONSTER:I = 0x2

.field public static final MODE_OFF:I = 0x0

.field public static final MODE_PRIVACY_EXTREME:I = 0x16

.field public static final MODE_PRIVACY_NATURAL:I = 0x3

.field public static final MODE_PRIVACY_STRONG:I = 0x4

.field public static final MODE_RADIO:I = 0xa

.field public static final MODE_ROBOT:I = 0x1

.field public static final MODE_SYNTH:I = 0xb

.field private static amount:I

.field private static effect:I

.field private static lastProcess:J

.field private static volatile marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

.field private static marqueeDepth:I

.field private static marqueePool:[I

.field private static marqueeRandom:I

.field private static marqueeSelected:I

.field private static marqueeSpeed:I

.field private static volatile mode:I

.field private static output:I

.field private static volatile previewCancelled:Z

.field private static seed:I

.field private static strength:I

.field private static final tunings:[Lcom/zellolab/research/ResearchVoiceParameters;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Lcom/zellolab/research/ResearchVoiceSession;

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceSession;-><init>()V

    sput-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    .line 27
    const/16 v0, 0x64

    sput v0, Lcom/zellolab/research/ResearchVoiceProcessor;->strength:I

    sput v0, Lcom/zellolab/research/ResearchVoiceProcessor;->output:I

    const/16 v0, 0x28

    sput v0, Lcom/zellolab/research/ResearchVoiceProcessor;->amount:I

    .line 30
    const/16 v0, 0x2a

    new-array v0, v0, [Lcom/zellolab/research/ResearchVoiceParameters;

    sput-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->tunings:[Lcom/zellolab/research/ResearchVoiceParameters;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized beginPreview()Z
    .locals 5

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 69
    :try_start_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sget-wide v3, Lcom/zellolab/research/ResearchVoiceProcessor;->lastProcess:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x14dc9380

    cmp-long v1, v1, v3

    const/4 v2, 0x0

    if-gez v1, :cond_0

    monitor-exit v0

    return v2

    .line 70
    :cond_0
    :try_start_1
    sput-boolean v2, Lcom/zellolab/research/ResearchVoiceProcessor;->previewCancelled:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 68
    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static getMode()I
    .locals 1

    .line 32
    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-nez v0, :cond_0

    sget v0, Lcom/zellolab/research/ResearchVoiceProcessor;->mode:I

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceMarquee;->currentMode()I

    move-result v0

    :goto_0
    return v0
.end method

.method public static declared-synchronized holdMarquee(Z)V
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 35
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1, p0}, Lcom/zellolab/research/ResearchVoiceMarquee;->hold(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v0

    return-void

    .line 35
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static makeMarquee()Lcom/zellolab/research/ResearchVoiceMarquee;
    .locals 12

    .line 43
    new-instance v0, Lcom/zellolab/research/ResearchVoiceMarquee;

    sget v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeSelected:I

    sget v2, Lcom/zellolab/research/ResearchVoiceProcessor;->seed:I

    sget v3, Lcom/zellolab/research/ResearchVoiceProcessor;->effect:I

    sget v4, Lcom/zellolab/research/ResearchVoiceProcessor;->strength:I

    sget v5, Lcom/zellolab/research/ResearchVoiceProcessor;->output:I

    sget v6, Lcom/zellolab/research/ResearchVoiceProcessor;->amount:I

    sget-object v7, Lcom/zellolab/research/ResearchVoiceProcessor;->tunings:[Lcom/zellolab/research/ResearchVoiceParameters;

    sget-object v8, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueePool:[I

    sget v9, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeSpeed:I

    sget v10, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeDepth:I

    sget v11, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeRandom:I

    invoke-direct/range {v0 .. v11}, Lcom/zellolab/research/ResearchVoiceMarquee;-><init>(IIIIII[Lcom/zellolab/research/ResearchVoiceParameters;[IIII)V

    return-object v0
.end method

.method public static marqueeActive()Z
    .locals 1

    .line 33
    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static declared-synchronized marqueeHeld()Z
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 36
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->held()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    monitor-exit v0

    return v1

    .line 36
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized metrics()[J
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 73
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-nez v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceSession;->metrics()[J

    move-result-object v1

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->metrics()[J

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object v1

    .line 73
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static previewInterrupted()Z
    .locals 1

    .line 72
    sget-boolean v0, Lcom/zellolab/research/ResearchVoiceProcessor;->previewCancelled:Z

    return v0
.end method

.method public static declared-synchronized previewMarquee()Lcom/zellolab/research/ResearchVoiceMarquee;
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 44
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/zellolab/research/ResearchVoiceProcessor;->makeMarquee()Lcom/zellolab/research/ResearchVoiceMarquee;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    monitor-exit v0

    return-object v1

    .line 44
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized process([SI)[S
    .locals 12

    const-class v1, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v1

    .line 59
    if-eqz p0, :cond_3

    :try_start_0
    array-length v0, p0

    if-nez v0, :cond_0

    goto :goto_0

    .line 60
    :cond_0
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v2

    .line 61
    const/4 v0, 0x1

    sput-boolean v0, Lcom/zellolab/research/ResearchVoiceProcessor;->previewCancelled:Z

    .line 62
    sget-wide v4, Lcom/zellolab/research/ResearchVoiceProcessor;->lastProcess:J

    sub-long v4, v2, v4

    const-wide/32 v6, 0x14dc9380

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceMarquee;->resetStream()V

    .line 63
    :cond_1
    sput-wide v2, Lcom/zellolab/research/ResearchVoiceProcessor;->lastProcess:J

    .line 64
    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    array-length v3, p0

    invoke-virtual {v0, p0, v2, v3, p1}, Lcom/zellolab/research/ResearchVoiceMarquee;->process([SIII)[S

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object p0

    .line 65
    :cond_2
    :try_start_1
    sget-object v3, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    sget v4, Lcom/zellolab/research/ResearchVoiceProcessor;->mode:I

    sget v6, Lcom/zellolab/research/ResearchVoiceProcessor;->seed:I

    sget v7, Lcom/zellolab/research/ResearchVoiceProcessor;->effect:I

    sget v8, Lcom/zellolab/research/ResearchVoiceProcessor;->strength:I

    sget v9, Lcom/zellolab/research/ResearchVoiceProcessor;->output:I

    sget v10, Lcom/zellolab/research/ResearchVoiceProcessor;->amount:I

    sget-object v0, Lcom/zellolab/research/ResearchVoiceProcessor;->tunings:[Lcom/zellolab/research/ResearchVoiceParameters;

    sget v5, Lcom/zellolab/research/ResearchVoiceProcessor;->mode:I

    aget-object v11, v0, v5

    move v5, p1

    invoke-virtual/range {v3 .. v11}, Lcom/zellolab/research/ResearchVoiceSession;->configure(IIIIIIILcom/zellolab/research/ResearchVoiceParameters;)V

    .line 66
    sget-object p1, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    array-length v0, p0

    invoke-virtual {p1, p0, v2, v0}, Lcom/zellolab/research/ResearchVoiceSession;->process([SII)[S

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v1

    return-object p0

    .line 58
    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 59
    :cond_3
    :goto_0
    monitor-exit v1

    return-object p0
.end method

.method public static declared-synchronized setMode(I)V
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 47
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->close()V

    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    .line 48
    const/16 v1, 0x29

    if-ne p0, v1, :cond_1

    invoke-static {}, Lcom/zellolab/research/ResearchVoiceFormant;->prepare()V

    .line 49
    :cond_1
    invoke-static {p0}, Lcom/zellolab/research/ResearchVoiceCatalog;->valid(I)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    sput p0, Lcom/zellolab/research/ResearchVoiceProcessor;->mode:I

    .line 50
    sget-object p0, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    invoke-virtual {p0}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 51
    monitor-exit v0

    return-void

    .line 46
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized setProfile(I)V
    .locals 1

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 45
    :try_start_0
    sput p0, Lcom/zellolab/research/ResearchVoiceProcessor;->seed:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 45
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized settings(IIII)V
    .locals 1

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 53
    :try_start_0
    sput p0, Lcom/zellolab/research/ResearchVoiceProcessor;->effect:I

    sput p1, Lcom/zellolab/research/ResearchVoiceProcessor;->strength:I

    sput p2, Lcom/zellolab/research/ResearchVoiceProcessor;->output:I

    sput p3, Lcom/zellolab/research/ResearchVoiceProcessor;->amount:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 54
    monitor-exit v0

    return-void

    .line 52
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized startMarquee(I[IIII)V
    .locals 5

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 38
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->close()V

    :cond_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    .line 39
    array-length v1, p1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget v3, p1, v2

    const/16 v4, 0x29

    if-ne v3, v4, :cond_1

    invoke-static {}, Lcom/zellolab/research/ResearchVoiceFormant;->prepare()V

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 40
    :cond_2
    :goto_1
    sput p0, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeSelected:I

    invoke-virtual {p1}, [I->clone()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [I

    sput-object p0, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueePool:[I

    sput p2, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeSpeed:I

    sput p3, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeDepth:I

    sput p4, Lcom/zellolab/research/ResearchVoiceProcessor;->marqueeRandom:I

    .line 41
    invoke-static {}, Lcom/zellolab/research/ResearchVoiceProcessor;->makeMarquee()Lcom/zellolab/research/ResearchVoiceMarquee;

    move-result-object p0

    sput-object p0, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 42
    monitor-exit v0

    return-void

    .line 37
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static declared-synchronized stopMarquee()V
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 34
    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->close()V

    :cond_0
    const/4 v1, 0x0

    sput-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->marquee:Lcom/zellolab/research/ResearchVoiceMarquee;

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->LIVE:Lcom/zellolab/research/ResearchVoiceSession;

    invoke-virtual {v1}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    .line 34
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method static declared-synchronized tuning(ILcom/zellolab/research/ResearchVoiceParameters;)V
    .locals 2

    const-class v0, Lcom/zellolab/research/ResearchVoiceProcessor;

    monitor-enter v0

    .line 56
    if-ltz p0, :cond_0

    :try_start_0
    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->tunings:[Lcom/zellolab/research/ResearchVoiceParameters;

    array-length v1, v1

    if-ge p0, v1, :cond_0

    sget-object v1, Lcom/zellolab/research/ResearchVoiceProcessor;->tunings:[Lcom/zellolab/research/ResearchVoiceParameters;

    aput-object p1, v1, p0

    goto :goto_0

    .line 55
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    .line 57
    :cond_0
    :goto_0
    monitor-exit v0

    return-void
.end method
