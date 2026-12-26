.class public final Lcom/zellolab/research/ResearchVoiceMarquee;
.super Ljava/lang/Object;
.source "ResearchVoiceMarquee.java"


# instance fields
.field private volatile active:I

.field private final amounts:[I

.field private final bag:[I

.field private bagAt:I

.field private final baseAmount:I

.field private final baseEffect:I

.field private final buffers:[[S

.field private final effects:[I

.field private final engines:[Lcom/zellolab/research/ResearchVoiceSession;

.field private fade:I

.field private frames:J

.field private final gain:I

.field private volatile held:Z

.field private final histogram:[J

.field private final initial:I

.field private max:J

.field private nanos:J

.field private overruns:J

.field private final pool:[I

.field private final profile:I

.field private random:I

.field private final randomSeed:I

.field private rate:I

.field private ready:Z

.field private final speed:I

.field private final steps:[I

.field private final strength:I

.field private switches:J

.field private totalSamples:J

.field private transition:Z

.field private transitionAt:I

.field private untilAmount:J

.field private untilTone:J

.field private untilVoice:J

.field private final variants:[[Lcom/zellolab/research/ResearchVoiceParameters;

.field private final variation:I

.field private final voices:[I

.field private warm:I


# direct methods
.method public constructor <init>(IIIIII[Lcom/zellolab/research/ResearchVoiceParameters;[IIII)V
    .locals 16

    .line 19
    move-object/from16 v0, p0

    move-object/from16 v1, p7

    move-object/from16 v2, p8

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 5
    const/4 v3, 0x2

    new-array v4, v3, [Lcom/zellolab/research/ResearchVoiceSession;

    new-instance v5, Lcom/zellolab/research/ResearchVoiceSession;

    invoke-direct {v5}, Lcom/zellolab/research/ResearchVoiceSession;-><init>()V

    const/4 v6, 0x0

    aput-object v5, v4, v6

    new-instance v5, Lcom/zellolab/research/ResearchVoiceSession;

    invoke-direct {v5}, Lcom/zellolab/research/ResearchVoiceSession;-><init>()V

    const/4 v7, 0x1

    aput-object v5, v4, v7

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    .line 6
    const/16 v4, 0x100

    new-array v5, v4, [S

    new-array v4, v4, [S

    filled-new-array {v5, v4}, [[S

    move-result-object v4

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    .line 7
    new-array v4, v3, [I

    const/16 v5, 0x8

    aput v5, v4, v7

    const/16 v8, 0x2a

    aput v8, v4, v6

    const-class v9, Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-static {v9, v4}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [[Lcom/zellolab/research/ResearchVoiceParameters;

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variants:[[Lcom/zellolab/research/ResearchVoiceParameters;

    .line 10
    new-array v4, v3, [I

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->effects:[I

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->amounts:[I

    new-array v4, v3, [I

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->steps:[I

    .line 11
    const/16 v4, 0x80

    new-array v4, v4, [J

    iput-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->histogram:[J

    .line 20
    move/from16 v4, p2

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->profile:I

    move/from16 v4, p4

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->strength:I

    move/from16 v4, p5

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->gain:I

    move/from16 v4, p3

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseEffect:I

    move/from16 v4, p6

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseAmount:I

    .line 21
    const/16 v4, 0x2ee0

    move/from16 v9, p9

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/16 v9, 0x320

    invoke-static {v9, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->speed:I

    const/16 v4, 0x64

    move/from16 v9, p10

    invoke-static {v4, v9}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    .line 22
    invoke-static/range {p1 .. p1}, Lcom/zellolab/research/ResearchVoiceCatalog;->valid(I)Z

    move-result v4

    if-eqz v4, :cond_0

    if-eqz p1, :cond_0

    move/from16 v4, p1

    goto :goto_0

    :cond_0
    move v4, v7

    :goto_0
    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->initial:I

    .line 23
    if-nez p11, :cond_1

    const/16 v4, 0x49

    goto :goto_1

    :cond_1
    move/from16 v4, p11

    :goto_1
    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->randomSeed:I

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->randomSeed:I

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    .line 24
    new-array v4, v8, [Z

    .line 25
    if-eqz v2, :cond_3

    array-length v9, v2

    move v10, v6

    move v11, v10

    :goto_2
    if-ge v10, v9, :cond_4

    aget v12, v2, v10

    if-lez v12, :cond_2

    if-ge v12, v8, :cond_2

    invoke-static {v12}, Lcom/zellolab/research/ResearchVoiceCatalog;->valid(I)Z

    move-result v13

    if-eqz v13, :cond_2

    aget-boolean v13, v4, v12

    if-nez v13, :cond_2

    aput-boolean v7, v4, v12

    add-int/lit8 v11, v11, 0x1

    :cond_2
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_3
    move v11, v6

    .line 26
    :cond_4
    if-nez v11, :cond_5

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->initial:I

    aput-boolean v7, v4, v2

    move v11, v7

    .line 27
    :cond_5
    new-array v2, v11, [I

    iput-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    move v9, v6

    move v2, v7

    :goto_3
    if-ge v2, v8, :cond_7

    aget-boolean v10, v4, v2

    if-eqz v10, :cond_6

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    add-int/lit8 v11, v9, 0x1

    aput v2, v10, v9

    move v9, v11

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 28
    :cond_7
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    invoke-virtual {v2}, [I->clone()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [I

    iput-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    array-length v2, v2

    iput v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->bagAt:I

    .line 30
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    array-length v4, v2

    move v8, v6

    :goto_4
    if-ge v8, v4, :cond_a

    aget v9, v2, v8

    .line 31
    if-eqz v1, :cond_8

    array-length v10, v1

    if-ge v9, v10, :cond_8

    aget-object v10, v1, v9

    if-eqz v10, :cond_8

    aget-object v10, v1, v9

    goto :goto_5

    :cond_8
    invoke-static {v9}, Lcom/zellolab/research/ResearchVoiceParameters;->factory(I)Lcom/zellolab/research/ResearchVoiceParameters;

    move-result-object v10

    .line 32
    :goto_5
    move v11, v6

    :goto_6
    if-ge v11, v5, :cond_9

    .line 33
    invoke-virtual {v10}, Lcom/zellolab/research/ResearchVoiceParameters;->copy()[I

    move-result-object v12

    .line 34
    const/16 v13, 0x96

    invoke-direct {v0, v12, v6, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/4 v13, 0x3

    invoke-direct {v0, v12, v7, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    invoke-direct {v0, v12, v3, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    invoke-direct {v0, v12, v13, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    .line 35
    const/16 v14, 0x9

    const/16 v15, 0x14

    invoke-direct {v0, v12, v14, v15}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v14, 0xa

    invoke-direct {v0, v12, v14, v15}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v14, 0xb

    invoke-direct {v0, v12, v14, v15}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v14, 0xc

    const/16 v5, 0x3c

    invoke-direct {v0, v12, v14, v5}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v5, 0xd

    invoke-direct {v0, v12, v5, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    .line 36
    const/16 v5, 0xe

    const/16 v13, 0x19

    invoke-direct {v0, v12, v5, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v5, 0xf

    invoke-direct {v0, v12, v5, v3}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v5, 0x10

    invoke-direct {v0, v12, v5, v15}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v5, 0x12

    const/16 v13, 0x12c

    invoke-direct {v0, v12, v5, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    const/16 v5, 0x13

    const/16 v13, 0x1f4

    invoke-direct {v0, v12, v5, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->vary([III)V

    .line 37
    iget-object v5, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variants:[[Lcom/zellolab/research/ResearchVoiceParameters;

    aget-object v5, v5, v9

    new-instance v13, Lcom/zellolab/research/ResearchVoiceParameters;

    invoke-direct {v13, v12}, Lcom/zellolab/research/ResearchVoiceParameters;-><init>([I)V

    aput-object v13, v5, v11

    .line 32
    add-int/lit8 v11, v11, 0x1

    const/16 v5, 0x8

    goto :goto_6

    .line 30
    :cond_9
    add-int/lit8 v8, v8, 0x1

    const/16 v5, 0x8

    goto :goto_4

    .line 40
    :cond_a
    iget v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->randomSeed:I

    iput v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    const/4 v2, -0x1

    invoke-direct {v0, v2}, Lcom/zellolab/research/ResearchVoiceMarquee;->nextVoice(I)I

    move-result v2

    aput v2, v1, v6

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    aget v2, v2, v6

    aput v2, v1, v7

    .line 41
    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->effects:[I

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseEffect:I

    aput v2, v1, v6

    iget-object v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->amounts:[I

    iget v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseAmount:I

    aput v2, v1, v6

    .line 42
    return-void
.end method

.method private configure(I)V
    .locals 10

    .line 57
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    aget-object v1, v0, p1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    aget v2, v0, p1

    iget v3, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    iget v4, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->profile:I

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->effects:[I

    aget v5, v0, p1

    iget v6, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->strength:I

    iget v7, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->gain:I

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->amounts:[I

    aget v8, v0, p1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->variants:[[Lcom/zellolab/research/ResearchVoiceParameters;

    iget-object v9, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    aget v9, v9, p1

    aget-object v0, v0, v9

    iget-object v9, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->steps:[I

    aget p1, v9, p1

    aget-object v9, v0, p1

    invoke-virtual/range {v1 .. v9}, Lcom/zellolab/research/ResearchVoiceSession;->configure(IIIIIIILcom/zellolab/research/ResearchVoiceParameters;)V

    .line 58
    return-void
.end method

.method private dwell()J
    .locals 2

    .line 55
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->speed:I

    const/16 v1, 0x29

    invoke-direct {p0, v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x50

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x64

    invoke-direct {p0, v0}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v0

    return-wide v0
.end method

.method private interval(I)J
    .locals 4

    .line 54
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    int-to-long v0, v0

    int-to-long v2, p1

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    const-wide/16 v2, 0x1

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method private next(I)I
    .locals 2

    .line 44
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    shl-int/lit8 v1, v1, 0xd

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    ushr-int/lit8 v1, v1, 0x11

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    shl-int/lit8 v1, v1, 0x5

    xor-int/2addr v0, v1

    iput v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->random:I

    const v1, 0x7fffffff

    and-int/2addr v0, v1

    rem-int/2addr v0, p1

    return v0
.end method

.method private nextVoice(I)I
    .locals 7

    .line 46
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bagAt:I

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    array-length v1, v1

    if-ne v0, v1, :cond_2

    .line 47
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->pool:[I

    array-length v2, v2

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 48
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    array-length v0, v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    :goto_0
    if-lez v0, :cond_0

    add-int/lit8 v2, v0, 0x1

    invoke-direct {p0, v2}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v2

    iget-object v4, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aget v4, v4, v0

    iget-object v5, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    iget-object v6, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aget v6, v6, v2

    aput v6, v5, v0

    iget-object v5, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aput v4, v5, v2

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 49
    :cond_0
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    array-length v0, v0

    if-le v0, v1, :cond_1

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aget v0, v0, v3

    if-ne v0, p1, :cond_1

    iget-object p1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aget p1, p1, v3

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aget v2, v2, v1

    aput v2, v0, v3

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    aput p1, v0, v1

    .line 50
    :cond_1
    iput v3, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bagAt:I

    .line 52
    :cond_2
    iget-object p1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bag:[I

    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bagAt:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->bagAt:I

    aget p1, p1, v0

    return p1
.end method

.method private percentile(I)J
    .locals 8

    .line 111
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->frames:J

    int-to-long v2, p1

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x63

    add-long/2addr v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    iget-wide v2, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->frames:J

    const-wide/16 v4, 0x0

    cmp-long p1, v2, v4

    if-nez p1, :cond_0

    return-wide v4

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const/16 v2, 0x80

    if-ge p1, v2, :cond_3

    iget-object v2, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->histogram:[J

    aget-wide v6, v2, p1

    add-long/2addr v4, v6

    cmp-long v2, v4, v0

    if-ltz v2, :cond_2

    const/16 v0, 0x7f

    if-ne p1, v0, :cond_1

    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    goto :goto_1

    :cond_1
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    add-int/lit8 p1, p1, 0x1

    int-to-long v2, p1

    const-wide/32 v4, 0x3d090

    mul-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    :goto_1
    return-wide v0

    :cond_2
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_3
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    return-wide v0
.end method

.method private vary([III)V
    .locals 2

    .line 43
    iget v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    mul-int/2addr p3, v0

    div-int/lit8 p3, p3, 0x64

    aget v0, p1, p2

    if-nez p3, :cond_0

    const/4 p3, 0x0

    goto :goto_0

    :cond_0
    mul-int/lit8 v1, p3, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-direct {p0, v1}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v1

    sub-int p3, v1, p3

    :goto_0
    add-int/2addr v0, p3

    aput v0, p1, p2

    return-void
.end method


# virtual methods
.method public close()V
    .locals 2

    .line 59
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceSession;->close()V

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceSession;->close()V

    return-void
.end method

.method public currentMode()I
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    iget v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget v0, v0, v1

    return v0
.end method

.method public held()Z
    .locals 1

    .line 64
    iget-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    return v0
.end method

.method public hold(Z)V
    .locals 0

    .line 63
    iput-boolean p1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    return-void
.end method

.method public metrics()[J
    .locals 18

    .line 112
    move-object/from16 v0, p0

    iget-wide v1, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->frames:J

    iget-wide v3, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->totalSamples:J

    iget-wide v5, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->nanos:J

    iget-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    iget-wide v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->overruns:J

    const/16 v11, 0x32

    invoke-direct {v0, v11}, Lcom/zellolab/research/ResearchVoiceMarquee;->percentile(I)J

    move-result-wide v11

    const/16 v13, 0x5f

    invoke-direct {v0, v13}, Lcom/zellolab/research/ResearchVoiceMarquee;->percentile(I)J

    move-result-wide v13

    const/16 v15, 0x63

    invoke-direct {v0, v15}, Lcom/zellolab/research/ResearchVoiceMarquee;->percentile(I)J

    move-result-wide v15

    const/16 v0, 0xa

    new-array v0, v0, [J

    const/16 v17, 0x0

    aput-wide v1, v0, v17

    const/4 v1, 0x1

    aput-wide v3, v0, v1

    const/4 v1, 0x2

    aput-wide v5, v0, v1

    const/4 v1, 0x3

    aput-wide v7, v0, v1

    const/4 v1, 0x4

    aput-wide v9, v0, v1

    const/4 v1, 0x5

    const-wide/16 v2, 0x0

    aput-wide v2, v0, v1

    const/4 v1, 0x6

    aput-wide v2, v0, v1

    const/4 v1, 0x7

    aput-wide v11, v0, v1

    const/16 v1, 0x8

    aput-wide v13, v0, v1

    const/16 v1, 0x9

    aput-wide v15, v0, v1

    return-object v0
.end method

.method public process([SIII)[S
    .locals 20

    .line 67
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    if-eqz v1, :cond_1a

    if-nez v3, :cond_0

    goto/16 :goto_a

    .line 68
    :cond_0
    if-ltz v2, :cond_19

    if-ltz v3, :cond_19

    array-length v5, v1

    sub-int/2addr v5, v3

    if-gt v2, v5, :cond_19

    .line 69
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    const/16 v7, 0x1f40

    if-lt v4, v7, :cond_1

    const v7, 0x17700

    if-gt v4, v7, :cond_1

    goto :goto_0

    :cond_1
    const/16 v4, 0x3e80

    .line 70
    :goto_0
    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->ready:Z

    const/16 v8, 0x1ae

    const/16 v9, 0x118

    const-wide/16 v10, 0x0

    const/4 v12, 0x1

    const/4 v13, 0x0

    if-eqz v7, :cond_2

    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    if-eq v7, v4, :cond_6

    .line 71
    :cond_2
    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    if-eq v7, v4, :cond_3

    move v7, v12

    goto :goto_1

    :cond_3
    move v7, v13

    :goto_1
    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    const/16 v4, 0x50

    invoke-direct {v0, v4}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v14

    long-to-int v14, v14

    iput v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->warm:I

    invoke-direct {v0, v4}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v14

    long-to-int v4, v14

    iput v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->fade:I

    .line 72
    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    aget-object v4, v4, v13

    invoke-virtual {v4}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    iget-object v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    aget-object v4, v4, v12

    invoke-virtual {v4}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    iput-boolean v13, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    iput-boolean v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->ready:Z

    .line 73
    if-nez v7, :cond_4

    iget-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    cmp-long v4, v14, v10

    if-gtz v4, :cond_5

    :cond_4
    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceMarquee;->dwell()J

    move-result-wide v14

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    :cond_5
    invoke-direct {v0, v9}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v14

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    invoke-direct {v0, v8}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v14

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    .line 74
    iget v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    invoke-direct {v0, v4}, Lcom/zellolab/research/ResearchVoiceMarquee;->configure(I)V

    .line 76
    :cond_6
    add-int v4, v2, v3

    .line 77
    nop

    :goto_2
    if-ge v2, v4, :cond_17

    .line 78
    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    move-wide/from16 v16, v10

    const/16 v10, 0x1f

    const/16 v11, 0x8

    if-nez v7, :cond_9

    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-nez v7, :cond_9

    iget-wide v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    cmp-long v8, v8, v16

    if-gtz v8, :cond_9

    .line 79
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    rsub-int/lit8 v8, v8, 0x1

    iget-object v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->voices:[I

    iget v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget v7, v7, v14

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->nextVoice(I)I

    move-result v7

    aput v7, v9, v8

    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->steps:[I

    invoke-direct {v0, v11}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v9

    aput v9, v7, v8

    .line 80
    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->effects:[I

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    if-nez v9, :cond_7

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseEffect:I

    goto :goto_3

    :cond_7
    const/16 v9, 0xb

    invoke-direct {v0, v9}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v9

    :goto_3
    aput v9, v7, v8

    .line 81
    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->amounts:[I

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    if-nez v9, :cond_8

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseAmount:I

    goto :goto_4

    :cond_8
    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseAmount:I

    invoke-direct {v0, v10}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v14

    add-int/2addr v9, v14

    add-int/lit8 v9, v9, -0xf

    const/16 v14, 0x41

    invoke-static {v14, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v13, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_4
    aput v9, v7, v8

    .line 82
    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    invoke-direct {v0, v8}, Lcom/zellolab/research/ResearchVoiceMarquee;->configure(I)V

    iput-boolean v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    iput v13, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    .line 84
    :cond_9
    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    if-nez v7, :cond_a

    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-nez v7, :cond_a

    iget-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    cmp-long v7, v7, v16

    if-gtz v7, :cond_a

    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->steps:[I

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    invoke-direct {v0, v11}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v9

    aput v9, v7, v8

    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->configure(I)V

    const/16 v7, 0x1f4

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v7

    add-int/lit16 v7, v7, 0xfa

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v7

    iput-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    .line 85
    :cond_a
    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    if-nez v7, :cond_c

    iget-boolean v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-nez v7, :cond_c

    iget-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    cmp-long v7, v7, v16

    if-gtz v7, :cond_c

    .line 86
    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->amounts:[I

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->baseAmount:I

    iget v11, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    const/16 v14, 0x64

    if-nez v11, :cond_b

    move v10, v13

    goto :goto_5

    :cond_b
    invoke-direct {v0, v10}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v10

    add-int/lit8 v10, v10, -0xf

    iget v11, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->variation:I

    mul-int/2addr v10, v11

    div-int/2addr v10, v14

    :goto_5
    add-int/2addr v9, v10

    invoke-static {v14, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v13, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    aput v9, v7, v8

    .line 87
    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->configure(I)V

    const/16 v7, 0x28a

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->next(I)I

    move-result v7

    add-int/lit16 v7, v7, 0x190

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v7

    iput-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    .line 89
    :cond_c
    const/16 v7, 0x100

    sub-int v8, v4, v2

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 90
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-eqz v8, :cond_d

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->warm:I

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->fade:I

    add-int/2addr v8, v9

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    sub-int/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(II)I

    move-result v7

    move v11, v12

    goto :goto_6

    .line 91
    :cond_d
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    if-nez v8, :cond_e

    int-to-long v7, v7

    iget-wide v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    iget-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    move v11, v12

    iget-wide v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    invoke-static {v14, v15, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v12

    invoke-static {v9, v10, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    const-wide/16 v12, 0x1

    invoke-static {v12, v13, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v9

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    goto :goto_6

    :cond_e
    move v11, v12

    .line 92
    :goto_6
    iget-object v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget-object v8, v8, v9

    const/4 v9, 0x0

    invoke-static {v1, v2, v8, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 93
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-eqz v8, :cond_f

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    rsub-int/lit8 v12, v10, 0x1

    aget-object v8, v8, v12

    invoke-static {v1, v2, v8, v9, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 94
    :cond_f
    iget-object v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget-object v8, v8, v10

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget-object v10, v10, v12

    invoke-virtual {v8, v10, v9, v7}, Lcom/zellolab/research/ResearchVoiceSession;->process([SII)[S

    .line 95
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-eqz v8, :cond_10

    iget-object v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    rsub-int/lit8 v12, v9, 0x1

    aget-object v8, v8, v12

    iget-object v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    rsub-int/lit8 v12, v10, 0x1

    aget-object v9, v9, v12

    const/4 v10, 0x0

    invoke-virtual {v8, v9, v10, v7}, Lcom/zellolab/research/ResearchVoiceSession;->process([SII)[S

    .line 96
    :cond_10
    const/4 v9, 0x0

    :goto_7
    if-ge v9, v7, :cond_13

    .line 97
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, 0x0

    if-eqz v8, :cond_11

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    add-int/2addr v8, v9

    iget v13, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->warm:I

    sub-int/2addr v8, v13

    int-to-float v8, v8

    iget v13, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->fade:I

    sub-int/2addr v13, v11

    invoke-static {v11, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v8, v13

    invoke-static {v10, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    invoke-static {v12, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    goto :goto_8

    :cond_11
    move v8, v12

    .line 99
    :goto_8
    add-int v13, v2, v9

    iget-object v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v15, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget-object v14, v14, v15

    aget-short v14, v14, v9

    int-to-float v14, v14

    sub-float/2addr v10, v8

    mul-float/2addr v14, v10

    iget-boolean v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-eqz v10, :cond_12

    iget-object v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->buffers:[[S

    iget v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    const/4 v11, 0x1

    rsub-int/lit8 v12, v12, 0x1

    aget-object v10, v10, v12

    aget-short v10, v10, v9

    int-to-float v10, v10

    mul-float v12, v10, v8

    :cond_12
    add-float/2addr v14, v12

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v8

    int-to-short v8, v8

    aput-short v8, v1, v13

    .line 96
    add-int/lit8 v9, v9, 0x1

    const/4 v11, 0x1

    goto :goto_7

    .line 101
    :cond_13
    add-int/2addr v2, v7

    iget-wide v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->totalSamples:J

    int-to-long v12, v7

    add-long/2addr v8, v12

    iput-wide v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->totalSamples:J

    .line 102
    iget-boolean v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    if-eqz v8, :cond_15

    .line 103
    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    add-int/2addr v8, v7

    iput v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    .line 104
    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transitionAt:I

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->warm:I

    iget v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->fade:I

    add-int/2addr v8, v9

    if-ne v7, v8, :cond_14

    iget-object v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    iget v8, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    aget-object v7, v7, v8

    invoke-virtual {v7}, Lcom/zellolab/research/ResearchVoiceSession;->close()V

    iget v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    const/4 v11, 0x1

    rsub-int/lit8 v12, v7, 0x1

    iput v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->active:I

    const/4 v9, 0x0

    iput-boolean v9, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    iget-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->switches:J

    const-wide/16 v18, 0x1

    add-long v7, v7, v18

    iput-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->switches:J

    invoke-direct {v0}, Lcom/zellolab/research/ResearchVoiceMarquee;->dwell()J

    move-result-wide v7

    iput-wide v7, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    const/16 v7, 0x118

    invoke-direct {v0, v7}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v12

    iput-wide v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    const/16 v8, 0x1ae

    invoke-direct {v0, v8}, Lcom/zellolab/research/ResearchVoiceMarquee;->interval(I)J

    move-result-wide v12

    iput-wide v12, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    goto :goto_9

    :cond_14
    const/16 v7, 0x118

    const/16 v8, 0x1ae

    const/4 v9, 0x0

    const/4 v11, 0x1

    goto :goto_9

    .line 105
    :cond_15
    const/16 v7, 0x118

    const/16 v8, 0x1ae

    const/4 v9, 0x0

    const/4 v11, 0x1

    iget-boolean v10, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->held:Z

    if-nez v10, :cond_16

    iget-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    sub-long/2addr v14, v12

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilVoice:J

    iget-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    sub-long/2addr v14, v12

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilTone:J

    iget-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    sub-long/2addr v14, v12

    iput-wide v14, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->untilAmount:J

    .line 106
    :cond_16
    :goto_9
    move v13, v9

    move v12, v11

    move-wide/from16 v10, v16

    move v9, v7

    goto/16 :goto_2

    .line 107
    :cond_17
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->frames:J

    const-wide/16 v18, 0x1

    add-long v4, v4, v18

    iput-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->frames:J

    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->nanos:J

    add-long/2addr v4, v7

    iput-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->nanos:J

    iget-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    invoke-static {v4, v5, v7, v8}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    iput-wide v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->max:J

    .line 108
    iget-object v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->histogram:[J

    const-wide/32 v4, 0x3d090

    div-long v4, v7, v4

    const-wide/16 v9, 0x7f

    invoke-static {v9, v10, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v4, v4

    aget-wide v5, v2, v4

    const-wide/16 v18, 0x1

    add-long v5, v5, v18

    aput-wide v5, v2, v4

    int-to-long v2, v3

    const-wide/32 v4, 0x3b9aca00

    mul-long/2addr v2, v4

    iget v4, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->rate:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    cmp-long v2, v7, v2

    if-lez v2, :cond_18

    iget-wide v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->overruns:J

    const-wide/16 v18, 0x1

    add-long v2, v2, v18

    iput-wide v2, v0, Lcom/zellolab/research/ResearchVoiceMarquee;->overruns:J

    .line 109
    :cond_18
    return-object v1

    .line 68
    :cond_19
    new-instance v1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {v1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw v1

    .line 67
    :cond_1a
    :goto_a
    return-object v1
.end method

.method public resetStream()V
    .locals 2

    .line 65
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->ready:Z

    iput-boolean v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->transition:Z

    iget-object v1, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    iget-object v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->engines:[Lcom/zellolab/research/ResearchVoiceSession;

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/zellolab/research/ResearchVoiceSession;->resetStream()V

    return-void
.end method

.method public samplePosition()J
    .locals 2

    .line 61
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->totalSamples:J

    return-wide v0
.end method

.method public switches()J
    .locals 2

    .line 62
    iget-wide v0, p0, Lcom/zellolab/research/ResearchVoiceMarquee;->switches:J

    return-wide v0
.end method
