.class public Lcom/android/mms/ui/ComposeMessageActivity;
.super Landroid/app/Activity;
.source "ComposeMessageActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Lcom/android/mms/data/WorkingMessage$MessageStatusListener;
.implements Lcom/android/mms/data/Contact$UpdateListener;
.implements Lcom/android/mms/ui/zoom/ZoomGestureOverlayView$IZoomListener;
.implements Landroid/widget/MenuBar$MenuBarListener;
.implements Landroid/content/DialogInterface$OnDismissListener;
.implements Lcom/android/ex/chips/RecipientEditTextView$RecipientChipInvalidDialogListener;
.implements Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;
.implements Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/mms/ui/ComposeMessageActivity$10;,
        Lcom/android/mms/ui/ComposeMessageActivity$11;,
        Lcom/android/mms/ui/ComposeMessageActivity$12;,
        Lcom/android/mms/ui/ComposeMessageActivity$13;,
        Lcom/android/mms/ui/ComposeMessageActivity$14;,
        Lcom/android/mms/ui/ComposeMessageActivity$15;,
        Lcom/android/mms/ui/ComposeMessageActivity$16;,
        Lcom/android/mms/ui/ComposeMessageActivity$17;,
        Lcom/android/mms/ui/ComposeMessageActivity$18;,
        Lcom/android/mms/ui/ComposeMessageActivity$19;,
        Lcom/android/mms/ui/ComposeMessageActivity$1;,
        Lcom/android/mms/ui/ComposeMessageActivity$20;,
        Lcom/android/mms/ui/ComposeMessageActivity$21;,
        Lcom/android/mms/ui/ComposeMessageActivity$22;,
        Lcom/android/mms/ui/ComposeMessageActivity$23;,
        Lcom/android/mms/ui/ComposeMessageActivity$2;,
        Lcom/android/mms/ui/ComposeMessageActivity$3;,
        Lcom/android/mms/ui/ComposeMessageActivity$4;,
        Lcom/android/mms/ui/ComposeMessageActivity$5;,
        Lcom/android/mms/ui/ComposeMessageActivity$6;,
        Lcom/android/mms/ui/ComposeMessageActivity$7;,
        Lcom/android/mms/ui/ComposeMessageActivity$8;,
        Lcom/android/mms/ui/ComposeMessageActivity$9;,
        Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;,
        Lcom/android/mms/ui/ComposeMessageActivity$DeleteMessageListener;,
        Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;,
        Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;,
        Lcom/android/mms/ui/ComposeMessageActivity$IMMSUpdateProgressBar;,
        Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;,
        Lcom/android/mms/ui/ComposeMessageActivity$SendIgnoreInvalidRecipientListener;,
        Lcom/android/mms/ui/ComposeMessageActivity$TemplateSelectListener;
    }
.end annotation


# static fields
.field private static BROADCAST_DATA_SCHEME:Ljava/lang/String;

.field private static FILE_PATH_COLUMN:Ljava/lang/String;

.field private static final SUBJECT_MAX_LENGTH:I

.field private static URI_HOST_MEDIA:Ljava/lang/String;

.field private static URI_SCHEME_CONTENT:Ljava/lang/String;

.field private static mActionBarColor:I

.field private static final mAudioUri:Ljava/lang/String;

.field private static mCurrentSelectedCursor:Landroid/database/Cursor;

.field public static mHaveRecipients:Z

.field private static final mImageUri:Ljava/lang/String;

.field private static mIsNewMessageUi:Z

.field public static mMenuBar:Landroid/widget/MenuBar;

.field public static mRemoveDialogMenuBar:Landroid/widget/MenuBar;

.field private static mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

.field private static mSendContactColor:I

.field private static final mVideoUri:Ljava/lang/String;

.field private static sDefaultContactImage:Landroid/graphics/drawable/Drawable;

.field private static sEmptyContactList:Lcom/android/mms/data/ContactList;

.field private static sPrimaryColorDark:I


# instance fields
.field private final AUDIO_TYPE:Ljava/lang/String;

.field private ChooseAttachDialog:Landroid/app/AlertDialog;

.field private ChooseAttachMode:I

.field private ChooseImageDialog:Landroid/app/AlertDialog;

.field private ChooseImageMode:I

.field private ChooseVideoDialog:Landroid/app/AlertDialog;

.field private ChooseVideoMode:I

.field private final DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field private DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

.field private Draftitems:[Ljava/lang/String;

.field private final ErrorDialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

.field private final IMAGE_TYPE:Ljava/lang/String;

.field private final MAX_DURATION:I

.field private final POST_DELAY:I

.field private SaveDraftDialog:Landroid/app/AlertDialog;

.field private SaveDraftMode:I

.field private final VCARD_TYPE:Ljava/lang/String;

.field private final VIDEO_TYPE:Ljava/lang/String;

.field private attachsizeTemp:I

.field private isAvoidingSavingDraft:Z

.field private isFirstQuery:Z

.field private isLocked:Z

.field private mAccentColor:I

.field private mAddAttachmentButton:Landroid/widget/LinearLayout;

.field private mAddAttachmentHandler:Landroid/os/Handler;

.field private mAddContactIntent:Landroid/content/Intent;

.field private mAirplaneModeBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private final mAirplaneModeFilter:Landroid/content/IntentFilter;

.field private mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

.field private mAttach_type:Ljava/lang/String;

.field private mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

.field private final mAttachmentEditorHandler:Landroid/os/Handler;

.field private mAttachmentEditorScrollView:Landroid/view/View;

.field private mAttachmentPager:Landroid/support/v4/view/ViewPager;

.field private mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

.field private final mAttachmentPagerChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

.field private mAttachmentSelector:Landroid/view/View;

.field private mAttachmentSize:Landroid/widget/TextView;

.field private mAttachmentViewer:Landroid/widget/RelativeLayout;

.field private mAudioManager:Landroid/media/AudioManager;

.field private mAvailabilityfetchHandler:Landroid/os/Handler;

.field private mAvatarDrawable:Landroid/graphics/drawable/Drawable;

.field private mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

.field private mBodyString:Ljava/lang/String;

.field private mBottomPanel:Landroid/view/View;

.field private mCallback:Lorg/codeaurora/presenceserv/IPresenceServiceCB;

.field private mClearButton:Landroid/widget/ImageButton;

.field private mConnection:Landroid/content/ServiceConnection;

.field private mContentResolver:Landroid/content/ContentResolver;

.field private mConversation:Lcom/android/mms/data/Conversation;

.field private mCopyToSimWithToastHandler:Landroid/os/Handler;

.field private mCurrentAttachmentPager:I

.field private final mDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

.field private mDebugRecipients:Ljava/lang/String;

.field private mDeleteMsgId:I

.field private mDeviderView:Landroid/view/View;

.field private mDialog:Landroid/app/Dialog;

.field private mDialogMode:I

.field private mDiscardDialog:Z

.field private mEnablePresence:Z

.field private mErrorDiscardDialog:Z

.field private mExistsRecipientsCount:I

.field private mForwardMessageMode:Z

.field private mFourText:Landroid/widget/TextView;

.field private mHandler:Landroid/os/Handler;

.field private mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

.field private final mHttpProgressFilter:Landroid/content/IntentFilter;

.field private final mHttpProgressReceiver:Landroid/content/BroadcastReceiver;

.field private mId:I

.field private mInAsyncAddAttathProcess:Z

.field private mIndicatorForSimMmsFir:Landroid/widget/ImageView;

.field private mIndicatorForSimMmsSec:Landroid/widget/ImageView;

.field private mIndicatorForSimSmsFir:Landroid/widget/ImageView;

.field private mIndicatorForSimSmsSec:Landroid/widget/ImageView;

.field private mInvalidRecipientDialog:Landroid/app/AlertDialog;

.field private mIsActvityPause:Z

.field private mIsAirplaneModeOn:Z

.field private mIsAttachmentErrorOnSend:Z

.field private mIsBound:Z

.field private mIsChooseDialogShow:Z

.field private mIsCursorHaveData:Z

.field private mIsEnableSelectCopy:Z

.field private mIsKeyboardOpen:Z

.field private mIsLandscape:Z

.field private mIsPickingContact:Z

.field private mIsProcessPickedRecipients:Z

.field private mIsRTL:Z

.field private mIsRemoveDialogShow:Z

.field private mIsReplaceAttachment:Z

.field private mIsRunning:Z

.field private mIsSmsEnabled:Z

.field private mLastItemDeleted:Z

.field private mLastMessageId:J

.field private mLastRecipientCount:I

.field private mLastSmoothScrollPosition:I

.field private mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

.field private mMediaPlayer:Landroid/media/MediaPlayer;

.field private mMediaPlayerPrepared:Z

.field private final mMediaStateReceiver:Landroid/content/BroadcastReceiver;

.field private final mMessageListItemHandler:Landroid/os/Handler;

.field private mMessageText:Landroid/widget/LinearLayout;

.field private mMessagesAndDraftLoaded:Z

.field private mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

.field private mMsgDetailDialog:Landroid/app/AlertDialog;

.field public mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

.field private mMsgListView:Lcom/android/mms/ui/MessageListView;

.field private mMsimDialog:Landroid/app/AlertDialog;

.field private mObjectLock:Ljava/lang/Object;

.field private mOneText:Landroid/widget/TextView;

.field private mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

.field private mRecipientsPickList:Lcom/android/mms/data/ContactList;

.field private final mRecipientsWatcher:Landroid/text/TextWatcher;

.field private mRemoveDialog:Landroid/app/AlertDialog;

.field private mReplyMessageMode:Z

.field private mResendSmsRecipient:Ljava/lang/String;

.field mResetMessageRunnable:Ljava/lang/Runnable;

.field private final mResizeImageCallback:Lcom/android/mms/ui/MessageUtils$ResizeImageResultCallback;

.field private mResizeImageCount:I

.field private mRunnable:Ljava/lang/Runnable;

.field private final mSIMStatusChangeFilter:Landroid/content/IntentFilter;

.field private mSavedScrollPosition:I

.field private mScrollOnSend:Z

.field private mSendButtonMms:Landroid/widget/ImageButton;

.field private mSendButtonMmsText:Landroid/widget/TextView;

.field private mSendButtonMmsViewSec:Landroid/widget/TextView;

.field private mSendButtonSms:Landroid/widget/ImageButton;

.field private mSendButtonSmsViewSec:Landroid/widget/ImageButton;

.field private mSendDiscreetMode:Z

.field private mSendLayoutMmsFir:Landroid/view/View;

.field private mSendLayoutMmsSec:Landroid/view/View;

.field private mSendLayoutSmsFir:Landroid/view/View;

.field private mSendLayoutSmsSec:Landroid/view/View;

.field private mSendMmsSupportViaWiFi:Z

.field private mSendingMessage:Z

.field private mSentMessage:Z

.field private mService:Lorg/codeaurora/presenceserv/IPresenceService;

.field private mShouldLoadDraft:Z

.field private mShowAttachIcon:Z

.field private mShowMobileDataDialog:Landroid/app/TctDialog;

.field private mShowTwoButtons:Z

.field private final mSimBroadcastReceiver:Landroid/content/BroadcastReceiver;

.field private mStatusBarColor:I

.field private final mSubjectEditorWatcher:Landroid/text/TextWatcher;

.field private final mSubjectKeyListener:Landroid/view/View$OnKeyListener;

.field private mSubjectLable:Landroid/widget/TextView;

.field private mSubjectText:Landroid/widget/LinearLayout;

.field private mSubjectTextEditor:Landroid/widget/EditText;

.field private mTempMmsUri:Landroid/net/Uri;

.field private mTempThreadId:J

.field private mTextCounter:Landroid/widget/TextView;

.field private mTextCounterSec:Landroid/widget/TextView;

.field private mTextEditor:Landroid/widget/EditText;

.field private final mTextEditorWatcher:Landroid/text/TextWatcher;

.field private mTextLable:Landroid/widget/TextView;

.field private mThreeImageLine:Landroid/widget/ImageView;

.field private mThreeText:Landroid/widget/TextView;

.field private mTitleText:Landroid/widget/TextView;

.field private mToast:Landroid/widget/Toast;

.field private mToastForDraftSave:Z

.field private mTopPanel:Landroid/view/View;

.field private mTwoImageLine:Landroid/widget/ImageView;

.field private mTwoText:Landroid/widget/TextView;

.field private mUpdateCallBack:Lcom/android/mms/ui/ComposeMessageActivity$IMMSUpdateProgressBar;

.field private mUpdateMmsSizeIndRunnable:Ljava/lang/Runnable;

.field private mUpdateThread:Ljava/lang/Runnable;

.field private mVideoCapable:Z

.field private mWaitingForSubActivity:Z

.field private mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

.field private mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

.field private messageListQueryRunnable:Ljava/lang/Runnable;


# direct methods
.method static synthetic -get0(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/content/DialogInterface$OnKeyListener;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ErrorDialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    return-object v0
.end method

.method static synthetic -get1()I
    .locals 1

    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->SUBJECT_MAX_LENGTH:I

    return v0
.end method

.method static synthetic -get10(Lcom/android/mms/ui/ComposeMessageActivity;)Lorg/codeaurora/presenceserv/IPresenceServiceCB;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCallback:Lorg/codeaurora/presenceserv/IPresenceServiceCB;

    return-object v0
.end method

.method static synthetic -get11(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/ImageButton;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    return-object v0
.end method

.method static synthetic -get12(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/Conversation;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    return-object v0
.end method

.method static synthetic -get15(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentAttachmentPager:I

    return v0
.end method

.method static synthetic -get16(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    return v0
.end method

.method static synthetic -get17(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mErrorDiscardDialog:Z

    return v0
.end method

.method static synthetic -get18(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mExistsRecipientsCount:I

    return v0
.end method

.method static synthetic -get19(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get20(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get21(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mId:I

    return v0
.end method

.method static synthetic -get22(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsActvityPause:Z

    return v0
.end method

.method static synthetic -get23(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAttachmentErrorOnSend:Z

    return v0
.end method

.method static synthetic -get24(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsCursorHaveData:Z

    return v0
.end method

.method static synthetic -get25(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsEnableSelectCopy:Z

    return v0
.end method

.method static synthetic -get26(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsLandscape:Z

    return v0
.end method

.method static synthetic -get27()Z
    .locals 1

    sget-boolean v0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    return v0
.end method

.method static synthetic -get28(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsProcessPickedRecipients:Z

    return v0
.end method

.method static synthetic -get29(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    return v0
.end method

.method static synthetic -get3(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/AttachmentEditor;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    return-object v0
.end method

.method static synthetic -get30(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsReplaceAttachment:Z

    return v0
.end method

.method static synthetic -get31(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastItemDeleted:Z

    return v0
.end method

.method static synthetic -get32(Lcom/android/mms/ui/ComposeMessageActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastMessageId:J

    return-wide v0
.end method

.method static synthetic -get33(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/MediaPlayer;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object v0
.end method

.method static synthetic -get35(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageText:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic -get36(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessagesAndDraftLoaded:Z

    return v0
.end method

.method static synthetic -get37(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MoretAtachmentView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    return-object v0
.end method

.method static synthetic -get38(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/MessageListView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    return-object v0
.end method

.method static synthetic -get39(Lcom/android/mms/ui/ComposeMessageActivity;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mObjectLock:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic -get4(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/view/View;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    return-object v0
.end method

.method static synthetic -get40(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get41(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/RecipientsEditor;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    return-object v0
.end method

.method static synthetic -get42(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/ContactList;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsPickList:Lcom/android/mms/data/ContactList;

    return-object v0
.end method

.method static synthetic -get43(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/text/TextWatcher;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    return-object v0
.end method

.method static synthetic -get44(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/app/AlertDialog;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    return-object v0
.end method

.method static synthetic -get45(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    return v0
.end method

.method static synthetic -get46(Lcom/android/mms/ui/ComposeMessageActivity;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRunnable:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic -get47(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    return v0
.end method

.method static synthetic -get48(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mScrollOnSend:Z

    return v0
.end method

.method static synthetic -get49(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSentMessage:Z

    return v0
.end method

.method static synthetic -get5(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/RelativeLayout;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    return-object v0
.end method

.method static synthetic -get50(Lcom/android/mms/ui/ComposeMessageActivity;)Lorg/codeaurora/presenceserv/IPresenceService;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    return-object v0
.end method

.method static synthetic -get51(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    return v0
.end method

.method static synthetic -get52(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectLable:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get53(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/LinearLayout;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    return-object v0
.end method

.method static synthetic -get54(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic -get55(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/net/Uri;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    return-object v0
.end method

.method static synthetic -get56(Lcom/android/mms/ui/ComposeMessageActivity;)J
    .locals 2

    iget-wide v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempThreadId:J

    return-wide v0
.end method

.method static synthetic -get57(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get58(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get59(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic -get6(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/media/AudioManager;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAudioManager:Landroid/media/AudioManager;

    return-object v0
.end method

.method static synthetic -get60(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextLable:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get61(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/Toast;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    return-object v0
.end method

.method static synthetic -get62(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/widget/TextView;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    return-object v0
.end method

.method static synthetic -get63(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/ComposeMessageActivity$IMMSUpdateProgressBar;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mUpdateCallBack:Lcom/android/mms/ui/ComposeMessageActivity$IMMSUpdateProgressBar;

    return-object v0
.end method

.method static synthetic -get64(Lcom/android/mms/ui/ComposeMessageActivity;)Ljava/lang/Runnable;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mUpdateThread:Ljava/lang/Runnable;

    return-object v0
.end method

.method static synthetic -get65(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoCapable:Z

    return v0
.end method

.method static synthetic -get66(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    return-object v0
.end method

.method static synthetic -get7(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvailabilityfetchHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic -get8(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    return-object v0
.end method

.method static synthetic -get9(Lcom/android/mms/ui/ComposeMessageActivity;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBodyString:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic -set0(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isFirstQuery:Z

    return p1
.end method

.method static synthetic -set10(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAirplaneModeOn:Z

    return p1
.end method

.method static synthetic -set11(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAttachmentErrorOnSend:Z

    return p1
.end method

.method static synthetic -set12(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    return p1
.end method

.method static synthetic -set13(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsCursorHaveData:Z

    return p1
.end method

.method static synthetic -set14(Z)Z
    .locals 0

    sput-boolean p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    return p0
.end method

.method static synthetic -set15(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsProcessPickedRecipients:Z

    return p1
.end method

.method static synthetic -set16(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRemoveDialogShow:Z

    return p1
.end method

.method static synthetic -set17(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastItemDeleted:Z

    return p1
.end method

.method static synthetic -set18(Lcom/android/mms/ui/ComposeMessageActivity;J)J
    .locals 1

    iput-wide p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastMessageId:J

    return-wide p1
.end method

.method static synthetic -set19(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/media/MediaPlayer;)Landroid/media/MediaPlayer;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    return-object p1
.end method

.method static synthetic -set2(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBodyString:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic -set20(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayerPrepared:Z

    return p1
.end method

.method static synthetic -set21(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/ContactList;)Lcom/android/mms/data/ContactList;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsPickList:Lcom/android/mms/data/ContactList;

    return-object p1
.end method

.method static synthetic -set22(Lcom/android/mms/ui/ComposeMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    return p1
.end method

.method static synthetic -set23(Lcom/android/mms/ui/ComposeMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    return p1
.end method

.method static synthetic -set24(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mScrollOnSend:Z

    return p1
.end method

.method static synthetic -set25(Lcom/android/mms/ui/MessageListItem;)Lcom/android/mms/ui/MessageListItem;
    .locals 0

    sput-object p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    return-object p0
.end method

.method static synthetic -set26(Lcom/android/mms/ui/ComposeMessageActivity;Lorg/codeaurora/presenceserv/IPresenceService;)Lorg/codeaurora/presenceserv/IPresenceService;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    return-object p1
.end method

.method static synthetic -set27(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Landroid/net/Uri;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    return-object p1
.end method

.method static synthetic -set28(Lcom/android/mms/ui/ComposeMessageActivity;J)J
    .locals 1

    iput-wide p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempThreadId:J

    return-wide p1
.end method

.method static synthetic -set29(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/widget/Toast;)Landroid/widget/Toast;
    .locals 0

    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    return-object p1
.end method

.method static synthetic -set4(Lcom/android/mms/ui/ComposeMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentAttachmentPager:I

    return p1
.end method

.method static synthetic -set5(Lcom/android/mms/ui/ComposeMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDeleteMsgId:I

    return p1
.end method

.method static synthetic -set6(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    return p1
.end method

.method static synthetic -set7(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mErrorDiscardDialog:Z

    return p1
.end method

.method static synthetic -set8(Lcom/android/mms/ui/ComposeMessageActivity;I)I
    .locals 0

    iput p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mId:I

    return p1
.end method

.method static synthetic -set9(Lcom/android/mms/ui/ComposeMessageActivity;Z)Z
    .locals 0

    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    return p1
.end method

.method static synthetic -wrap0(Lcom/android/mms/ui/ComposeMessageActivity;)Landroid/content/Context;
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap10(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showEmptyTextError()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap11(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showMessageDetails(Lcom/android/mms/ui/MessageItem;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap12(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;)Z
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->startAvailabilityFetch(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap13(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/ContactList;
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap14(Lcom/android/mms/ui/ComposeMessageActivity;)I
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v0

    return v0
.end method

.method static synthetic -wrap15(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->getAttachmentMimeType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap16(Lcom/android/mms/ui/ComposeMessageActivity;ILjava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->getResourcesString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap17(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->ImaeAttach(IZ)V

    return-void
.end method

.method static synthetic -wrap18(Lcom/android/mms/ui/ComposeMessageActivity;ILjava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftFP(ILjava/lang/Runnable;)V

    return-void
.end method

.method static synthetic -wrap19(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->VideoAttach(IZ)V

    return-void
.end method

.method static synthetic -wrap2(Lcom/android/mms/ui/ComposeMessageActivity;Z)[Landroid/view/View;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showTwoSmsOrMmsSendButton(Z)[Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap20(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentFP(IZ)V

    return-void
.end method

.method static synthetic -wrap21(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Landroid/net/Uri;ZII)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    return-void
.end method

.method static synthetic -wrap22(Lcom/android/mms/ui/ComposeMessageActivity;IZ)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachment(IZ)V

    return-void
.end method

.method static synthetic -wrap23(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Landroid/net/Uri;Z)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachment(Ljava/lang/String;Landroid/net/Uri;Z)V

    return-void
.end method

.method static synthetic -wrap24(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->addAudio(Landroid/net/Uri;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap25(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->addImage(Landroid/net/Uri;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap26(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->addVideo(Landroid/net/Uri;ZLjava/lang/String;)V

    return-void
.end method

.method static synthetic -wrap27(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic -wrap28(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->checkAttachFileState(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic -wrap29(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->checkForTooManyRecipients()V

    return-void
.end method

.method static synthetic -wrap3(Lcom/android/mms/ui/ComposeMessageActivity;Z)Landroid/view/View;
    .locals 1

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showSmsOrMmsSendButton(Z)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method static synthetic -wrap30(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    return-void
.end method

.method static synthetic -wrap32(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->dismissMsimDialog()V

    return-void
.end method

.method static synthetic -wrap33(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    return-void
.end method

.method static synthetic -wrap34(Lcom/android/mms/ui/ComposeMessageActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->drawTopPanel(Z)V

    return-void
.end method

.method static synthetic -wrap35(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->editMessageItem(Lcom/android/mms/ui/MessageItem;)V

    return-void
.end method

.method static synthetic -wrap36(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->editSlideshow()V

    return-void
.end method

.method static synthetic -wrap37(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->exitComposeMessageActivity(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic -wrap38(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/content/Intent;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->gfProcessAddRecipients(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic -wrap39(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->goToConversationList()V

    return-void
.end method

.method static synthetic -wrap40(Lcom/android/mms/ui/ComposeMessageActivity;II)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    return-void
.end method

.method static synthetic -wrap41(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->handleUnsupportedTypeWarning(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic -wrap42(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initRecipientsEditor()V

    return-void
.end method

.method static synthetic -wrap43(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->loadMessagesAndDraft(I)V

    return-void
.end method

.method static synthetic -wrap44(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/WorkingMessage;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->reUpdateAttachmentView(Lcom/android/mms/data/WorkingMessage;)V

    return-void
.end method

.method static synthetic -wrap45(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->removeMessageItem(Lcom/android/mms/ui/MessageItem;)V

    return-void
.end method

.method static synthetic -wrap46(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->resendMessage(Lcom/android/mms/ui/MessageItem;)V

    return-void
.end method

.method static synthetic -wrap47(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->resetCounter()V

    return-void
.end method

.method static synthetic -wrap48(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->resetMessage()V

    return-void
.end method

.method static synthetic -wrap49(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->sanityCheckConversation()V

    return-void
.end method

.method static synthetic -wrap5(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isHasSomeTosend()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap50(Lcom/android/mms/ui/ComposeMessageActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    return-void
.end method

.method static synthetic -wrap51(Lcom/android/mms/ui/ComposeMessageActivity;ZI)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessage(ZI)V

    return-void
.end method

.method static synthetic -wrap52(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->setFocusToAttachmentView(I)V

    return-void
.end method

.method static synthetic -wrap53(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showAirplaneModeDialog()V

    return-void
.end method

.method static synthetic -wrap54(Lcom/android/mms/ui/ComposeMessageActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showAttachmentSelector(Z)V

    return-void
.end method

.method static synthetic -wrap55(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showConvertToMmsToast()V

    return-void
.end method

.method static synthetic -wrap56(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showConvertToSmsToast()V

    return-void
.end method

.method static synthetic -wrap58(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    return-void
.end method

.method static synthetic -wrap59(Lcom/android/mms/ui/ComposeMessageActivity;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    return-void
.end method

.method static synthetic -wrap6(Lcom/android/mms/ui/ComposeMessageActivity;ZI)Z
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap60(Lcom/android/mms/ui/ComposeMessageActivity;ZI)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->smoothScrollToEnd(ZI)V

    return-void
.end method

.method static synthetic -wrap61(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->startMsgListQuery()V

    return-void
.end method

.method static synthetic -wrap62(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->startMsgListQuery(I)V

    return-void
.end method

.method static synthetic -wrap63(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->toSendWhenInvalidSim()V

    return-void
.end method

.method static synthetic -wrap64(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->updateAttachmentSelectorIndicator(I)V

    return-void
.end method

.method static synthetic -wrap65(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->updateAttachmentSize(I)V

    return-void
.end method

.method static synthetic -wrap66(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->updateAttachmentView(I)V

    return-void
.end method

.method static synthetic -wrap67(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/CharSequence;III)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/mms/ui/ComposeMessageActivity;->updateCounter(Ljava/lang/CharSequence;III)V

    return-void
.end method

.method static synthetic -wrap68(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuOption()V

    return-void
.end method

.method static synthetic -wrap69(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMmsSizeIndicator()V

    return-void
.end method

.method static synthetic -wrap7(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap70(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    return-void
.end method

.method static synthetic -wrap71(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendFailedNotification()V

    return-void
.end method

.method static synthetic -wrap72(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadAttachType()V

    return-void
.end method

.method static synthetic -wrap73(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadIdIfRunning()V

    return-void
.end method

.method static synthetic -wrap74(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/text/Editable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->updateTitleForRecipientsChange(Landroid/text/Editable;)V

    return-void
.end method

.method static synthetic -wrap75(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/ContactList;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->updateTitle(Lcom/android/mms/data/ContactList;)V

    return-void
.end method

.method static synthetic -wrap76(Lcom/android/mms/ui/ComposeMessageActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->viewMmsMessageAttachment(I)V

    return-void
.end method

.method static synthetic -wrap77(Lcom/android/mms/ui/ComposeMessageActivity;)V
    .locals 0

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->waitForResizeImages()V

    return-void
.end method

.method static synthetic -wrap8(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    return v0
.end method

.method static synthetic -wrap9(Lcom/android/mms/ui/ComposeMessageActivity;)Z
    .locals 1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isSubjectEditorVisible()Z

    move-result v0

    return v0
.end method

.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    const/4 v0, 0x0

    .line 380
    sput-boolean v0, Lcom/android/mms/ui/ComposeMessageActivity;->mHaveRecipients:Z

    .line 381
    sput-boolean v0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 397
    const-string/jumbo v0, "_data"

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->FILE_PATH_COLUMN:Ljava/lang/String;

    .line 398
    const-string/jumbo v0, "file"

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->BROADCAST_DATA_SCHEME:Ljava/lang/String;

    .line 399
    const-string/jumbo v0, "content"

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->URI_SCHEME_CONTENT:Ljava/lang/String;

    .line 400
    const-string/jumbo v0, "media"

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->URI_HOST_MEDIA:Ljava/lang/String;

    .line 430
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSubjectLength()I

    move-result v0

    sput v0, Lcom/android/mms/ui/ComposeMessageActivity;->SUBJECT_MAX_LENGTH:I

    .line 442
    sput-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    .line 443
    sput-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentSelectedCursor:Landroid/database/Cursor;

    .line 5873
    const-string/jumbo v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Video$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoUri:Ljava/lang/String;

    .line 5875
    const-string/jumbo v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Images$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mImageUri:Ljava/lang/String;

    .line 5877
    const-string/jumbo v0, "external"

    invoke-static {v0}, Landroid/provider/MediaStore$Audio$Media;->getContentUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mAudioUri:Ljava/lang/String;

    .line 260
    return-void
.end method

.method public constructor <init>()V
    .locals 7

    .prologue
    const/16 v6, 0x64

    const/4 v2, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 260
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 535
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    .line 554
    const/4 v0, -0x1

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    .line 584
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAttachmentErrorOnSend:Z

    .line 596
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAirplaneModeOn:Z

    .line 597
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    .line 599
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    .line 623
    const-string/jumbo v0, "video"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->VIDEO_TYPE:Ljava/lang/String;

    .line 624
    const-string/jumbo v0, "image"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->IMAGE_TYPE:Ljava/lang/String;

    .line 625
    const-string/jumbo v0, "audio"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->AUDIO_TYPE:Ljava/lang/String;

    .line 626
    const-string/jumbo v0, "vcard"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->VCARD_TYPE:Ljava/lang/String;

    .line 628
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsActvityPause:Z

    .line 639
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isLocked:Z

    .line 640
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsPickingContact:Z

    .line 642
    iput-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsPickList:Lcom/android/mms/data/ContactList;

    .line 646
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsProcessPickedRecipients:Z

    .line 647
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mExistsRecipientsCount:I

    .line 650
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    .line 651
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mObjectLock:Ljava/lang/Object;

    .line 653
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowAttachIcon:Z

    .line 656
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    .line 658
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendMmsSupportViaWiFi:Z

    .line 660
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isAvoidingSavingDraft:Z

    .line 665
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoCapable:Z

    .line 678
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsEnableSelectCopy:Z

    .line 679
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAccentColor:I

    .line 680
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mStatusBarColor:I

    .line 682
    new-instance v0, Landroid/content/IntentFilter;

    const-string/jumbo v1, "android.intent.action.AIRPLANE_MODE"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAirplaneModeFilter:Landroid/content/IntentFilter;

    .line 683
    new-instance v0, Landroid/content/IntentFilter;

    const-string/jumbo v1, "android.intent.action.SIM_STATE_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSIMStatusChangeFilter:Landroid/content/IntentFilter;

    .line 694
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachMode:I

    .line 695
    iput v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageMode:I

    .line 696
    iput v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoMode:I

    .line 697
    const/4 v0, 0x3

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftMode:I

    .line 704
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 705
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRemoveDialogShow:Z

    .line 707
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    .line 708
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mErrorDiscardDialog:Z

    .line 709
    iput-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    .line 713
    iput v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->attachsizeTemp:I

    .line 714
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsCursorHaveData:Z

    .line 776
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$1;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$1;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorHandler:Landroid/os/Handler;

    .line 877
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$2;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$2;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageListItemHandler:Landroid/os/Handler;

    .line 964
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$3;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$3;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectKeyListener:Landroid/view/View$OnKeyListener;

    .line 1693
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$4;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$4;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    .line 2415
    new-instance v0, Landroid/content/IntentFilter;

    const-string/jumbo v1, "com.android.mms.PROGRESS_STATUS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHttpProgressFilter:Landroid/content/IntentFilter;

    .line 2417
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$5;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$5;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHttpProgressReceiver:Landroid/content/BroadcastReceiver;

    .line 2443
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$6;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$6;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaStateReceiver:Landroid/content/BroadcastReceiver;

    .line 2754
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$7;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$7;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSimBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 3409
    new-array v0, v2, [Ljava/lang/String;

    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0290

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v3

    .line 3410
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0291

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    .line 3409
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->Draftitems:[Ljava/lang/String;

    .line 3980
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$8;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$8;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 4158
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$9;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$9;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResetMessageRunnable:Ljava/lang/Runnable;

    .line 4722
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$10;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$10;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    .line 4995
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$11;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$11;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mUpdateMmsSizeIndRunnable:Ljava/lang/Runnable;

    .line 5256
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$12;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$12;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCallback:Lcom/android/mms/ui/MessageUtils$ResizeImageResultCallback;

    .line 5372
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$13;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$13;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ErrorDialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    .line 5921
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$14;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$14;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentHandler:Landroid/os/Handler;

    .line 6361
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$15;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$15;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    .line 6435
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$16;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$16;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectEditorWatcher:Landroid/text/TextWatcher;

    .line 7004
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$17;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$17;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->messageListQueryRunnable:Ljava/lang/Runnable;

    .line 7011
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isFirstQuery:Z

    .line 7264
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$18;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$18;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAirplaneModeBroadcastReceiver:Landroid/content/BroadcastReceiver;

    .line 7702
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$19;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$19;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    .line 8269
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$20;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$20;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCopyToSimWithToastHandler:Landroid/os/Handler;

    .line 9306
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;

    invoke-direct {v0, p0, v5}, Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/ComposeMessageActivity$MMSAudioPlayer;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    .line 9308
    iput-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayerPrepared:Z

    .line 9311
    iput v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->POST_DELAY:I

    .line 9312
    iput v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->MAX_DURATION:I

    .line 9413
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$21;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$21;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mUpdateThread:Ljava/lang/Runnable;

    .line 9442
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$22;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$22;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConnection:Landroid/content/ServiceConnection;

    .line 9459
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$23;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$23;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCallback:Lorg/codeaurora/presenceserv/IPresenceServiceCB;

    .line 260
    return-void
.end method

.method private ImaeAttach(IZ)V
    .locals 1

    .prologue
    .line 3745
    packed-switch p1, :pswitch_data_0

    .line 3757
    :goto_0
    return-void

    .line 3748
    :pswitch_0
    const/16 v0, 0x65

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 3747
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->capturePicture(Landroid/app/Activity;I)V

    goto :goto_0

    .line 3752
    :pswitch_1
    const/16 v0, 0x64

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 3751
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectImage(Landroid/content/Context;I)V

    goto :goto_0

    .line 3745
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private SaveDraftFP(ILjava/lang/Runnable;)V
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 3506
    packed-switch p1, :pswitch_data_0

    .line 3528
    :goto_0
    return-void

    .line 3508
    :pswitch_0
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->saveDraft(Z)V

    .line 3509
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToastForDraftSave:Z

    .line 3510
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    .line 3513
    :pswitch_1
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 3514
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 3516
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0a02bd

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 3517
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_0

    .line 3518
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 3522
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 3520
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 3506
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private VideoAttach(IZ)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    .line 3623
    packed-switch p1, :pswitch_data_0

    .line 3649
    :goto_0
    return-void

    .line 3626
    :pswitch_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v2

    .line 3627
    if-eqz p2, :cond_0

    if-eqz v2, :cond_0

    .line 3628
    invoke-static {v2}, Lcom/android/mms/data/WorkingMessage;->removeThumbnailsFromCache(Lcom/android/mms/model/SlideshowModel;)V

    .line 3629
    invoke-virtual {v2, v1}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    .line 3630
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getSlideSize()I

    move-result v0

    .line 3632
    :goto_1
    invoke-static {v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->computeAttachmentSizeLimit(Lcom/android/mms/model/SlideshowModel;I)J

    move-result-wide v2

    .line 3633
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    .line 3635
    const/16 v0, 0x67

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 3634
    invoke-static {p0, v0, v2, v3}, Lcom/android/mms/ui/MessageUtils;->recordVideo(Landroid/app/Activity;IJ)V

    goto :goto_0

    :cond_0
    move v0, v1

    .line 3627
    goto :goto_1

    .line 3638
    :cond_1
    const v0, 0x7f0a0064

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 3637
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 3644
    :pswitch_1
    const/16 v0, 0x66

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 3643
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectVideo(Landroid/content/Context;I)V

    goto :goto_0

    .line 3623
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private addAttachment(IZ)V
    .locals 6

    .prologue
    const/4 v1, 0x0

    const/4 v3, 0x1

    .line 4586
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v2

    .line 4587
    if-eqz p2, :cond_0

    if-eqz v2, :cond_0

    .line 4588
    invoke-static {v2}, Lcom/android/mms/data/WorkingMessage;->removeThumbnailsFromCache(Lcom/android/mms/model/SlideshowModel;)V

    .line 4589
    invoke-virtual {v2, v1}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    .line 4590
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getSlideSize()I

    move-result v0

    .line 4592
    :goto_0
    packed-switch p1, :pswitch_data_0

    .line 4658
    :goto_1
    return-void

    :cond_0
    move v0, v1

    .line 4587
    goto :goto_0

    .line 4594
    :pswitch_0
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 4595
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1, v3}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 4596
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    .line 4597
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_1

    .line 4602
    :pswitch_1
    const/16 v0, 0x64

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 4601
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectImage(Landroid/content/Context;I)V

    goto :goto_1

    .line 4607
    :pswitch_2
    const/16 v0, 0x65

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 4606
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->capturePicture(Landroid/app/Activity;I)V

    goto :goto_1

    .line 4613
    :pswitch_3
    const/16 v0, 0x66

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 4612
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectVideo(Landroid/content/Context;I)V

    goto :goto_1

    .line 4617
    :pswitch_4
    invoke-static {v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->computeAttachmentSizeLimit(Lcom/android/mms/model/SlideshowModel;I)J

    move-result-wide v2

    .line 4618
    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    .line 4620
    const/16 v0, 0x67

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 4619
    invoke-static {p0, v0, v2, v3}, Lcom/android/mms/ui/MessageUtils;->recordVideo(Landroid/app/Activity;IJ)V

    goto :goto_1

    .line 4623
    :cond_1
    const v0, 0x7f0a0064

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 4622
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_1

    .line 4631
    :pswitch_5
    const/16 v0, 0x68

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 4630
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectAudio(Landroid/app/Activity;I)V

    goto :goto_1

    .line 4635
    :pswitch_6
    invoke-static {v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->computeAttachmentSizeLimit(Lcom/android/mms/model/SlideshowModel;I)J

    move-result-wide v0

    .line 4637
    const/16 v2, 0x69

    invoke-direct {p0, p2, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v2

    .line 4636
    invoke-static {p0, v2, v0, v1}, Lcom/android/mms/ui/MessageUtils;->recordSound(Landroid/app/Activity;IJ)V

    goto :goto_1

    .line 4641
    :pswitch_7
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->editSlideshow()V

    goto :goto_1

    .line 4645
    :pswitch_8
    const/16 v0, 0x6e

    .line 4644
    invoke-direct {p0, v3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->pickContacts(II)V

    goto :goto_1

    .line 4649
    :pswitch_9
    const/4 v0, 0x2

    .line 4650
    const/16 v1, 0x6f

    .line 4649
    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->pickContacts(II)V

    goto :goto_1

    .line 4653
    :pswitch_a
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showDialog(I)V

    goto/16 :goto_1

    .line 4592
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_a
        :pswitch_8
        :pswitch_9
    .end packed-switch
.end method

.method private addAttachment(Ljava/lang/String;Landroid/net/Uri;Z)V
    .locals 3

    .prologue
    .line 5880
    if-eqz p2, :cond_3

    .line 5887
    invoke-static {}, Lcom/android/mms/MmsConfig;->isCreationModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5888
    invoke-static {}, Lcom/android/mms/model/ContentRestrictionFactory;->reset()V

    .line 5890
    :cond_0
    const-string/jumbo v0, "*/*"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 5891
    const-string/jumbo v1, "image/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    if-eqz v0, :cond_1

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/android/mms/ui/ComposeMessageActivity;->mImageUri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 5892
    :cond_1
    if-eqz v0, :cond_4

    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->isImageFile(Landroid/net/Uri;)Z

    move-result v1

    .line 5891
    if-eqz v1, :cond_4

    .line 5894
    :cond_2
    const-string/jumbo v0, "image"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->addImage(Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5918
    :cond_3
    :goto_0
    return-void

    .line 5895
    :cond_4
    const-string/jumbo v1, "video/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    .line 5896
    if-eqz v0, :cond_5

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoUri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    .line 5895
    if-nez v1, :cond_6

    .line 5897
    :cond_5
    if-eqz v0, :cond_7

    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->isVideoFile(Landroid/net/Uri;)Z

    move-result v1

    .line 5895
    if-eqz v1, :cond_7

    .line 5898
    :cond_6
    const-string/jumbo v0, "video"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->addVideo(Landroid/net/Uri;ZLjava/lang/String;)V

    goto :goto_0

    .line 5899
    :cond_7
    const-string/jumbo v1, "audio/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    .line 5900
    if-eqz v0, :cond_8

    invoke-virtual {p2}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/android/mms/ui/ComposeMessageActivity;->mAudioUri:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    .line 5899
    if-nez v1, :cond_9

    .line 5901
    :cond_8
    if-eqz v0, :cond_a

    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->isAudioFile(Landroid/net/Uri;)Z

    move-result v1

    .line 5899
    if-eqz v1, :cond_a

    .line 5902
    :cond_9
    const-string/jumbo v0, "audio"

    invoke-direct {p0, p2, p3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->addAudio(Landroid/net/Uri;ZLjava/lang/String;)V

    goto :goto_0

    .line 5904
    :cond_a
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080007

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    if-eqz v1, :cond_c

    .line 5905
    const-string/jumbo v1, "text/x-vcard"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    .line 5906
    if-eqz v0, :cond_c

    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->isVcardFile(Landroid/net/Uri;)Z

    move-result v0

    .line 5904
    if-eqz v0, :cond_c

    .line 5908
    :cond_b
    const-string/jumbo v0, "vcard"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 5910
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->addVcard(Ljava/lang/String;Landroid/net/Uri;)V

    goto :goto_0

    .line 5913
    :cond_c
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentHandler:Landroid/os/Handler;

    .line 5914
    const/4 v1, 0x1

    .line 5913
    invoke-static {v0, v1, p2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    .line 5915
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_0
.end method

.method private addAttachmentFP(IZ)V
    .locals 1

    .prologue
    .line 6253
    packed-switch p1, :pswitch_data_0

    .line 6274
    :goto_0
    return-void

    .line 6256
    :pswitch_0
    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->createImageDialogOptions(Z)V

    goto :goto_0

    .line 6259
    :pswitch_1
    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->createVideoDialogOptions(Z)V

    goto :goto_0

    .line 6265
    :pswitch_2
    const/16 v0, 0x68

    invoke-direct {p0, p2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMakRequestCode(ZI)I

    move-result v0

    .line 6264
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->selectAudio(Landroid/app/Activity;I)V

    goto :goto_0

    .line 6269
    :pswitch_3
    const/16 v0, 0x6f

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->pickContacts(I)V

    goto :goto_0

    .line 6253
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V
    .locals 7

    .prologue
    .line 9732
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "addAttachmentView slideid = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " uri = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, " fileType = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9733
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$97;

    move-object v1, p0

    move v2, p3

    move-object v3, p1

    move-object v4, p2

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/android/mms/ui/ComposeMessageActivity$97;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;ZLjava/lang/String;Landroid/net/Uri;II)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 9773
    return-void
.end method

.method private addAudio(Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 5521
    if-eqz p1, :cond_2

    .line 5522
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const/4 v1, 0x3

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/mms/data/WorkingMessage;->setAttachment(ILandroid/net/Uri;Z)I

    move-result v0

    .line 5523
    invoke-static {}, Lcom/android/mms/MmsConfig;->isCreationModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5524
    const/4 v1, -0x6

    if-ne v0, v1, :cond_0

    .line 5525
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$72;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$72;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5531
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$73;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$73;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5537
    return-void

    .line 5540
    :cond_0
    const/4 v1, -0x7

    if-ne v0, v1, :cond_1

    .line 5541
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$74;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$74;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5547
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$75;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$75;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5556
    return-void

    .line 5560
    :cond_1
    const v1, 0x7f0a0130

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    .line 5562
    if-nez v0, :cond_2

    .line 5564
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 5565
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v4

    move-object v0, p0

    move-object v1, p3

    move-object v2, p1

    move v5, v3

    .line 5566
    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5573
    :cond_2
    return-void
.end method

.method private addImage(Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 6

    .prologue
    const/4 v2, 0x2

    const/4 v3, 0x0

    .line 5402
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 5403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "addImage: append="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ", uri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 5405
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/mms/data/WorkingMessage;->setAttachment(ILandroid/net/Uri;Z)I

    move-result v0

    .line 5406
    const/4 v1, -0x4

    if-eq v0, v1, :cond_1

    .line 5407
    const/4 v1, -0x2

    if-ne v0, v1, :cond_4

    .line 5408
    :cond_1
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 5409
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "resize image "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 5411
    :cond_2
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    .line 5413
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSlideshow()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->getCurrentMessageSize()I

    move-result v2

    .line 5414
    :goto_0
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorHandler:Landroid/os/Handler;

    .line 5415
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCallback:Lcom/android/mms/ui/MessageUtils$ResizeImageResultCallback;

    move-object v0, p0

    move-object v1, p1

    move v5, p2

    .line 5412
    invoke-static/range {v0 .. v5}, Lcom/android/mms/ui/MessageUtils;->resizeImageAsync(Landroid/content/Context;Landroid/net/Uri;ILandroid/os/Handler;Lcom/android/mms/ui/MessageUtils$ResizeImageResultCallback;Z)V

    .line 5416
    return-void

    :cond_3
    move v2, v3

    .line 5414
    goto :goto_0

    .line 5419
    :cond_4
    invoke-static {}, Lcom/android/mms/MmsConfig;->isCreationModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 5420
    const/4 v1, -0x6

    if-ne v0, v1, :cond_5

    .line 5421
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$65;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$65;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5427
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$66;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$66;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5433
    return-void

    .line 5437
    :cond_5
    const v1, 0x7f0a0131

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    .line 5439
    if-nez v0, :cond_6

    .line 5441
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lez v0, :cond_6

    .line 5442
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v4

    move-object v0, p0

    move-object v1, p3

    move-object v2, p1

    move v5, v3

    .line 5443
    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5449
    :cond_6
    return-void
.end method

.method private addImageAsync(Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 4

    .prologue
    .line 5391
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    .line 5392
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v0

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$64;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$64;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5398
    const/4 v2, 0x0

    const v3, 0x7f0a0084

    .line 5392
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 5399
    return-void
.end method

.method private addRecipientsListeners()V
    .locals 0

    .prologue
    .line 8195
    invoke-static {p0}, Lcom/android/mms/data/Contact;->addListener(Lcom/android/mms/data/Contact$UpdateListener;)V

    .line 8196
    return-void
.end method

.method private addVcard(Ljava/lang/String;Landroid/net/Uri;)V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 5576
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const/4 v1, 0x5

    const/4 v2, 0x1

    invoke-virtual {v0, v1, p2, v2}, Lcom/android/mms/data/WorkingMessage;->setAttachment(ILandroid/net/Uri;Z)I

    move-result v0

    .line 5577
    const v1, 0x7f0a01a5

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    .line 5578
    if-nez v0, :cond_0

    .line 5580
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lez v0, :cond_0

    .line 5581
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v4

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v5, v3

    .line 5582
    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5587
    :cond_0
    return-void
.end method

.method private addVideo(Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 6

    .prologue
    const/4 v3, 0x0

    .line 5464
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    .line 5465
    if-eqz p1, :cond_2

    .line 5466
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1, p2}, Lcom/android/mms/data/WorkingMessage;->setAttachment(ILandroid/net/Uri;Z)I

    move-result v0

    .line 5467
    invoke-static {}, Lcom/android/mms/MmsConfig;->isCreationModeEnabled()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 5468
    const/4 v1, -0x6

    if-ne v0, v1, :cond_0

    .line 5469
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$68;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$68;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5476
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$69;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$69;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5482
    return-void

    .line 5485
    :cond_0
    const/4 v1, -0x7

    if-ne v0, v1, :cond_1

    .line 5486
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$70;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$70;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5492
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$71;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$71;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5501
    return-void

    .line 5505
    :cond_1
    const v1, 0x7f0a0132

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    .line 5507
    if-nez v0, :cond_2

    .line 5509
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lez v0, :cond_2

    .line 5510
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v4

    move-object v0, p0

    move-object v1, p3

    move-object v2, p1

    move v5, v3

    .line 5511
    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5517
    :cond_2
    return-void
.end method

.method private addVideoAsync(Landroid/net/Uri;ZLjava/lang/String;)V
    .locals 4

    .prologue
    .line 5452
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    .line 5453
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v0

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$67;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$67;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;ZLjava/lang/String;)V

    .line 5459
    const/4 v2, 0x0

    const v3, 0x7f0a0084

    .line 5453
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 5460
    return-void
.end method

.method private alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, -0x2

    const v7, 0x7f0a009a

    const/4 v6, 0x0

    const/4 v5, 0x0

    .line 6808
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 6809
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6812
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6813
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 6814
    const v2, 0x7f04004f

    invoke-virtual {v0, v2, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 6815
    const v0, 0x7f0f013a

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TctDialogMessage;

    .line 6817
    new-instance v3, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v3, v9, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6822
    new-instance v4, Lcom/android/mms/ui/ComposeMessageActivity$87;

    invoke-direct {v4, p0, p1, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity$87;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 6905
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    .line 6907
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    const/16 v4, 0xe

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 6908
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 6909
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6911
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v1}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v1

    sput-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    .line 6913
    const-string/jumbo v1, "dialog_remove"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 6914
    const v1, 0x7f0a02ae

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 6915
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a001e

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v5}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v7, v6, v1, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 6933
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 6935
    invoke-virtual {v0, v9, v8}, Landroid/view/Window;->setLayout(II)V

    .line 6938
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 6939
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 6940
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 6941
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRemoveDialogShow:Z

    .line 6943
    return-void

    .line 6916
    :cond_2
    const-string/jumbo v1, "dialog_limit"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 6917
    const v1, 0x7f0a0063

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 6918
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v5}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v1, v6, v7, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    goto :goto_0

    .line 6921
    :cond_3
    const-string/jumbo v1, "dialog_invalid"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 6922
    const v1, 0x7f0a0078

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 6923
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v5}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v6, v1, v6, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    goto :goto_0

    .line 6924
    :cond_4
    const-string/jumbo v1, "invalid_recipient"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 6926
    const v1, 0x7f0a02b5

    invoke-virtual {v0, v1}, Landroid/widget/TctDialogMessage;->setText(I)V

    .line 6927
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a026c

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v5}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v7, v6, v1, v5}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    goto :goto_0
.end method

.method private bindService(Landroid/content/Context;)V
    .locals 3

    .prologue
    .line 9468
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lorg/codeaurora/presenceserv/IPresenceService;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 9469
    const-string/jumbo v1, "com.qualcomm.qti.presenceserv"

    const-string/jumbo v2, "com.qualcomm.qti.presenceserv.PresenceService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 9470
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConnection:Landroid/content/ServiceConnection;

    const/4 v2, 0x1

    invoke-virtual {p1, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsBound:Z

    .line 9471
    return-void
.end method

.method private buildAddAddressToContactMenuItem(Landroid/view/Menu;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 4349
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 4350
    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-eq v1, v2, :cond_0

    .line 4351
    return-void

    .line 4356
    :cond_0
    invoke-virtual {v0, v3}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    .line 4357
    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->existsInDatabase()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->canAddToContacts(Lcom/android/mms/data/Contact;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 4358
    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ConversationList;->createAddContactIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 4359
    const/16 v1, 0x1b

    const v2, 0x7f0a0097

    invoke-interface {p1, v3, v1, v3, v2}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v1

    .line 4360
    const v2, 0x1080033

    .line 4359
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v1

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setIntent(Landroid/content/Intent;)Landroid/view/MenuItem;

    .line 4363
    :cond_1
    return-void
.end method

.method private canAddToContacts(Lcom/android/mms/data/Contact;)Z
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v3, 0x0

    .line 1886
    invoke-virtual {p1}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v0

    .line 1887
    invoke-virtual {p1}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 1888
    invoke-virtual {p1}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1889
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->isSpecialChar(C)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 1890
    return v3

    .line 1893
    :cond_0
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1894
    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    .line 1895
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->isSpecialChar(C)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 1896
    return v3

    .line 1899
    :cond_1
    invoke-static {v0}, Lcom/android/mms/util/ContactRecipientEntryUtils;->isEmailAddress(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 1900
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyWrapper$Mms;->isPhoneNumber(Ljava/lang/String;)Z

    move-result v0

    .line 1899
    if-nez v0, :cond_2

    .line 1901
    invoke-virtual {p1}, Lcom/android/mms/data/Contact;->isMe()Z

    move-result v0

    .line 1899
    :goto_0
    if-nez v0, :cond_3

    .line 1902
    return v3

    :cond_2
    move v0, v1

    .line 1899
    goto :goto_0

    .line 1904
    :cond_3
    return v1
.end method

.method private canSendMmsMobileDataOff(I)Z
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 1445
    const-string/jumbo v0, "carrier_config"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    .line 1444
    check-cast v0, Landroid/telephony/CarrierConfigManager;

    .line 1446
    invoke-virtual {v0, p1}, Landroid/telephony/CarrierConfigManager;->getConfigForSubId(I)Landroid/os/PersistableBundle;

    move-result-object v0

    .line 1447
    if-eqz v0, :cond_0

    .line 1448
    const-string/jumbo v2, "config_enable_mms_with_mobile_data_off"

    invoke-virtual {v0, v2}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 1450
    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "canSendMmsMobileDataOff result: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v2, v1}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1451
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private checkAttachFileState(Landroid/content/Context;)V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v1, 0x0

    .line 8417
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSlideshow()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 8418
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->getAttachFileUri()Ljava/util/ArrayList;

    move-result-object v0

    .line 8419
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 8420
    const-string/jumbo v3, "Mms"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Attach file uri is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8421
    if-eqz v0, :cond_0

    .line 8424
    invoke-direct {p0, p1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAttachFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v3

    .line 8425
    const-string/jumbo v0, "Mms"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "File path is "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8427
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 8428
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 8430
    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 8431
    :cond_1
    const-string/jumbo v0, "Mms"

    const-string/jumbo v2, "set attachment null"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 8433
    const v0, 0x7f0a007a

    .line 8432
    invoke-static {p0, v0, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 8435
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, v6, v1, v6}, Lcom/android/mms/data/WorkingMessage;->setAttachment(ILandroid/net/Uri;Z)I

    .line 8440
    :cond_2
    return-void

    :cond_3
    move-object v0, v1

    goto :goto_0
.end method

.method private checkForMmsRecipients(Ljava/lang/String;Z)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    const/4 v3, 0x1

    .line 1799
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1800
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 1801
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v1

    .line 1802
    if-ge v0, v1, :cond_2

    .line 1803
    iget v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    if-ne v1, v2, :cond_0

    if-eqz p2, :cond_1

    .line 1804
    :cond_0
    iput v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    .line 1805
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v2, v4

    .line 1806
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v3

    .line 1805
    const v0, 0x7f0a0082

    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1807
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1810
    :cond_1
    return v3

    .line 1812
    :cond_2
    iput v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    .line 1815
    :cond_3
    return v4
.end method

.method private checkForTooManyRecipients()V
    .locals 8

    .prologue
    const v3, 0x7f0a01ea

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1819
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1820
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->checkForMmsRecipients(Ljava/lang/String;Z)Z

    move-result v0

    .line 1819
    if-eqz v0, :cond_0

    .line 1821
    return-void

    .line 1823
    :cond_0
    invoke-static {}, Lcom/android/mms/MmsConfig;->getRecipientLimit()I

    move-result v3

    .line 1824
    const v0, 0x7fffffff

    if-eq v3, v0, :cond_1

    if-lez v3, :cond_1

    .line 1825
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v4

    .line 1826
    if-le v4, v3, :cond_2

    move v0, v1

    .line 1827
    :goto_0
    iget-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v5}, Lcom/android/mms/ui/RecipientsEditor;->getSelectionStart()I

    move-result v5

    .line 1828
    iget-object v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v6}, Lcom/android/mms/ui/RecipientsEditor;->getText()Landroid/text/Editable;

    move-result-object v6

    .line 1830
    iget v7, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    if-eq v4, v7, :cond_1

    .line 1833
    iput v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    .line 1834
    if-eqz v0, :cond_1

    if-lez v5, :cond_1

    .line 1835
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v0, v2

    .line 1836
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1835
    const v2, 0x7f0a0082

    invoke-virtual {p0, v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 1837
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1839
    add-int/lit8 v0, v5, -0x1

    invoke-interface {v6, v0, v5}, Landroid/text/Editable;->delete(II)Landroid/text/Editable;

    .line 1843
    :cond_1
    return-void

    :cond_2
    move v0, v2

    .line 1826
    goto :goto_0
.end method

.method private checkMessageSizeExceeded()Z
    .locals 8

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 7310
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v4

    .line 7313
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v3

    .line 7314
    if-eqz v3, :cond_3

    .line 7315
    invoke-virtual {v3}, Lcom/android/mms/model/SlideshowModel;->getTotalMessageSize()I

    move-result v0

    .line 7318
    iget-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v5}, Lcom/android/mms/data/WorkingMessage;->hasText()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v3}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v5

    if-ne v5, v1, :cond_1

    .line 7319
    invoke-virtual {v3}, Lcom/android/mms/model/SlideshowModel;->getTotalTextMessageSize()I

    move-result v5

    .line 7320
    iget-object v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v6}, Lcom/android/mms/data/WorkingMessage;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->getBytes()[B

    move-result-object v6

    array-length v6, v6

    .line 7321
    invoke-virtual {v3}, Lcom/android/mms/model/SlideshowModel;->getSubjectSize()I

    move-result v3

    .line 7322
    sub-int/2addr v0, v5

    add-int/2addr v0, v6

    .line 7323
    add-int/2addr v3, v0

    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getSizeWithOverHead(I)I

    move-result v3

    .line 7324
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v5

    div-int/lit16 v5, v5, 0x400

    .line 7323
    if-le v3, v5, :cond_2

    move v3, v0

    move v0, v1

    .line 7329
    :goto_0
    const-string/jumbo v5, "Mms"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v7, "compose mmsCurrentSize = "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    .line 7330
    const-string/jumbo v7, ", indicatorSizeOvered = "

    .line 7329
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7335
    if-gt v3, v4, :cond_0

    if-eqz v0, :cond_4

    .line 7336
    :cond_0
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAttachmentErrorOnSend:Z

    .line 7337
    const/4 v0, -0x2

    .line 7338
    const v2, 0x7f0a0131

    .line 7337
    invoke-direct {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->handleAddAttachmentError(II)V

    .line 7339
    return v1

    :cond_1
    move v3, v0

    move v0, v2

    .line 7318
    goto :goto_0

    :cond_2
    move v3, v0

    move v0, v2

    .line 7323
    goto :goto_0

    .line 7326
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasText()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 7327
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    move v3, v0

    move v0, v2

    goto :goto_0

    .line 7341
    :cond_4
    return v2

    :cond_5
    move v0, v2

    move v3, v2

    goto :goto_0
.end method

.method public static computeAttachmentSizeLimit(Lcom/android/mms/model/SlideshowModel;I)J
    .locals 4

    .prologue
    .line 4662
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v0

    add-int/lit16 v0, v0, -0x400

    int-to-long v0, v0

    .line 4663
    if-eqz p0, :cond_0

    .line 4664
    invoke-virtual {p0}, Lcom/android/mms/model/SlideshowModel;->getCurrentMessageSize()I

    move-result v2

    int-to-long v2, v2

    sub-long/2addr v0, v2

    .line 4665
    invoke-virtual {p0}, Lcom/android/mms/model/SlideshowModel;->getTotalTextMessageSize()I

    move-result v2

    int-to-long v2, v2

    .line 4664
    sub-long/2addr v0, v2

    .line 4672
    int-to-long v2, p1

    add-long/2addr v0, v2

    .line 4674
    :cond_0
    return-wide v0
.end method

.method private confirmDeleteThread(J)V
    .locals 3

    .prologue
    .line 4539
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    .line 4540
    const/16 v1, 0x70a

    .line 4539
    invoke-static {v0, p1, p2, v1}, Lcom/android/mms/data/Conversation;->startQueryHaveLockedMessages(Landroid/content/AsyncQueryHandler;JI)V

    .line 4541
    return-void
.end method

.method private confirmSendMessageIfNeeded()V
    .locals 7

    .prologue
    const v6, 0x7f0a01ea

    const/4 v5, 0x1

    .line 1489
    const-string/jumbo v0, "phone"

    .line 1488
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 1490
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->isMultiSimEnabled(Landroid/telephony/TelephonyManager;)Z

    move-result v1

    .line 1492
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    invoke-static {}, Landroid/telephony/SmsManager;->getDefaultSmsSubscriptionId()I

    move-result v2

    .line 1491
    invoke-static {v2}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSlotId(I)I

    move-result v2

    .line 1493
    if-eqz v1, :cond_0

    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->isLTEOnlyMode(I)Z

    move-result v3

    if-nez v3, :cond_1

    .line 1494
    :cond_0
    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isLTEOnlyMode()Z

    move-result v3

    .line 1493
    if-eqz v3, :cond_2

    .line 1495
    :cond_1
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->showDisableLTEOnlyDialog(I)V

    .line 1496
    const-string/jumbo v0, "return for disable LTEOnly"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 1497
    return-void

    .line 1500
    :cond_2
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v2}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v2

    .line 1501
    invoke-static {}, Landroid/telephony/SubscriptionManager;->getDefaultSmsSubscriptionId()I

    move-result v3

    .line 1502
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v4

    if-nez v4, :cond_7

    .line 1503
    if-eqz v1, :cond_5

    .line 1504
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-le v0, v5, :cond_4

    .line 1505
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    .line 1504
    if-eqz v0, :cond_4

    .line 1506
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SmsManager;->isSMSPromptEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1507
    invoke-direct {p0, v5, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->launchMsimDialog(ZZ)V

    .line 1519
    :goto_0
    return-void

    .line 1509
    :cond_3
    invoke-direct {p0, v5, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessageNotPrompt(ZZI)V

    goto :goto_0

    .line 1512
    :cond_4
    invoke-direct {p0, v5, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessageNotPrompt(ZZI)V

    goto :goto_0

    .line 1514
    :cond_5
    invoke-direct {p0, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1515
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog()V

    goto :goto_0

    .line 1517
    :cond_6
    invoke-direct {p0, v5}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    goto :goto_0

    .line 1522
    :cond_7
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/RecipientsEditor;->hasInvalidRecipient(Z)Z

    move-result v1

    if-eqz v1, :cond_8

    .line 1523
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showInvalidRecipientDialog()V

    .line 1549
    :goto_1
    return-void

    .line 1524
    :cond_8
    invoke-static {}, Landroid/telephony/TelephonyManager;->getDefault()Landroid/telephony/TelephonyManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/telephony/TelephonyManager;->isMultiSimEnabled()Z

    move-result v1

    if-eqz v1, :cond_b

    .line 1525
    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getPhoneCount()I

    move-result v0

    if-le v0, v5, :cond_a

    .line 1526
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    .line 1525
    if-eqz v0, :cond_a

    .line 1527
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SmsManager;->isSMSPromptEnabled()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1528
    invoke-direct {p0, v5, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->launchMsimDialog(ZZ)V

    goto :goto_1

    .line 1530
    :cond_9
    invoke-direct {p0, v5, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessageNotPrompt(ZZI)V

    goto :goto_1

    .line 1533
    :cond_a
    invoke-direct {p0, v5, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessageNotPrompt(ZZI)V

    goto :goto_1

    .line 1535
    :cond_b
    invoke-direct {p0, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 1536
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    goto :goto_1

    .line 1538
    :cond_c
    invoke-virtual {p0, v6}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_d

    if-eqz v2, :cond_d

    .line 1540
    invoke-virtual {p0, v6}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v5}, Lcom/android/mms/ui/ComposeMessageActivity;->checkForMmsRecipients(Ljava/lang/String;Z)Z

    move-result v0

    .line 1538
    if-eqz v0, :cond_d

    .line 1541
    return-void

    .line 1545
    :cond_d
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->constructContactsFromInput(Z)Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 1546
    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    .line 1547
    invoke-direct {p0, v5}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    goto :goto_1
.end method

.method private confirmSendMessageIfNeeded(I)V
    .locals 4

    .prologue
    const v3, 0x7f0a01ea

    const/4 v2, 0x1

    .line 1455
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->isLTEOnlyMode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1456
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showDisableLTEOnlyDialog(I)V

    .line 1457
    return-void

    .line 1459
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    .line 1460
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v1

    if-nez v1, :cond_2

    .line 1461
    invoke-direct {p0, v0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1462
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    .line 1466
    :goto_0
    return-void

    .line 1464
    :cond_1
    invoke-direct {p0, v2, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessage(ZI)V

    goto :goto_0

    .line 1469
    :cond_2
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/RecipientsEditor;->hasInvalidRecipient(Z)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1470
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showInvalidRecipientDialog(I)V

    .line 1485
    :goto_1
    return-void

    .line 1471
    :cond_3
    invoke-direct {p0, v0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 1472
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    goto :goto_1

    .line 1474
    :cond_4
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    if-eqz v0, :cond_5

    .line 1476
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->checkForMmsRecipients(Ljava/lang/String;Z)Z

    move-result v0

    .line 1474
    if-eqz v0, :cond_5

    .line 1477
    return-void

    .line 1481
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->constructContactsFromInput(Z)Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 1482
    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    .line 1483
    invoke-direct {p0, v2, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessage(ZI)V

    goto :goto_1
.end method

.method private constructContactAndUpdateTitle()V
    .locals 2

    .prologue
    .line 1794
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->constructContactsFromInput(Z)Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 1795
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateTitle(Lcom/android/mms/data/ContactList;)V

    .line 1796
    return-void
.end method

.method private copyMedia(J)Z
    .locals 7

    .prologue
    const/4 v2, 0x0

    const/4 v0, 0x0

    .line 2262
    const/4 v1, 0x1

    .line 2266
    :try_start_0
    sget-object v3, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v3, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    .line 2265
    invoke-static {p0, v3}, Lcom/android/mms/model/SlideshowModel;->getPduBody(Landroid/content/Context;Landroid/net/Uri;)Lcom/google/android/mms/pdu/PduBody;
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 2270
    :goto_0
    if-nez v2, :cond_0

    .line 2271
    return v0

    .line 2267
    :catch_0
    move-exception v3

    .line 2268
    const-string/jumbo v3, "Mms"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "copyMedia can\'t load pdu body: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2274
    :cond_0
    invoke-virtual {v2}, Lcom/google/android/mms/pdu/PduBody;->getPartsNum()I

    move-result v3

    .line 2275
    :goto_1
    if-ge v0, v3, :cond_1

    .line 2276
    invoke-virtual {v2, v0}, Lcom/google/android/mms/pdu/PduBody;->getPart(I)Lcom/google/android/mms/pdu/PduPart;

    move-result-object v4

    .line 2279
    invoke-static {p1, p2}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lcom/android/mms/ui/ComposeMessageActivity;->copyPart(Lcom/google/android/mms/pdu/PduPart;Ljava/lang/String;)Z

    move-result v4

    and-int/2addr v1, v4

    .line 2275
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2281
    :cond_1
    return v1
.end method

.method private copyPart(Lcom/google/android/mms/pdu/PduPart;Ljava/lang/String;)Z
    .locals 12

    .prologue
    .line 2285
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getDataUri()Landroid/net/Uri;

    move-result-object v5

    .line 2286
    new-instance v1, Ljava/lang/String;

    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getContentType()[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/String;-><init>([B)V

    .line 2287
    invoke-static {v1}, Lcom/android/mms/drm/DrmUtils;->isDrmType(Ljava/lang/String;)Z

    move-result v7

    .line 2288
    if-eqz v7, :cond_11

    .line 2289
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getDrmManagerClient()Landroid/drm/DrmManagerClient;

    move-result-object v1

    .line 2290
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getDataUri()Landroid/net/Uri;

    move-result-object v2

    .line 2289
    invoke-virtual {v1, v2}, Landroid/drm/DrmManagerClient;->getOriginalMimeType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    move-object v3, v1

    .line 2292
    :goto_0
    invoke-static {v3}, Lcom/google/android/mms/ContentType;->isImageType(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 2293
    invoke-static {v3}, Lcom/google/android/mms/ContentType;->isVideoType(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 2292
    if-eqz v1, :cond_0

    .line 2294
    invoke-static {v3}, Lcom/google/android/mms/ContentType;->isAudioType(Ljava/lang/String;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 2292
    if-eqz v1, :cond_0

    .line 2295
    const-string/jumbo v1, "text/x-vCard"

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 2292
    if-eqz v1, :cond_0

    .line 2296
    const-string/jumbo v1, "application/ogg"

    invoke-virtual {v1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    .line 2292
    if-eqz v1, :cond_0

    .line 2297
    const/4 v1, 0x1

    return v1

    .line 2302
    :cond_0
    const/4 v2, 0x0

    .line 2303
    const/4 v4, 0x0

    .line 2305
    :try_start_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mContentResolver:Landroid/content/ContentResolver;

    invoke-virtual {v1, v5}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    .line 2306
    :try_start_1
    instance-of v1, v2, Ljava/io/FileInputStream;

    if-eqz v1, :cond_10

    .line 2307
    move-object v0, v2

    check-cast v0, Ljava/io/FileInputStream;

    move-object v1, v0

    .line 2309
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getName()[B

    move-result-object v5

    .line 2310
    if-nez v5, :cond_1

    .line 2311
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getFilename()[B

    move-result-object v5

    .line 2313
    :cond_1
    if-nez v5, :cond_2

    .line 2314
    invoke-virtual {p1}, Lcom/google/android/mms/pdu/PduPart;->getContentLocation()[B

    move-result-object v5

    .line 2318
    :cond_2
    if-nez v5, :cond_4

    .line 2326
    :goto_1
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2327
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    .line 2333
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string/jumbo v8, "/"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 2334
    invoke-static {v3}, Lcom/google/android/mms/ContentType;->isAudioType(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_7

    sget-object v5, Landroid/os/Environment;->DIRECTORY_RINGTONES:Ljava/lang/String;

    .line 2333
    :goto_2
    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 2335
    const-string/jumbo v8, "/"

    .line 2333
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 2338
    const/16 v5, 0x2e

    invoke-virtual {v6, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v9

    const/4 v5, -0x1

    if-ne v9, v5, :cond_8

    .line 2339
    invoke-static {}, Landroid/webkit/MimeTypeMap;->getSingleton()Landroid/webkit/MimeTypeMap;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/webkit/MimeTypeMap;->getExtensionFromMimeType(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2344
    :goto_3
    if-eqz v7, :cond_f

    .line 2345
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {v3}, Lcom/android/mms/drm/DrmUtils;->getConvertExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 2348
    :goto_4
    const-string/jumbo v5, "^."

    const-string/jumbo v7, ""

    invoke-virtual {v6, v5, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2350
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v5, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getUniqueDestination(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 2353
    invoke-virtual {v5}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v3

    .line 2354
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_9

    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    move-result v6

    xor-int/lit8 v6, v6, 0x1

    if-eqz v6, :cond_9

    .line 2355
    const-string/jumbo v1, "Mms"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "[MMS] copyPart: mkdirs for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v5, " failed!"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2356
    const/4 v1, 0x0

    .line 2377
    if-eqz v2, :cond_3

    .line 2379
    :try_start_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    .line 2356
    :cond_3
    return v1

    .line 2324
    :cond_4
    :try_start_3
    new-instance p2, Ljava/lang/String;

    invoke-direct {p2, v5}, Ljava/lang/String;-><init>([B)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_1

    .line 2372
    :catch_0
    move-exception v1

    move-object v3, v2

    move-object v2, v4

    .line 2374
    :goto_5
    :try_start_4
    const-string/jumbo v4, "Mms"

    const-string/jumbo v5, "IOException caught while opening or reading stream"

    invoke-static {v4, v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 2375
    const/4 v1, 0x0

    .line 2377
    if-eqz v3, :cond_5

    .line 2379
    :try_start_5
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5

    .line 2386
    :cond_5
    if-eqz v2, :cond_6

    .line 2388
    :try_start_6
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_6

    .line 2375
    :cond_6
    return v1

    .line 2335
    :cond_7
    :try_start_7
    sget-object v5, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    goto/16 :goto_2

    .line 2341
    :cond_8
    add-int/lit8 v5, v9, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v10

    invoke-virtual {v6, v5, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 2342
    const/4 v10, 0x0

    invoke-virtual {v6, v10, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    move-result-object v6

    goto/16 :goto_3

    .line 2380
    :catch_1
    move-exception v1

    .line 2382
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2383
    const/4 v1, 0x0

    return v1

    .line 2359
    :cond_9
    :try_start_8
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 2361
    const/16 v4, 0x1f40

    :try_start_9
    new-array v4, v4, [B

    .line 2363
    :goto_6
    invoke-virtual {v1, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_a

    .line 2364
    const/4 v7, 0x0

    invoke-virtual {v3, v4, v7, v6}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_6

    .line 2372
    :catch_2
    move-exception v1

    move-object v11, v3

    move-object v3, v2

    move-object v2, v11

    goto :goto_5

    .line 2369
    :cond_a
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v4, "android.intent.action.MEDIA_SCANNER_SCAN_FILE"

    .line 2370
    invoke-static {v5}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v5

    .line 2369
    invoke-direct {v1, v4, v5}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->sendBroadcast(Landroid/content/Intent;)V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    .line 2377
    :goto_7
    if-eqz v2, :cond_b

    .line 2379
    :try_start_a
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_a
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    .line 2386
    :cond_b
    if-eqz v3, :cond_c

    .line 2388
    :try_start_b
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_4

    .line 2396
    :cond_c
    const/4 v1, 0x1

    return v1

    .line 2380
    :catch_3
    move-exception v1

    .line 2382
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2383
    const/4 v1, 0x0

    return v1

    .line 2389
    :catch_4
    move-exception v1

    .line 2391
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2392
    const/4 v1, 0x0

    return v1

    .line 2380
    :catch_5
    move-exception v1

    .line 2382
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2383
    const/4 v1, 0x0

    return v1

    .line 2389
    :catch_6
    move-exception v1

    .line 2391
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2392
    const/4 v1, 0x0

    return v1

    .line 2376
    :catchall_0
    move-exception v1

    .line 2377
    :goto_8
    if-eqz v2, :cond_d

    .line 2379
    :try_start_c
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_c .. :try_end_c} :catch_7

    .line 2386
    :cond_d
    if-eqz v4, :cond_e

    .line 2388
    :try_start_d
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_8

    .line 2376
    :cond_e
    throw v1

    .line 2380
    :catch_7
    move-exception v1

    .line 2382
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2383
    const/4 v1, 0x0

    return v1

    .line 2389
    :catch_8
    move-exception v1

    .line 2391
    const-string/jumbo v2, "Mms"

    const-string/jumbo v3, "IOException caught while closing stream"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 2392
    const/4 v1, 0x0

    return v1

    .line 2376
    :catchall_1
    move-exception v1

    move-object v4, v3

    goto :goto_8

    :catchall_2
    move-exception v1

    move-object v4, v2

    move-object v2, v3

    goto :goto_8

    .line 2372
    :catch_9
    move-exception v1

    move-object v3, v2

    move-object v2, v4

    goto/16 :goto_5

    :cond_f
    move-object v3, v5

    goto/16 :goto_4

    :cond_10
    move-object v3, v4

    goto :goto_7

    :cond_11
    move-object v3, v1

    goto/16 :goto_0
.end method

.method private createImageDialogOptions(Z)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, -0x2

    const/4 v7, 0x0

    const/16 v6, 0x8

    .line 3654
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageMode:I

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    .line 3655
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3656
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 3657
    const v2, 0x7f04001d

    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 3659
    const v0, 0x7f0f0091

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    .line 3660
    const v0, 0x7f0f0093

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    .line 3661
    const v0, 0x7f0f0095

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    .line 3662
    const v0, 0x7f0f0097

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    .line 3664
    const v0, 0x7f0f0094

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    .line 3665
    const v0, 0x7f0f0096

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    .line 3666
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3667
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3670
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "1. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0113

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3671
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "2. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0292

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3672
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3673
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3676
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3677
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3679
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v9, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 3683
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$46;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$46;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 3718
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    .line 3720
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 3721
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 3722
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3724
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$47;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$47;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3731
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 3732
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v7}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v7, v1, v7, v7}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 3733
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 3734
    invoke-virtual {v0, v9, v8}, Landroid/view/Window;->setLayout(II)V

    .line 3737
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 3738
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 3739
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 3740
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 3742
    return-void
.end method

.method public static createIntent(Landroid/content/Context;J)Landroid/content/Intent;
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 8203
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 8205
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-lez v1, :cond_0

    .line 8206
    invoke-static {p1, p2}, Lcom/android/mms/data/Conversation;->getUri(J)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 8207
    sput-boolean v4, Lcom/android/mms/ui/ComposeMessageActivity;->mHaveRecipients:Z

    .line 8208
    const/4 v1, 0x0

    sput-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 8213
    :goto_0
    return-object v0

    .line 8210
    :cond_0
    sput-boolean v4, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    goto :goto_0
.end method

.method public static createIntent(Landroid/content/Context;JLjava/lang/String;)Landroid/content/Intent;
    .locals 5

    .prologue
    .line 8217
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ComposeMessageActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 8219
    const-string/jumbo v1, "start_compose_from"

    invoke-virtual {v0, v1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 8220
    const-wide/16 v2, 0x0

    cmp-long v1, p1, v2

    if-lez v1, :cond_0

    .line 8221
    invoke-static {p1, p2}, Lcom/android/mms/data/Conversation;->getUri(J)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 8223
    const/4 v1, 0x0

    sput-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 8229
    :goto_0
    return-object v0

    .line 8225
    :cond_0
    const/4 v1, 0x1

    sput-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    goto :goto_0
.end method

.method private createListDialogOptions()V
    .locals 9

    .prologue
    const/4 v8, -0x1

    const/4 v7, -0x2

    const/4 v6, 0x0

    .line 6149
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachMode:I

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    .line 6150
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 6151
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 6152
    const v2, 0x7f04001d

    invoke-virtual {v0, v2, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 6154
    const v0, 0x7f0f0091

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    .line 6155
    const v0, 0x7f0f0093

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    .line 6156
    const v0, 0x7f0f0095

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    .line 6157
    const v0, 0x7f0f0097

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    .line 6159
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "1. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0112

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6160
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "2. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0114

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6161
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "3. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0264

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6162
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "4. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0265

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 6164
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6165
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6166
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6167
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6169
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v8, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 6174
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$79;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$79;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 6227
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    .line 6229
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 6230
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 6231
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 6233
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$80;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$80;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 6240
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 6241
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v6}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v6, v1, v6, v6}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 6242
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 6243
    invoke-virtual {v0, v8, v7}, Landroid/view/Window;->setLayout(II)V

    .line 6246
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 6247
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 6248
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 6249
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 6250
    return-void
.end method

.method private createVideoDialogOptions(Z)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, -0x2

    const/4 v7, 0x0

    const/16 v6, 0x8

    .line 3533
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoMode:I

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    .line 3534
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3535
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 3536
    const v2, 0x7f04001d

    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 3538
    const v0, 0x7f0f0091

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    .line 3539
    const v0, 0x7f0f0093

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    .line 3540
    const v0, 0x7f0f0095

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    .line 3541
    const v0, 0x7f0f0097

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    .line 3543
    const v0, 0x7f0f0094

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    .line 3544
    const v0, 0x7f0f0096

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    .line 3545
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3546
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3549
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "1. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0115

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3550
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "2. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0292

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3551
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3552
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3554
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3555
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3557
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v9, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 3561
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$44;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$44;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 3596
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    .line 3598
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 3599
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 3600
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3602
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$45;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$45;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3609
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 3610
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v7}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v7, v1, v7, v7}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 3611
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 3612
    invoke-virtual {v0, v9, v8}, Landroid/view/Window;->setLayout(II)V

    .line 3615
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 3616
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 3617
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 3618
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 3620
    return-void
.end method

.method private createsaveDraftDialogOptions(Ljava/lang/Runnable;)V
    .locals 10

    .prologue
    const/4 v9, -0x1

    const/4 v8, -0x2

    const/4 v7, 0x0

    const/16 v6, 0x8

    .line 3415
    iput-object p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRunnable:Ljava/lang/Runnable;

    .line 3416
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftMode:I

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    .line 3417
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 3418
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 3419
    const v2, 0x7f04001d

    invoke-virtual {v0, v2, v7}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 3421
    const v0, 0x7f0f0091

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    .line 3422
    const v0, 0x7f0f0093

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    .line 3423
    const v0, 0x7f0f0095

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    .line 3424
    const v0, 0x7f0f0097

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    .line 3426
    const v0, 0x7f0f0094

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    .line 3427
    const v0, 0x7f0f0096

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    .line 3428
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3429
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeImageLine:Landroid/widget/ImageView;

    invoke-virtual {v0, v6}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 3432
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "1. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0290

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3433
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "2. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0a0291

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3434
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3435
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 3437
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3438
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3440
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v9, v8}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 3444
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$42;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$42;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 3480
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    .line 3481
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog;->requestWindowFeature(I)Z

    .line 3482
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    .line 3483
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3485
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$43;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$43;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 3492
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 3493
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v7}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v7, v1, v7, v7}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 3494
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 3495
    invoke-virtual {v0, v9, v8}, Landroid/view/Window;->setLayout(II)V

    .line 3498
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 3499
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 3500
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 3501
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 3503
    return-void
.end method

.method private determinePalette(I)Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;
    .locals 2

    .prologue
    .line 9274
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 9275
    if-eqz p1, :cond_0

    .line 9276
    new-instance v1, Lcom/android/mms/util/MaterialColorMapUtils;

    invoke-direct {v1, v0}, Lcom/android/mms/util/MaterialColorMapUtils;-><init>(Landroid/content/res/Resources;)V

    .line 9277
    invoke-virtual {v1, p1}, Lcom/android/mms/util/MaterialColorMapUtils;->calculatePrimaryAndSecondaryColor(I)Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;

    move-result-object v0

    return-object v0

    .line 9280
    :cond_0
    invoke-static {v0}, Lcom/android/mms/util/MaterialColorMapUtils;->getDefaultPrimaryAndSecondaryColors(Landroid/content/res/Resources;)Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;

    move-result-object v0

    return-object v0
.end method

.method private dialRecipient()V
    .locals 5

    .prologue
    .line 4229
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4230
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    .line 4231
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.CALL"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "tel:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 4232
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 4234
    :cond_0
    return-void
.end method

.method private dismissMsimDialog()V
    .locals 1

    .prologue
    .line 1315
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1316
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 1318
    :cond_0
    return-void
.end method

.method private drawBottomPanel()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 5980
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->resetCounter()V

    .line 5982
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSlideshow()Z

    move-result v0

    .line 6001
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    .line 6002
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 6005
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 6008
    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v1, :cond_1

    .line 6009
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextKeepState(Ljava/lang/CharSequence;)V

    .line 6012
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 6016
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->onKeyboardStateChanged()V

    .line 6017
    return-void

    .line 6014
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private drawTopPanel(Z)V
    .locals 2

    .prologue
    .line 6027
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/AttachmentEditor;->update(Lcom/android/mms/data/WorkingMessage;)Z

    .line 6029
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorScrollView:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 6032
    if-nez p1, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    :goto_0
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 6033
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6034
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSubject()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    .line 6035
    :goto_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 6036
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/model/SlideshowModel;->setSubjectSize(I)V

    .line 6038
    :cond_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_1

    .line 6039
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentEditor;->hideSlideshowSendButton()V

    .line 6042
    :cond_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    .line 6043
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->onKeyboardStateChanged()V

    .line 6044
    return-void

    .line 6032
    :cond_2
    const/4 v0, 0x1

    goto :goto_0

    .line 6034
    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private editMessageItem(Lcom/android/mms/ui/MessageItem;)V
    .locals 2

    .prologue
    .line 1983
    const-string/jumbo v0, "sms"

    iget-object v1, p1, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1984
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->editSmsMessageItem(Lcom/android/mms/ui/MessageItem;)V

    .line 1988
    :goto_0
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->isFailedMessage()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    .line 1990
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initRecipientsEditor()V

    .line 1992
    :cond_0
    return-void

    .line 1986
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->editMmsMessageItem(Lcom/android/mms/ui/MessageItem;)V

    goto :goto_0
.end method

.method private editMmsMessageItem(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2035
    invoke-static {p0, p1}, Lcom/android/mms/data/WorkingMessage;->load(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    .line 2036
    if-nez v0, :cond_0

    .line 2037
    return-void

    .line 2041
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 2043
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 2044
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 2046
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->drawTopPanel(Z)V

    .line 2051
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, p2, v2}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 2053
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2054
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 2056
    :cond_1
    return-void
.end method

.method private editMmsMessageItem(Lcom/android/mms/ui/MessageItem;)V
    .locals 2

    .prologue
    .line 2030
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    iget-object v1, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->editMmsMessageItem(Landroid/net/Uri;Ljava/lang/String;)V

    .line 2031
    return-void
.end method

.method private editSlideshow()V
    .locals 4

    .prologue
    .line 732
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 733
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSubject()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    .line 739
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v1

    new-instance v2, Lcom/android/mms/ui/ComposeMessageActivity$24;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/ComposeMessageActivity$24;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 745
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$25;

    invoke-direct {v3, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$25;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 759
    const v0, 0x7f0a0086

    .line 739
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 760
    return-void

    .line 733
    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private editSmsMessageItem(JLjava/lang/String;)V
    .locals 7

    .prologue
    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 2006
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    monitor-enter v1

    .line 2007
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getMessageCount()I

    move-result v0

    if-gt v0, v5, :cond_0

    .line 2008
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->clearThreadId()V

    .line 2010
    const-wide/16 v2, -0x2

    .line 2009
    invoke-static {v2, v3}, Lcom/android/mms/transaction/MessagingNotification;->setCurrentlyDisplayedThreadId(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    monitor-exit v1

    .line 2014
    sget-object v0, Landroid/provider/Telephony$Sms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, p1, p2}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 2016
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mContentResolver:Landroid/content/ContentResolver;

    .line 2015
    invoke-static {p0, v1, v0, v4, v4}, Landroid/database/sqlite/SqliteWrapper;->delete(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0

    .line 2017
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1, p3}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    .line 2022
    if-lez v0, :cond_1

    .line 2023
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    if-ne v0, v5, :cond_1

    .line 2024
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/MessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 2027
    :cond_1
    return-void

    .line 2006
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private editSmsMessageItem(Lcom/android/mms/ui/MessageItem;)V
    .locals 3

    .prologue
    .line 1995
    iget-wide v0, p1, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    iget-object v2, p1, Lcom/android/mms/ui/MessageItem;->mBody:Ljava/lang/String;

    invoke-direct {p0, v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->editSmsMessageItem(JLjava/lang/String;)V

    .line 1996
    return-void
.end method

.method private exitComposeMessageActivity(Ljava/lang/Runnable;)V
    .locals 3

    .prologue
    .line 3959
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->isWorthSaving()Z

    move-result v0

    if-nez v0, :cond_0

    .line 3960
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 3961
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 3962
    return-void

    .line 3964
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3968
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    .line 3970
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DialogKeyListener:Landroid/content/DialogInterface$OnKeyListener;

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getValidNumCount()I

    move-result v1

    sget-object v2, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 3969
    invoke-static {p0, v0, v1, v2}, Lcom/android/mms/ui/MessageUtils;->showDiscardDraftConfirmDialog(Landroid/content/Context;Landroid/content/DialogInterface$OnKeyListener;ILandroid/widget/MenuBar;)V

    .line 3972
    return-void

    .line 3974
    :cond_1
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->createsaveDraftDialogOptions(Ljava/lang/Runnable;)V

    .line 3977
    return-void
.end method

.method private forwardMessage()V
    .locals 4

    .prologue
    .line 8901
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    .line 8903
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v1

    new-instance v2, Lcom/android/mms/ui/ComposeMessageActivity$92;

    invoke-direct {v2, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$92;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    .line 8942
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$93;

    invoke-direct {v3, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$93;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    .line 8974
    const v0, 0x7f0a0086

    .line 8903
    invoke-virtual {v1, v2, v3, v0}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 8975
    return-void
.end method

.method private getAttachFilePath(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v2, 0x0

    .line 8397
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->URI_SCHEME_CONTENT:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 8398
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->URI_HOST_MEDIA:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 8397
    if-eqz v0, :cond_2

    .line 8399
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    move-object v1, p2

    move-object v3, v2

    move-object v4, v2

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 8401
    if-eqz v1, :cond_1

    .line 8403
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 8404
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->FILE_PATH_COLUMN:Ljava/lang/String;

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    .line 8407
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 8404
    return-object v0

    .line 8407
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 8410
    :cond_1
    return-object v2

    .line 8406
    :catchall_0
    move-exception v0

    .line 8407
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 8406
    throw v0

    .line 8412
    :cond_2
    invoke-virtual {p2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getAttachmentMimeType(Landroid/net/Uri;)Ljava/lang/String;
    .locals 8

    .prologue
    const/4 v6, 0x0

    .line 5815
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 5816
    const-string/jumbo v1, "*/*"

    .line 5817
    invoke-static {p1}, Lcom/android/mms/model/MediaModel;->isFileUri(Landroid/net/Uri;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 5818
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/webkit/MimeTypeMap;->getFileExtensionFromUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 5819
    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->is3GPP(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/android/mms/ui/MessageUtils;->is3GPP2(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 5820
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v2}, Lcom/android/mms/ui/MessageUtils;->getMimeType(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5821
    const-string/jumbo v1, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "remap file "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, " to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5845
    :cond_1
    :goto_0
    const-string/jumbo v1, "Mms"

    const/4 v2, 0x2

    invoke-static {v1, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 5846
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getAttachmentMimeType "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, " ="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5848
    :cond_2
    return-object v0

    .line 5824
    :cond_3
    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v7

    .line 5825
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_9

    .line 5828
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p1

    :try_start_0
    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 5829
    if-eqz v1, :cond_5

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 5831
    const-string/jumbo v0, "mime_type"

    .line 5830
    invoke-interface {v1, v0}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;
    :try_end_1
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_3
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v7

    move-object v0, v7

    .line 5838
    :goto_1
    if-eqz v1, :cond_4

    .line 5839
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 5842
    :cond_4
    :goto_2
    if-nez v0, :cond_1

    const-string/jumbo v0, ""

    goto :goto_0

    :cond_5
    move-object v0, v7

    .line 5829
    goto :goto_1

    .line 5835
    :catch_0
    move-exception v0

    move-object v1, v6

    .line 5836
    :goto_3
    :try_start_2
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getAttachmentMimeType "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 5838
    if-eqz v1, :cond_6

    .line 5839
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    :cond_6
    :goto_4
    move-object v0, v7

    goto :goto_2

    .line 5833
    :catch_1
    move-exception v0

    move-object v1, v6

    .line 5834
    :goto_5
    :try_start_3
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "getAttachmentMimeType "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    .line 5838
    if-eqz v1, :cond_6

    .line 5839
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    goto :goto_4

    .line 5837
    :catchall_0
    move-exception v0

    move-object v1, v6

    .line 5838
    :goto_6
    if-eqz v1, :cond_7

    .line 5839
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 5837
    :cond_7
    throw v0

    :catchall_1
    move-exception v0

    goto :goto_6

    .line 5833
    :catch_2
    move-exception v0

    goto :goto_5

    .line 5835
    :catch_3
    move-exception v0

    goto :goto_3

    :cond_8
    move-object v0, v7

    goto :goto_1

    :cond_9
    move-object v0, v7

    goto/16 :goto_0

    :cond_a
    move-object v0, v1

    goto/16 :goto_0
.end method

.method private getBody(Landroid/net/Uri;)Ljava/lang/String;
    .locals 6

    .prologue
    const/4 v5, 0x0

    .line 8233
    if-nez p1, :cond_0

    .line 8234
    return-object v5

    .line 8236
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object v0

    .line 8237
    const-string/jumbo v1, "?"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 8238
    return-object v5

    .line 8240
    :cond_1
    const/16 v1, 0x3f

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    .line 8241
    const-string/jumbo v1, "&"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 8242
    const/4 v0, 0x0

    array-length v2, v1

    :goto_0
    if-ge v0, v2, :cond_3

    aget-object v3, v1, v0

    .line 8243
    const-string/jumbo v4, "body="

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 8245
    const/4 v4, 0x5

    :try_start_0
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "UTF-8"

    invoke-static {v3, v4}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    return-object v0

    .line 8246
    :catch_0
    move-exception v3

    .line 8242
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 8249
    :cond_3
    return-object v5
.end method

.method private getContext()Landroid/content/Context;
    .locals 0

    .prologue
    .line 8460
    return-object p0
.end method

.method private getMakRequestCode(ZI)I
    .locals 1

    .prologue
    .line 4576
    if-eqz p1, :cond_0

    .line 4577
    const/high16 v0, 0x10000

    or-int/2addr v0, p2

    return v0

    .line 4579
    :cond_0
    return p2
.end method

.method private getMediaStateFilter()Landroid/content/IntentFilter;
    .locals 2

    .prologue
    .line 8388
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 8389
    const-string/jumbo v1, "android.intent.action.MEDIA_BAD_REMOVAL"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 8390
    const-string/jumbo v1, "android.intent.action.MEDIA_REMOVED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 8391
    const-string/jumbo v1, "android.intent.action.MEDIA_UNMOUNTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 8392
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->BROADCAST_DATA_SCHEME:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addDataScheme(Ljava/lang/String;)V

    .line 8393
    return-object v0
.end method

.method private getMessageDate(Landroid/net/Uri;)J
    .locals 8

    .prologue
    const/4 v7, 0x1

    const/4 v2, 0x0

    const/4 v4, 0x0

    .line 7603
    if-eqz p1, :cond_1

    .line 7604
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mContentResolver:Landroid/content/ContentResolver;

    .line 7605
    new-array v3, v7, [Ljava/lang/String;

    const-string/jumbo v0, "date"

    aput-object v0, v3, v2

    move-object v0, p0

    move-object v2, p1

    move-object v5, v4

    move-object v6, v4

    .line 7604
    invoke-static/range {v0 .. v6}, Landroid/database/sqlite/SqliteWrapper;->query(Landroid/content/Context;Landroid/content/ContentResolver;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 7606
    if-eqz v1, :cond_1

    .line 7608
    :try_start_0
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-ne v0, v7, :cond_0

    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7609
    const/4 v0, 0x0

    invoke-interface {v1, v0}, Landroid/database/Cursor;->getLong(I)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-wide v2

    const-wide/16 v4, 0x3e8

    mul-long/2addr v2, v4

    .line 7612
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 7609
    return-wide v2

    .line 7612
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 7616
    :cond_1
    const-wide/16 v0, -0x1

    return-wide v0

    .line 7611
    :catchall_0
    move-exception v0

    .line 7612
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 7611
    throw v0
.end method

.method private getRecipients()Lcom/android/mms/data/ContactList;
    .locals 1

    .prologue
    .line 2459
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2460
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->sEmptyContactList:Lcom/android/mms/data/ContactList;

    if-nez v0, :cond_0

    .line 2461
    new-instance v0, Lcom/android/mms/data/ContactList;

    invoke-direct {v0}, Lcom/android/mms/data/ContactList;-><init>()V

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->sEmptyContactList:Lcom/android/mms/data/ContactList;

    .line 2463
    :cond_0
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->sEmptyContactList:Lcom/android/mms/data/ContactList;

    return-object v0

    .line 2465
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    return-object v0
.end method

.method private getRequestCode(I)I
    .locals 1

    .prologue
    .line 4572
    const v0, -0x10001

    and-int/2addr v0, p1

    return v0
.end method

.method private getResourcesString(ILjava/lang/String;)Ljava/lang/String;
    .locals 3

    .prologue
    .line 5971
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 5972
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p2, v1, v2

    invoke-virtual {v0, p1, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSelectedCursor()Landroid/database/Cursor;
    .locals 1

    .prologue
    .line 9842
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentSelectedCursor:Landroid/database/Cursor;

    return-object v0
.end method

.method public static getSelectedItem()Lcom/android/mms/ui/MessageItem;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 9521
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    if-eqz v0, :cond_0

    .line 9522
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    return-object v0

    .line 9524
    :cond_0
    return-object v1
.end method

.method public static getSendContactColor()I
    .locals 1

    .prologue
    .line 9288
    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendContactColor:I

    return v0
.end method

.method private getSizeWithOverHead(I)I
    .locals 1

    .prologue
    .line 7345
    add-int/lit16 v0, p1, 0x400

    add-int/lit8 v0, v0, -0x1

    div-int/lit16 v0, v0, 0x400

    add-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private getSlideNumber()I
    .locals 2

    .prologue
    .line 4550
    const/4 v0, 0x0

    .line 4551
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v1

    .line 4552
    if-eqz v1, :cond_0

    .line 4553
    invoke-virtual {v1}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    .line 4555
    :cond_0
    return v0
.end method

.method private getUniqueDestination(Ljava/lang/String;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    .prologue
    .line 2400
    new-instance v1, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v2, "."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2402
    const/4 v0, 0x2

    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2403
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string/jumbo v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2402
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2405
    :cond_0
    return-object v1
.end method

.method private getVTCapability(Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 9505
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    if-eqz v0, :cond_0

    .line 9508
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    invoke-interface {v0, p1}, Lorg/codeaurora/presenceserv/IPresenceService;->hasVTCapability(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 9511
    return v0

    .line 9512
    :catch_0
    move-exception v0

    .line 9513
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getVTCapability ERROR "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9516
    :cond_0
    return v4
.end method

.method private getValidNumCount()I
    .locals 2

    .prologue
    .line 4007
    const/4 v0, -0x2

    .line 4008
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1}, Lcom/android/mms/ui/RecipientsEditor;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 4009
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->getValidRecipientsCount(Z)I

    move-result v0

    .line 4011
    :cond_0
    return v0
.end method

.method private gfProcessAddRecipients(Landroid/content/Intent;)V
    .locals 7

    .prologue
    const/4 v1, 0x1

    .line 5074
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsProcessPickedRecipients:Z

    .line 5075
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    .line 5076
    new-instance v5, Landroid/app/ProgressDialog;

    invoke-direct {v5, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 5077
    const v0, 0x7f0a016a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 5078
    const v0, 0x7f0a016b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 5079
    invoke-virtual {v5, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 5080
    const/4 v0, 0x0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 5082
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$59;

    invoke-direct {v3, p0, v5}, Lcom/android/mms/ui/ComposeMessageActivity$59;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/app/ProgressDialog;)V

    .line 5090
    const-wide/16 v0, 0x3e8

    invoke-virtual {v2, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 5092
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$60;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity$60;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/os/Handler;Ljava/lang/Runnable;Landroid/content/Intent;Landroid/app/ProgressDialog;)V

    .line 5153
    const-string/jumbo v1, "ComoseMessageActivity.processPickResult"

    .line 5092
    invoke-direct {v6, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    .line 5155
    return-void
.end method

.method private goToConversationList()V
    .locals 2

    .prologue
    .line 4022
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->finish()V

    .line 4023
    const-string/jumbo v0, ""

    .line 4024
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 4025
    if-eqz v1, :cond_0

    .line 4026
    const-string/jumbo v0, "start_compose_from"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4028
    :cond_0
    const-class v1, Lcom/android/mms/ui/SearchConversationActivity;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 4029
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 4035
    :goto_0
    return-void

    .line 4030
    :cond_1
    const-class v1, Lcom/android/mms/ui/NotificationConversationList;

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4031
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/NotificationConversationList;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 4033
    :cond_2
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/ConversationList;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0
.end method

.method private handleAddAttachmentError(II)V
    .locals 3

    .prologue
    .line 5310
    if-nez p1, :cond_0

    .line 5311
    return-void

    .line 5313
    :cond_0
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "handleAddAttachmentError: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 5315
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$63;

    invoke-direct {v0, p0, p2, p1}, Lcom/android/mms/ui/ComposeMessageActivity$63;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;II)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 5370
    return-void
.end method

.method private handleForwardedMessage()Z
    .locals 10

    .prologue
    const/16 v6, 0x8

    const/4 v1, 0x0

    const/4 v9, 0x0

    const/4 v3, 0x1

    .line 5597
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    .line 5601
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    if-nez v0, :cond_1

    .line 5602
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    if-eqz v0, :cond_0

    .line 5603
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/Conversation;->setHasMmsForward(Z)V

    .line 5605
    :cond_0
    return v1

    .line 5607
    :cond_1
    sput-boolean v3, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 5609
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    if-eqz v0, :cond_2

    .line 5610
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v3}, Lcom/android/mms/data/Conversation;->setHasMmsForward(Z)V

    .line 5611
    const-string/jumbo v0, "msg_recipient"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getStringArrayExtra(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 5612
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v4, v0}, Lcom/android/mms/data/Conversation;->setForwardRecipientNumber([Ljava/lang/String;)V

    .line 5614
    :cond_2
    const-string/jumbo v0, "msg_uri"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 5616
    const-string/jumbo v4, "Mms"

    const/4 v5, 0x3

    invoke-static {v4, v5}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 5617
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 5620
    :cond_3
    if-eqz v0, :cond_9

    .line 5621
    invoke-static {p0, v0}, Lcom/android/mms/data/WorkingMessage;->load(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 5622
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v4, "subject"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 5628
    :goto_0
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v7

    .line 5629
    if-eqz v7, :cond_a

    invoke-virtual {v7}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {v7}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_a

    move v6, v1

    move v4, v1

    .line 5632
    :goto_1
    invoke-virtual {v7}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-ge v6, v0, :cond_b

    .line 5633
    invoke-virtual {v7}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v8

    .line 5634
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->hasAudio()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 5636
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v0

    .line 5637
    invoke-virtual {v0}, Lcom/android/mms/model/AudioModel;->getMediaSize()I

    move-result v5

    .line 5638
    const-string/jumbo v1, "audio"

    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/AudioModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5639
    add-int/lit8 v4, v4, 0x1

    .line 5641
    :cond_4
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->hasImage()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 5642
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v0

    .line 5643
    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getMediaSize()I

    move-result v5

    .line 5644
    const-string/jumbo v1, "image"

    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5645
    add-int/lit8 v4, v4, 0x1

    .line 5647
    :cond_5
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->hasVideo()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 5648
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v0

    .line 5649
    invoke-virtual {v0}, Lcom/android/mms/model/VideoModel;->getMediaSize()I

    move-result v5

    .line 5650
    const-string/jumbo v1, "video"

    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VideoModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5651
    add-int/lit8 v4, v4, 0x1

    .line 5653
    :cond_6
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->hasVcard()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 5654
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    .line 5655
    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getMediaSize()I

    move-result v5

    .line 5656
    const-string/jumbo v1, "vcard"

    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 5658
    add-int/lit8 v4, v4, 0x1

    .line 5662
    :cond_7
    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->hasText()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 5663
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v8}, Lcom/android/mms/model/SlideModel;->getText()Lcom/android/mms/model/TextModel;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/model/TextModel;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    .line 5632
    :cond_8
    add-int/lit8 v0, v6, 0x1

    move v6, v0

    goto/16 :goto_1

    .line 5624
    :cond_9
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v4, "sms_body"

    invoke-virtual {v2, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_0

    .line 5669
    :cond_a
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->removeAllViews()V

    .line 5670
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v6}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 5671
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 5676
    :cond_b
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v9}, Lcom/android/mms/ui/MessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 5678
    return v3
.end method

.method private handleResendMessage()V
    .locals 8

    .prologue
    const-wide/16 v6, 0x0

    const/4 v5, 0x0

    .line 2921
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 2922
    const-string/jumbo v0, "needResend"

    invoke-virtual {v1, v0, v5}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 2923
    if-nez v0, :cond_0

    .line 2924
    return-void

    .line 2926
    :cond_0
    const-string/jumbo v0, "message_id"

    invoke-virtual {v1, v0, v6, v7}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    .line 2927
    const-string/jumbo v0, "message_type"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2928
    cmp-long v4, v2, v6

    if-eqz v4, :cond_1

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    xor-int/lit8 v4, v4, 0x1

    if-eqz v4, :cond_1

    .line 2929
    const-string/jumbo v4, "sms"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2930
    const-string/jumbo v0, "message_body"

    invoke-virtual {v1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2931
    invoke-direct {p0, v2, v3, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->editSmsMessageItem(JLjava/lang/String;)V

    .line 2932
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 2933
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    .line 2949
    :cond_1
    :goto_0
    return-void

    .line 2935
    :cond_2
    sget-object v0, Landroid/provider/Telephony$Mms;->CONTENT_URI:Landroid/net/Uri;

    invoke-static {v0, v2, v3}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 2936
    const-string/jumbo v0, ""

    .line 2937
    const-string/jumbo v3, "message_subject"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2938
    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 2939
    const-string/jumbo v0, "message_subject_charset"

    invoke-virtual {v1, v0, v5}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 2940
    new-instance v1, Lcom/google/android/mms/pdu/EncodedStringValue;

    .line 2941
    invoke-static {v3}, Lcom/google/android/mms/pdu/PduPersister;->getBytes(Ljava/lang/String;)[B

    move-result-object v3

    .line 2940
    invoke-direct {v1, v0, v3}, Lcom/google/android/mms/pdu/EncodedStringValue;-><init>(I[B)V

    .line 2942
    invoke-virtual {v1}, Lcom/google/android/mms/pdu/EncodedStringValue;->getString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->cleanseMmsSubject(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2944
    :cond_3
    invoke-direct {p0, v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->editMmsMessageItem(Landroid/net/Uri;Ljava/lang/String;)V

    .line 2945
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 2946
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    goto :goto_0
.end method

.method private handleSendIntent()Z
    .locals 11

    .prologue
    const/4 v10, 0x2

    const v9, 0x7f0a0084

    const/4 v8, 0x0

    const/4 v1, 0x0

    const/4 v7, 0x1

    .line 5683
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 5684
    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    .line 5685
    if-nez v2, :cond_0

    .line 5686
    return v1

    .line 5688
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v3

    .line 5689
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v4

    .line 5690
    const-string/jumbo v5, "android.intent.action.SEND"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    .line 5691
    const-string/jumbo v4, "android.intent.extra.STREAM"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 5693
    const-string/jumbo v4, "IsMultiple"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 5694
    if-nez v0, :cond_1

    .line 5695
    const-string/jumbo v0, "android.intent.extra.STREAM"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 5696
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v1

    new-instance v2, Lcom/android/mms/ui/ComposeMessageActivity$76;

    invoke-direct {v2, p0, v0, v3}, Lcom/android/mms/ui/ComposeMessageActivity$76;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;Ljava/lang/String;)V

    invoke-virtual {v1, v2, v8, v9}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 5750
    :goto_0
    return v7

    .line 5706
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    .line 5707
    const-string/jumbo v4, "MultipleStream"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 5708
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    .line 5709
    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 5710
    add-int v5, v4, v0

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v6

    if-le v5, v6, :cond_3

    .line 5711
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v2

    sub-int v0, v2, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 5715
    new-array v2, v10, [Ljava/lang/Object;

    .line 5716
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v7

    .line 5715
    const v0, 0x7f0a02be

    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 5713
    invoke-static {p0, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 5718
    return v7

    :cond_2
    move v0, v1

    .line 5708
    goto :goto_1

    .line 5726
    :cond_3
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v0

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$77;

    invoke-direct {v1, p0, v3, v4, v2}, Lcom/android/mms/ui/ComposeMessageActivity$77;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;ILjava/util/ArrayList;)V

    invoke-virtual {v0, v1, v8, v9}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    goto :goto_0

    .line 5751
    :cond_4
    const-string/jumbo v0, "android.intent.extra.TEXT"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 5752
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v1, "android.intent.extra.TEXT"

    invoke-virtual {v2, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    .line 5753
    return v7

    .line 5755
    :cond_5
    const-string/jumbo v0, "android.intent.action.SEND_MULTIPLE"

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 5756
    const-string/jumbo v0, "android.intent.extra.STREAM"

    invoke-virtual {v2, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v0

    .line 5755
    if-eqz v0, :cond_8

    .line 5757
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    .line 5758
    const-string/jumbo v4, "android.intent.extra.STREAM"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 5759
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    .line 5760
    :goto_2
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    .line 5761
    add-int v5, v4, v0

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v6

    if-le v5, v6, :cond_7

    .line 5762
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v2

    sub-int v0, v2, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 5766
    new-array v2, v10, [Ljava/lang/Object;

    .line 5767
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    aput-object v0, v2, v7

    .line 5766
    const v0, 0x7f0a02be

    invoke-virtual {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 5764
    invoke-static {p0, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 5769
    return v7

    :cond_6
    move v0, v1

    .line 5759
    goto :goto_2

    .line 5777
    :cond_7
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v0

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$78;

    invoke-direct {v1, p0, v3, v4, v2}, Lcom/android/mms/ui/ComposeMessageActivity$78;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;ILjava/util/ArrayList;)V

    invoke-virtual {v0, v1, v8, v9}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    .line 5800
    return v7

    .line 5802
    :cond_8
    return v1
.end method

.method private handleUnsupportedTypeWarning(Ljava/lang/Runnable;)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 9169
    if-eqz p1, :cond_0

    .line 9170
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 9171
    const v1, 0x7f0a0215

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 9172
    const v1, 0x7f0a0216

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 9173
    const v1, 0x7f0200ab

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setIcon(I)Landroid/app/AlertDialog$Builder;

    .line 9175
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$94;

    invoke-direct {v1, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$94;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/Runnable;)V

    .line 9174
    const v2, 0x7f0a0099

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9184
    const v1, 0x7f0a009a

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 9185
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 9187
    :cond_0
    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .prologue
    .line 7521
    const-string/jumbo v0, "input_method"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    .line 7522
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 7523
    return-void
.end method

.method private hideOrShowTopPanel()V
    .locals 2

    .prologue
    .line 2830
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    .line 2831
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTopPanel:Landroid/view/View;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 2833
    return-void

    .line 2831
    :cond_0
    const/16 v0, 0x8

    goto :goto_0
.end method

.method private hideRecipientEditor()V
    .locals 2

    .prologue
    .line 4038
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_0

    .line 4039
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 4040
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setVisibility(I)V

    .line 4041
    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/mms/ui/ComposeMessageActivity;->mHaveRecipients:Z

    .line 4047
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideOrShowTopPanel()V

    .line 4049
    :cond_0
    return-void
.end method

.method private initActivityState(Landroid/os/Bundle;)V
    .locals 10

    .prologue
    const-wide/16 v8, 0x0

    const/4 v6, 0x4

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 7620
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 7621
    sput-boolean v4, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 7622
    if-eqz p1, :cond_1

    .line 7623
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string/jumbo v1, "android.intent.action.VIEW"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setIntent(Landroid/content/Intent;)V

    .line 7624
    const-string/jumbo v0, "recipients"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7627
    invoke-static {v0, v4, v5}, Lcom/android/mms/data/ContactList;->getByNumbers(Ljava/lang/String;ZZ)Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 7626
    invoke-static {p0, v0, v4}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;Lcom/android/mms/data/ContactList;Z)Lcom/android/mms/data/Conversation;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 7629
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->addRecipientsListeners()V

    .line 7630
    const-string/jumbo v0, "exit_on_sent"

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    .line 7631
    const-string/jumbo v0, "forwarded_message"

    invoke-virtual {p1, v0, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    .line 7633
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-eqz v0, :cond_0

    .line 7634
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MessageListView;->setVisibility(I)V

    .line 7636
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, p1}, Lcom/android/mms/data/WorkingMessage;->readStateFromBundle(Landroid/os/Bundle;)V

    .line 7638
    return-void

    .line 7642
    :cond_1
    const-string/jumbo v1, "thread_id"

    invoke-virtual {v0, v1, v8, v9}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    .line 7643
    cmp-long v1, v2, v8

    if-lez v1, :cond_4

    .line 7645
    invoke-static {p0, v2, v3, v4}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;JZ)Lcom/android/mms/data/Conversation;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 7667
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->addRecipientsListeners()V

    .line 7668
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadIdIfRunning()V

    .line 7670
    const-string/jumbo v1, "exit_on_sent"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    .line 7671
    const-string/jumbo v1, "forwarded_message"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    .line 7672
    const-string/jumbo v1, "reply_message"

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mReplyMessageMode:Z

    .line 7673
    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-eqz v1, :cond_2

    .line 7674
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v1, v6}, Lcom/android/mms/ui/MessageListView;->setVisibility(I)V

    .line 7676
    :cond_2
    const-string/jumbo v1, "sms_body"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 7677
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v2, "sms_body"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    .line 7679
    :cond_3
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v2, "subject"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0, v4}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 7680
    return-void

    .line 7647
    :cond_4
    invoke-virtual {v0}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 7648
    if-eqz v1, :cond_5

    .line 7651
    invoke-static {p0, v1, v4}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/android/mms/data/Conversation;

    move-result-object v2

    iput-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 7652
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-direct {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->getBody(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 7655
    :cond_5
    const-string/jumbo v1, "address"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 7656
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_6

    .line 7658
    invoke-static {v1, v4, v5}, Lcom/android/mms/data/ContactList;->getByNumbers(Ljava/lang/String;ZZ)Lcom/android/mms/data/ContactList;

    move-result-object v1

    invoke-static {p0, v1, v4}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;Lcom/android/mms/data/ContactList;Z)Lcom/android/mms/data/Conversation;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    goto :goto_0

    .line 7662
    :cond_6
    sput-boolean v5, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    .line 7663
    invoke-static {p0}, Lcom/android/mms/data/Conversation;->createNew(Landroid/content/Context;)Lcom/android/mms/data/Conversation;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    goto/16 :goto_0
.end method

.method private initFocus()V
    .locals 1

    .prologue
    .line 7683
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsKeyboardOpen:Z

    if-nez v0, :cond_0

    .line 7684
    return-void

    .line 7690
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7691
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 7690
    if-eqz v0, :cond_1

    .line 7692
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->requestFocus()Z

    .line 7693
    return-void

    .line 7697
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 7698
    return-void
.end method

.method private initMessageList()V
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v2, 0x0

    .line 7076
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v0, :cond_0

    .line 7077
    const-string/jumbo v0, "setOnDataSetChangedListener"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 7078
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setOnDataSetChangedListener(Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;)V

    .line 7079
    return-void

    .line 7082
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string/jumbo v1, "highlight"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7083
    if-nez v0, :cond_2

    move-object v5, v2

    .line 7088
    :goto_0
    new-instance v0, Lcom/android/mms/ui/MessageListAdapter;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    const/4 v4, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/MessageListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Landroid/widget/ListView;ZLjava/util/regex/Pattern;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    .line 7089
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setIsMsimIccCardActived(Z)V

    .line 7090
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDataSetChangedListener:Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setOnDataSetChangedListener(Lcom/android/mms/ui/MessageListAdapter$OnDataSetChangedListener;)V

    .line 7091
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageListItemHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setMsgListItemHandler(Landroid/os/Handler;)V

    .line 7092
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setMMSAudioPlayer(Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;)V

    .line 7093
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 7095
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MessageListView;->setItemsCanFocus(Z)V

    .line 7096
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7097
    :cond_1
    const/4 v0, 0x4

    .line 7096
    :goto_1
    invoke-virtual {v1, v0}, Lcom/android/mms/ui/MessageListView;->setVisibility(I)V

    .line 7098
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$89;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$89;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 7118
    return-void

    .line 7085
    :cond_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "\\b"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Ljava/util/regex/Pattern;->quote(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v5

    goto :goto_0

    :cond_3
    move v0, v6

    .line 7097
    goto :goto_1
.end method

.method private initRecipientsEditor()V
    .locals 6

    .prologue
    const v5, 0x7f0f0138

    const v4, 0x7f0f0137

    const/4 v3, 0x0

    .line 2572
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2573
    return-void

    .line 2577
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v1

    .line 2579
    const v0, 0x7f0f002d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewStub;

    .line 2580
    if-eqz v0, :cond_2

    .line 2581
    invoke-virtual {v0}, Landroid/view/ViewStub;->inflate()Landroid/view/View;

    move-result-object v2

    .line 2582
    invoke-virtual {v2, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/RecipientsEditor;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    .line 2585
    invoke-virtual {v2, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    .line 2594
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2595
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2597
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/RecipientsEditor;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2598
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    new-instance v2, Lcom/android/mms/ui/ChipsRecipientAdapter;

    invoke-direct {v2, p0}, Lcom/android/mms/ui/ChipsRecipientAdapter;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/RecipientsEditor;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 2599
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, p0}, Lcom/android/mms/ui/RecipientsEditor;->setRecipientChipInvalidDialogListener(Lcom/android/ex/chips/RecipientEditTextView$RecipientChipInvalidDialogListener;)V

    .line 2600
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const v2, 0x7f0a0260

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/RecipientsEditor;->setHint(I)V

    .line 2604
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$35;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$35;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/ContactList;)V

    .line 2619
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2629
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$36;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$36;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOnSelectChipRunnable(Ljava/lang/Runnable;)V

    .line 2648
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$37;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$37;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 2663
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-static {p0, v0}, Lcom/android/mms/util/PhoneNumberFormatter;->setPhoneNumberFormattingTextWatcher(Landroid/content/Context;Landroid/widget/TextView;)V

    .line 2665
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_1

    .line 2666
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    .line 2667
    const/4 v1, 0x1

    .line 2666
    if-ne v0, v1, :cond_3

    .line 2668
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    sget-object v1, Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;->PORTRAIT:Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOrientation(Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;)V

    .line 2673
    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTopPanel:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 2675
    return-void

    .line 2587
    :cond_2
    invoke-virtual {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/RecipientsEditor;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    .line 2588
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/RecipientsEditor;->setVisibility(I)V

    .line 2589
    sput-boolean v3, Lcom/android/mms/ui/ComposeMessageActivity;->mHaveRecipients:Z

    .line 2592
    invoke-virtual {p0, v5}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    goto/16 :goto_0

    .line 2670
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    sget-object v1, Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;->LANDSCAPE:Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOrientation(Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;)V

    goto :goto_1
.end method

.method private initResourceRefs()V
    .locals 8

    .prologue
    const/4 v2, 0x0

    const v7, 0x7f090001

    const v6, 0x7f090002

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 6504
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f04000d

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 6505
    new-instance v1, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    .line 6506
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {v1, p0}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;->addZoomListener(Lcom/android/mms/ui/zoom/ZoomGestureOverlayView$IZoomListener;)V

    .line 6507
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;->addView(Landroid/view/View;)V

    .line 6508
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {v0, v5}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;->setEventsInterceptionEnabled(Z)V

    .line 6509
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;->setGestureVisible(Z)V

    .line 6510
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setContentView(Landroid/view/View;)V

    .line 6512
    const v0, 0x7f0f005c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    .line 6513
    const v0, 0x7f0f005d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MoretAtachmentView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    .line 6514
    const v0, 0x7f0f000e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSize:Landroid/widget/TextView;

    .line 6520
    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    if-nez v0, :cond_0

    .line 6521
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f070024

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    sput v0, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    .line 6523
    :cond_0
    const v0, 0x7f0f002a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTitleText:Landroid/widget/TextView;

    .line 6525
    const v0, 0x7f0f0038

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDeviderView:Landroid/view/View;

    .line 6526
    const v0, 0x7f0f002e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageListView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    .line 6531
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/MessageListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 6532
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v5}, Lcom/android/mms/ui/MessageListView;->setItemsCanFocus(Z)V

    .line 6537
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/MessageListView;->setClipToPadding(Z)V

    .line 6538
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$81;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$81;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->setOnSizeChangedListener(Lcom/android/mms/ui/MessageListView$OnSizeChangedListener;)V

    .line 6560
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$82;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$82;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 6582
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$83;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$83;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 6597
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_3

    .line 6598
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initTwoSendButton()V

    .line 6615
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$84;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$84;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 6623
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 6624
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 6626
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$85;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$85;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 6694
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 6695
    const-string/jumbo v1, "pref_key_enable_selectable_copy"

    invoke-interface {v0, v1, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsEnableSelectCopy:Z

    .line 6697
    const-string/jumbo v1, "pref_key_zoom_message"

    .line 6698
    const/high16 v2, 0x41600000    # 14.0f

    .line 6697
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    .line 6699
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    float-to-int v0, v0

    add-int/lit8 v0, v0, 0x2

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextSize(F)V

    .line 6700
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-nez v0, :cond_4

    .line 6701
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    .line 6702
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxTextLimit()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    .line 6701
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 6707
    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v7}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-nez v0, :cond_5

    .line 6708
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    .line 6709
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxTextLimit()I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    .line 6708
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 6714
    :cond_2
    :goto_2
    const v0, 0x7f0f0061

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageText:Landroid/widget/LinearLayout;

    .line 6715
    const v0, 0x7f0f0062

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextLable:Landroid/widget/TextView;

    .line 6716
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$86;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$86;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 6744
    const v0, 0x7f0f002c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTopPanel:Landroid/view/View;

    .line 6745
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTopPanel:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setFocusable(Z)V

    .line 6746
    const v0, 0x7f0f0030

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/AttachmentEditor;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    .line 6747
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorHandler:Landroid/os/Handler;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/AttachmentEditor;->setHandler(Landroid/os/Handler;)V

    .line 6748
    const v0, 0x7f0f002f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorScrollView:Landroid/view/View;

    .line 6749
    const v0, 0x7f0f0056

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    .line 6753
    const-string/jumbo v0, "audio"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAudioManager:Landroid/media/AudioManager;

    .line 6754
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 6755
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p0}, Landroid/widget/MenuBar;->setMenuBarListener(Landroid/widget/MenuBar$MenuBarListener;)V

    .line 6757
    return-void

    .line 6600
    :cond_3
    const v0, 0x7f0f0036

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBottomPanel:Landroid/view/View;

    .line 6601
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBottomPanel:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 6602
    const v0, 0x7f0f003b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    .line 6603
    const v0, 0x7f0f0063

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    .line 6604
    const v0, 0x7f0f0039

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    .line 6605
    const v0, 0x7f0f003e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    .line 6606
    const v0, 0x7f0f003f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsText:Landroid/widget/TextView;

    .line 6607
    const v0, 0x7f0f0040

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    .line 6608
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 6609
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6610
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6611
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto/16 :goto_0

    .line 6703
    :cond_4
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eqz v0, :cond_1

    .line 6704
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    .line 6705
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    .line 6704
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    goto/16 :goto_1

    .line 6710
    :cond_5
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v0

    if-eqz v0, :cond_2

    .line 6711
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    new-array v1, v5, [Landroid/text/InputFilter;

    .line 6712
    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v2, v1, v4

    .line 6711
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    goto/16 :goto_2
.end method

.method private initTwoSendButton()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 6771
    const v0, 0x7f0f0041

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBottomPanel:Landroid/view/View;

    .line 6772
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBottomPanel:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 6773
    const v0, 0x7f0f0042

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    .line 6774
    const v0, 0x7f0f0047

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    .line 6776
    const v0, 0x7f0f0049

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    .line 6777
    const v0, 0x7f0f004c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    .line 6778
    const v0, 0x7f0f0048

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsFir:Landroid/view/View;

    .line 6779
    const v0, 0x7f0f004b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsFir:Landroid/view/View;

    .line 6780
    const v0, 0x7f0f004a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimMmsFir:Landroid/widget/ImageView;

    .line 6781
    const v0, 0x7f0f004d

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimSmsFir:Landroid/widget/ImageView;

    .line 6782
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimMmsFir:Landroid/widget/ImageView;

    invoke-static {p0, v2}, Lcom/android/mms/ui/MessageUtils;->getMultiSimIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6784
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimSmsFir:Landroid/widget/ImageView;

    invoke-static {p0, v2}, Lcom/android/mms/ui/MessageUtils;->getMultiSimIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6786
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6787
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6788
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6790
    const v0, 0x7f0f004f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    .line 6791
    const v0, 0x7f0f0051

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsViewSec:Landroid/widget/TextView;

    .line 6792
    const v0, 0x7f0f0054

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSmsViewSec:Landroid/widget/ImageButton;

    .line 6793
    const v0, 0x7f0f0050

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsSec:Landroid/view/View;

    .line 6794
    const v0, 0x7f0f0053

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsSec:Landroid/view/View;

    .line 6795
    const v0, 0x7f0f0052

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimMmsSec:Landroid/widget/ImageView;

    .line 6796
    const v0, 0x7f0f0055

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimSmsSec:Landroid/widget/ImageView;

    .line 6797
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimMmsSec:Landroid/widget/ImageView;

    invoke-static {p0, v3}, Lcom/android/mms/ui/MessageUtils;->getMultiSimIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6799
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIndicatorForSimSmsSec:Landroid/widget/ImageView;

    invoke-static {p0, v3}, Lcom/android/mms/ui/MessageUtils;->getMultiSimIcon(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 6801
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsViewSec:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6802
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSmsViewSec:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 6803
    return-void
.end method

.method private isAllowForwardMessage(Lcom/android/mms/ui/MessageItem;)Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 2096
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-nez v0, :cond_0

    .line 2097
    return v1

    .line 2099
    :cond_0
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->getTotalMessageSize()I

    move-result v2

    .line 2100
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->getSMILSize()I

    move-result v3

    .line 2101
    const v0, 0x7f0a006a

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v4, v0

    .line 2102
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    if-nez v0, :cond_2

    move v0, v1

    .line 2103
    :goto_0
    add-int/2addr v2, v4

    add-int/2addr v0, v2

    add-int/2addr v0, v3

    .line 2109
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxMessageSize()I

    move-result v2

    add-int/lit16 v2, v2, -0x400

    if-gt v0, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1

    .line 2102
    :cond_2
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    goto :goto_0
.end method

.method private isAppendRequest(I)Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 4568
    const/high16 v1, 0x10000

    and-int/2addr v1, p1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private isAudioFile(Landroid/net/Uri;)Z
    .locals 1

    .prologue
    .line 5852
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 5853
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getMimeTypeForFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5854
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getFileTypeForMimeType(Ljava/lang/String;)I

    move-result v0

    .line 5855
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->isAudioFileType(I)Z

    move-result v0

    return v0
.end method

.method private isCdmaNVMode()Z
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v5, 0x1

    .line 7277
    const-string/jumbo v0, "phone"

    .line 7276
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 7278
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->isMultiSimEnabled(Landroid/telephony/TelephonyManager;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 7279
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "isCdmaNVMode: CDMA NV mode just for single SIM"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7280
    return v6

    .line 7282
    :cond_0
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->getCurrentPhoneType(Landroid/telephony/TelephonyManager;)I

    move-result v0

    .line 7283
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 7284
    const-string/jumbo v2, "subscription_mode"

    .line 7283
    invoke-static {v1, v2, v5}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 7285
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "isCdmaNVMode: activePhoneType="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, " cdmaSubscriptionMode="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7287
    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 7288
    if-ne v1, v5, :cond_1

    .line 7289
    return v5

    .line 7291
    :cond_1
    return v6
.end method

.method private isHasSomeTosend()Z
    .locals 1

    .prologue
    .line 10178
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasText()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private isImageFile(Landroid/net/Uri;)Z
    .locals 1

    .prologue
    .line 5859
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 5860
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getMimeTypeForFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5861
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getFileTypeForMimeType(Ljava/lang/String;)I

    move-result v0

    .line 5862
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->isImageFileType(I)Z

    move-result v0

    return v0
.end method

.method private isLTEOnlyMode()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 1410
    :try_start_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "network_band"

    invoke-static {v1, v2}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result v1

    .line 1411
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1412
    const-string/jumbo v3, "preferred_network_mode"

    .line 1411
    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 1413
    const/16 v3, 0xb

    if-ne v2, v3, :cond_0

    .line 1414
    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    .line 1413
    :cond_0
    return v0

    .line 1415
    :catch_0
    move-exception v1

    .line 1416
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "isLTEOnlyMode: Could not find PREFERRED_NETWORK_MODE!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1418
    return v0
.end method

.method private isLTEOnlyMode(I)Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 1423
    :try_start_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 1424
    const-string/jumbo v2, "network_band"

    .line 1423
    invoke-static {v1, v2, p1}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    .line 1425
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    .line 1426
    const-string/jumbo v3, "preferred_network_mode"

    .line 1425
    invoke-static {v2, v3, p1}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->getIntAtIndex(Landroid/content/ContentResolver;Ljava/lang/String;I)I
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 1427
    const/16 v3, 0xb

    if-ne v2, v3, :cond_0

    .line 1428
    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    const/4 v0, 0x1

    .line 1427
    :cond_0
    return v0

    .line 1429
    :catch_0
    move-exception v1

    .line 1430
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "isLTEOnlyMode: Could not find PREFERRED_NETWORK_MODE!"

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1432
    return v0
.end method

.method private isMmsWithMobileDataOff(ZI)Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 1590
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "isMmsWithMobileDataOff subscription: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v2, v0, [Ljava/lang/Object;

    invoke-static {v1, v2}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1591
    if-eqz p1, :cond_0

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendMmsSupportViaWiFi:Z

    xor-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    invoke-direct {p0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->canSendMmsMobileDataOff(I)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1592
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p2}, Lcom/android/mms/ui/MessageUtils;->isMobileDataEnabled(Landroid/content/Context;I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 1591
    :cond_0
    return v0
.end method

.method private isPreparedForSending()Z
    .locals 5

    .prologue
    const/4 v1, 0x0

    .line 7239
    const-string/jumbo v0, "phone"

    .line 7238
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 7240
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->isImsRegistered(Landroid/telephony/TelephonyManager;)Z

    move-result v0

    .line 7241
    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAirplaneModeOn:Z

    if-eqz v2, :cond_0

    xor-int/lit8 v2, v0, 0x1

    if-eqz v2, :cond_0

    .line 7242
    const-string/jumbo v0, "airplane mode on and ims not registered"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 7243
    return v1

    .line 7246
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v2

    .line 7248
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f08002b

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 7249
    const-string/jumbo v0, "Mms"

    const-string/jumbo v3, "Blank SMS"

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7250
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getActivatedIccCardCount()I

    move-result v0

    if-gtz v0, :cond_1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isCdmaNVMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7251
    :cond_1
    if-lez v2, :cond_2

    invoke-static {}, Lcom/android/mms/MmsConfig;->getRecipientLimit()I

    move-result v0

    if-gt v2, v0, :cond_2

    .line 7252
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    .line 7250
    :goto_0
    return v0

    :cond_2
    move v0, v1

    goto :goto_0

    .line 7254
    :cond_3
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getActivatedIccCardCount()I

    move-result v3

    if-gtz v3, :cond_4

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isCdmaNVMode()Z

    move-result v3

    if-nez v3, :cond_4

    if-eqz v0, :cond_5

    .line 7256
    :cond_4
    if-lez v2, :cond_5

    invoke-static {}, Lcom/android/mms/MmsConfig;->getRecipientLimit()I

    move-result v0

    if-gt v2, v0, :cond_5

    .line 7257
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    .line 7254
    if-eqz v0, :cond_5

    .line 7258
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasText()Z

    move-result v0

    if-nez v0, :cond_6

    .line 7259
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v1

    .line 7254
    :cond_5
    :goto_1
    return v1

    .line 7258
    :cond_6
    const/4 v1, 0x1

    goto :goto_1
.end method

.method private isRecipientCallable()Z
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 4223
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v1

    .line 4224
    invoke-virtual {v1}, Lcom/android/mms/data/ContactList;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/android/mms/data/ContactList;->containsEmail()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_0

    .line 4225
    invoke-virtual {v1, v0}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isWapPushNumber(Ljava/lang/String;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 4224
    :cond_0
    return v0
.end method

.method private isRecipientEmpty()Z
    .locals 4

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 4015
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 4016
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v3

    invoke-virtual {v2, v3}, Lcom/android/mms/ui/RecipientsEditor;->getValidRecipientsCount(Z)I

    move-result v2

    if-nez v2, :cond_0

    .line 4018
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v2}, Lcom/android/mms/ui/RecipientsEditor;->getRecipientCount()I

    move-result v2

    if-nez v2, :cond_1

    .line 4015
    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    .line 4018
    goto :goto_0

    :cond_2
    move v0, v1

    .line 4015
    goto :goto_0
.end method

.method private isRecipientsEditorVisible()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 4052
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v1, :cond_0

    .line 4053
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1}, Lcom/android/mms/ui/RecipientsEditor;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    .line 4052
    :cond_0
    return v0
.end method

.method private isSpecialChar(C)Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 1908
    const/16 v1, 0x2a

    if-eq p1, v1, :cond_0

    const/16 v1, 0x25

    if-ne p1, v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/16 v1, 0x24

    if-eq p1, v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isSubjectEditorVisible()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 4058
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    .line 4059
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x1

    .line 4058
    :cond_0
    return v0
.end method

.method private isVcardFile(Landroid/net/Uri;)Z
    .locals 2

    .prologue
    .line 8445
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 8446
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, ".vcf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private isVideoFile(Landroid/net/Uri;)Z
    .locals 1

    .prologue
    .line 5866
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 5867
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getMimeTypeForFile(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 5868
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->getFileTypeForMimeType(Ljava/lang/String;)I

    move-result v0

    .line 5869
    invoke-static {v0}, Lcom/android/mmswrapper/MediaFileWrapper;->isVideoFileType(I)Z

    move-result v0

    return v0
.end method

.method private launchMsimDialog(ZZ)V
    .locals 11

    .prologue
    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 1321
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1322
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 1324
    :cond_0
    const-string/jumbo v0, "LaunchMsimDialog"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 1325
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1326
    const-string/jumbo v0, "layout_inflater"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    .line 1328
    const v1, 0x7f0f0113

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    .line 1327
    const v5, 0x7f040040

    invoke-virtual {v0, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v5

    .line 1329
    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 1330
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$29;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$29;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 1346
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$30;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$30;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    const v1, 0x7f0a009a

    invoke-virtual {v4, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1352
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1353
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/RecipientsEditor;->constructContactsFromInput(Z)Lcom/android/mms/data/ContactList;

    move-result-object v0

    .line 1354
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v7, 0x7f0a00ec

    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1355
    const-string/jumbo v6, ","

    invoke-virtual {v0, v6}, Lcom/android/mms/data/ContactList;->formatNamesAndNumbers(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1354
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1357
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    .line 1358
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setCanceledOnTouchOutside(Z)V

    .line 1360
    const v0, 0x7f0f0114

    const v1, 0x7f0f0115

    const v4, 0x7f0f0116

    filled-new-array {v0, v1, v4}, [I

    move-result-object v4

    .line 1361
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getPhoneCount()I

    move-result v6

    .line 1362
    new-array v7, v6, [Landroid/widget/Button;

    .line 1364
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 1363
    invoke-static {v0}, Landroid/telephony/SubscriptionManager;->from(Landroid/content/Context;)Landroid/telephony/SubscriptionManager;

    move-result-object v0

    invoke-virtual {v0}, Landroid/telephony/SubscriptionManager;->getActiveSubscriptionInfoList()Ljava/util/List;

    move-result-object v8

    move-object v1, v2

    move v2, v3

    .line 1366
    :goto_1
    if-ge v2, v6, :cond_3

    .line 1368
    aget v0, v4, v2

    invoke-virtual {v5, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    aput-object v0, v7, v2

    .line 1369
    aget-object v0, v7, v2

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setVisibility(I)V

    .line 1370
    if-eqz v8, :cond_4

    .line 1371
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "SIM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    add-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1372
    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/SubscriptionInfo;

    .line 1373
    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getSimSlotIndex()I

    move-result v10

    if-ne v10, v2, :cond_1

    .line 1374
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v9, v2, 0x1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v9, ": "

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/SubscriptionInfo;->getDisplayName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1379
    :goto_2
    aget-object v1, v7, v2

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 1380
    aget-object v1, v7, v2

    .line 1381
    new-instance v9, Lcom/android/mms/ui/ComposeMessageActivity$31;

    invoke-direct {v9, p0, v2, p2, p1}, Lcom/android/mms/ui/ComposeMessageActivity$31;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;IZZ)V

    .line 1380
    invoke-virtual {v1, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1366
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_1

    .line 1353
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    goto/16 :goto_0

    .line 1399
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsimDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 1400
    return-void

    :cond_4
    move-object v0, v1

    goto :goto_2
.end method

.method private launchMultipleGroupPicker()V
    .locals 3

    .prologue
    .line 6279
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->getExsitNumbers()Ljava/lang/String;

    move-result-object v0

    .line 6280
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.PICK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6281
    const-string/jumbo v2, "com.android.cursor.dir/vzwgroup"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 6282
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 6283
    const-string/jumbo v2, "com.android.contacts.extra.PHONE_URIS"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6286
    :cond_0
    const/16 v0, 0x78

    :try_start_0
    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6290
    :goto_0
    return-void

    .line 6287
    :catch_0
    move-exception v0

    .line 6288
    const v0, 0x7f0a01a2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private launchMultiplePhonePicker()V
    .locals 3

    .prologue
    .line 6296
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->getExsitNumbers()Ljava/lang/String;

    move-result-object v0

    .line 6297
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.PICK"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 6300
    const-string/jumbo v2, "com.android.cursor.dir/phone_email"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 6303
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 6304
    const-string/jumbo v2, "com.android.contacts.extra.PHONE_URIS"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 6307
    :cond_0
    const/16 v0, 0x6d

    :try_start_0
    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6311
    :goto_0
    return-void

    .line 6308
    :catch_0
    move-exception v0

    .line 6309
    const v0, 0x7f0a01a2

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method private loadDraft()Z
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 7127
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->isWorthSaving()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7128
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "CMA.loadDraft: called with non-empty working message, bail"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 7129
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->hasDraft()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7130
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getMessageCount()I

    move-result v0

    if-nez v0, :cond_0

    .line 7131
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->asyncDeleteDraftSmsMessage(Lcom/android/mms/data/Conversation;)V

    .line 7132
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->clearThreadId()V

    .line 7133
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 7135
    :cond_0
    return v2

    .line 7138
    :cond_1
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7139
    const-string/jumbo v0, "CMA.loadDraft"

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 7141
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 7142
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$90;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$90;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 7141
    invoke-static {p0, v0, v1}, Lcom/android/mms/data/WorkingMessage;->loadDraft(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/Conversation;Ljava/lang/Runnable;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 7166
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 7168
    const/4 v0, 0x1

    return v0
.end method

.method private loadMessagesAndDraft(I)V
    .locals 4

    .prologue
    const/4 v1, 0x1

    .line 3185
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessagesAndDraftLoaded:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_2

    .line 3186
    const-string/jumbo v0, "Mms"

    const/4 v2, 0x2

    invoke-static {v0, v2}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3187
    const-string/jumbo v0, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "### CMA.loadMessagesAndDraft: flag="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3189
    :cond_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->loadMessageContent()V

    .line 3191
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    .line 3193
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShouldLoadDraft:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/android/mms/ui/MessageUtils;->sSameRecipientList:Ljava/util/ArrayList;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    .line 3194
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->loadDraft()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3195
    const/4 v0, 0x0

    .line 3198
    :goto_0
    if-eqz v0, :cond_1

    .line 3199
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 3201
    :cond_1
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessagesAndDraftLoaded:Z

    .line 3203
    :cond_2
    return-void

    :cond_3
    move v0, v1

    .line 3193
    goto :goto_0

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method public static log(Ljava/lang/String;)V
    .locals 5

    .prologue
    .line 718
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    .line 719
    invoke-virtual {v0}, Ljava/lang/Thread;->getId()J

    move-result-wide v2

    .line 720
    invoke-virtual {v0}, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v0

    .line 721
    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {v0}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v0

    .line 723
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v2, "] ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "] "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 724
    const-string/jumbo v1, "Mms"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 725
    return-void
.end method

.method private onKeyboardStateChanged()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 3847
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 3848
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-nez v0, :cond_2

    .line 3849
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_0

    .line 3850
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/RecipientsEditor;->setFocusableInTouchMode(Z)V

    .line 3852
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 3853
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3855
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3856
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const v1, 0x7f0a005d

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(I)V

    .line 3876
    :goto_0
    return-void

    .line 3857
    :cond_2
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsKeyboardOpen:Z

    if-eqz v0, :cond_5

    .line 3858
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_3

    .line 3859
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/RecipientsEditor;->setFocusableInTouchMode(Z)V

    .line 3861
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_4

    .line 3862
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3864
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v3}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    .line 3865
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const v1, 0x7f0a025f

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(I)V

    goto :goto_0

    .line 3867
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_6

    .line 3868
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/RecipientsEditor;->setFocusable(Z)V

    .line 3870
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_7

    .line 3871
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 3873
    :cond_7
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 3874
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const v1, 0x7f0a005c

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(I)V

    goto :goto_0
.end method

.method private pickContacts(I)V
    .locals 2

    .prologue
    .line 770
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.PICK"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 771
    const-string/jumbo v1, "vnd.android.cursor.dir/contact"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 772
    invoke-virtual {p0, v0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 773
    return-void
.end method

.method private pickContacts(II)V
    .locals 3

    .prologue
    .line 763
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "com.android.contacts.action.MULTI_PICK"

    sget-object v2, Landroid/provider/ContactsContract$Contacts;->CONTENT_URI:Landroid/net/Uri;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 764
    const-string/jumbo v1, "mode"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 765
    invoke-virtual {p0, v0, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 766
    return-void
.end method

.method private previewAttach(Landroid/net/Uri;Ljava/lang/String;)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 9633
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 9634
    invoke-virtual {v0, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 9635
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 9637
    const-string/jumbo v1, "image/*"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 9638
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.gallery3d"

    const-string/jumbo v3, "com.android.gallery3d.app.GalleryActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 9640
    const-string/jumbo v2, "SingleItemOnly"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9641
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    .line 9652
    :cond_0
    :goto_0
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 9653
    return-void

    .line 9642
    :cond_1
    const-string/jumbo v1, "audio/*"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 9643
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.music"

    const-string/jumbo v3, "com.android.music.AudioPreview"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 9644
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    goto :goto_0

    .line 9645
    :cond_2
    const-string/jumbo v1, "video/*"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 9646
    new-instance v1, Landroid/content/ComponentName;

    const-string/jumbo v2, "com.android.gallery3d"

    const-string/jumbo v3, "com.android.gallery3d.app.MovieActivity"

    invoke-direct {v1, v2, v3}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 9647
    const-string/jumbo v2, "SingleItemOnly"

    invoke-virtual {v0, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9649
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    goto :goto_0
.end method

.method private previewVcard(Landroid/net/Uri;)V
    .locals 6

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x1

    .line 9600
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    iget-object v0, v0, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    iget-object v0, v0, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v2}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9601
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    iget-object v0, v0, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v2}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getLookupUri()Ljava/lang/String;

    move-result-object v0

    .line 9614
    :goto_0
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "previewVcard lookupUri : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9616
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 9617
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string/jumbo v2, "contacts"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 9619
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 9620
    const-string/jumbo v0, "SingleItemOnly"

    invoke-virtual {v1, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9628
    :goto_1
    const-string/jumbo v0, "VIEW_VCARD_FROM_MMS"

    invoke-virtual {v1, v0, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9629
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 9630
    return-void

    .line 9603
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v2, "contacts"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9604
    invoke-virtual {p1}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    .line 9605
    sget-object v1, Landroid/provider/ContactsContract$Contacts;->CONTENT_LOOKUP_URI:Landroid/net/Uri;

    invoke-static {v1, v0}, Landroid/net/Uri;->withAppendedPath(Landroid/net/Uri;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 9608
    :cond_1
    :try_start_0
    new-instance v0, Lcom/android/mms/model/VcardModel;

    invoke-direct {v0, p0, p1}, Lcom/android/mms/model/VcardModel;-><init>(Landroid/content/Context;Landroid/net/Uri;)V

    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getLookupUri()Ljava/lang/String;
    :try_end_0
    .catch Lcom/google/android/mms/MmsException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    .line 9609
    :catch_0
    move-exception v0

    .line 9610
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "previewVcard failed>>>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Lcom/google/android/mms/MmsException;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    goto/16 :goto_0

    .line 9623
    :cond_2
    const-string/jumbo v0, "text/x-vCard"

    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Landroid/content/Intent;->setDataAndType(Landroid/net/Uri;Ljava/lang/String;)Landroid/content/Intent;

    .line 9624
    invoke-virtual {v1, v5}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_1
.end method

.method private processPickGroupResult(Landroid/content/Intent;)V
    .locals 1

    .prologue
    .line 5008
    const-string/jumbo v0, "PHONE_IDS"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getLongArrayExtra(Ljava/lang/String;)[J

    move-result-object v0

    .line 5009
    if-nez v0, :cond_0

    .line 5010
    return-void

    .line 5012
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->processPickResult(Landroid/content/Intent;)V

    .line 5013
    return-void
.end method

.method private processPickResult(Landroid/content/Intent;)V
    .locals 6

    .prologue
    const/4 v5, 0x1

    .line 5033
    invoke-static {}, Lcom/android/mms/MmsConfig;->getRecipientLimit()I

    move-result v0

    .line 5034
    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mExistsRecipientsCount:I

    add-int/lit8 v1, v1, 0x1

    .line 5036
    const v2, 0x7fffffff

    if-eq v0, v2, :cond_0

    if-le v1, v0, :cond_0

    .line 5037
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 5038
    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v4, 0x0

    aput-object v1, v3, v4

    .line 5039
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v3, v5

    .line 5038
    const v1, 0x7f0a0082

    invoke-virtual {p0, v1, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 5037
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 5040
    new-instance v2, Lcom/android/mms/ui/ComposeMessageActivity$58;

    invoke-direct {v2, p0, v0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$58;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;ILandroid/content/Intent;)V

    const v0, 0x104000a

    .line 5037
    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 5062
    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 5037
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    .line 5064
    return-void

    .line 5067
    :cond_0
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->gfProcessAddRecipients(Landroid/content/Intent;)V

    .line 5070
    return-void
.end method

.method private reUpdateAttachmentView(Lcom/android/mms/data/WorkingMessage;)V
    .locals 8

    .prologue
    const/4 v7, 0x0

    const/4 v6, 0x0

    .line 9659
    invoke-virtual {p1}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

    .line 9660
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

    if-eqz v0, :cond_4

    .line 9661
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lez v0, :cond_4

    move v4, v6

    .line 9662
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-ge v4, v0, :cond_4

    .line 9663
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->DraftSlideShow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v4}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    .line 9665
    const-string/jumbo v1, ""

    .line 9668
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasAudio()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 9669
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v1

    .line 9670
    invoke-virtual {v1}, Lcom/android/mms/model/AudioModel;->getMediaSize()I

    move-result v5

    .line 9671
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/AudioModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 9672
    const-string/jumbo v1, "audio"

    .line 9689
    :goto_1
    if-eqz v2, :cond_3

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    .line 9690
    const/4 v3, 0x1

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentView(Ljava/lang/String;Landroid/net/Uri;ZII)V

    .line 9662
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 9673
    :cond_0
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasImage()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 9674
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v1

    .line 9675
    invoke-virtual {v1}, Lcom/android/mms/model/ImageModel;->getMediaSize()I

    move-result v5

    .line 9676
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 9677
    const-string/jumbo v1, "image"

    goto :goto_1

    .line 9678
    :cond_1
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasVideo()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 9679
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v1

    .line 9680
    invoke-virtual {v1}, Lcom/android/mms/model/VideoModel;->getMediaSize()I

    move-result v5

    .line 9681
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VideoModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 9682
    const-string/jumbo v1, "video"

    goto :goto_1

    .line 9683
    :cond_2
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->hasVcard()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 9684
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v1

    .line 9685
    invoke-virtual {v1}, Lcom/android/mms/model/VcardModel;->getMediaSize()I

    move-result v5

    .line 9686
    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getUri()Landroid/net/Uri;

    move-result-object v2

    .line 9687
    const-string/jumbo v1, "vcard"

    goto :goto_1

    .line 9693
    :cond_3
    const-string/jumbo v0, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v5, "Do not reUpdateAttachmentView type = "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, " tempuri = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 9698
    :cond_4
    return-void

    :cond_5
    move v5, v6

    move-object v2, v7

    goto/16 :goto_1
.end method

.method private recipientCount()I
    .locals 1

    .prologue
    .line 7301
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7302
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->getRecipientCount()I

    move-result v0

    .line 7306
    :goto_0
    return v0

    .line 7304
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->size()I

    move-result v0

    goto :goto_0
.end method

.method private registerReceiver()V
    .locals 2

    .prologue
    .line 3339
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    .line 3340
    new-instance v0, Landroid/content/IntentFilter;

    const-string/jumbo v1, "android.intent.action.CLOSE_SYSTEM_DIALOGS"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 3341
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3342
    return-void
.end method

.method private removeMessageItem(Lcom/android/mms/ui/MessageItem;)V
    .locals 2

    .prologue
    .line 6948
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$88;

    invoke-direct {v0, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$88;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Void;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$88;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 6977
    return-void
.end method

.method private removeRecipientsListeners()V
    .locals 0

    .prologue
    .line 8199
    invoke-static {p0}, Lcom/android/mms/data/Contact;->removeListener(Lcom/android/mms/data/Contact$UpdateListener;)V

    .line 8200
    return-void
.end method

.method private resendMessage(Lcom/android/mms/ui/MessageItem;)V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 2064
    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mmswrapper/SmsManagerWrapper;->isSMSPromptEnabled(Landroid/telephony/SmsManager;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2065
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget v1, p1, Lcom/android/mms/ui/MessageItem;->mSubId:I

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setWorkingMessageSub(I)V

    .line 2067
    :cond_0
    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 2070
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mMessageUri:Landroid/net/Uri;

    invoke-static {p0, v0}, Lcom/android/mms/data/WorkingMessage;->load(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    .line 2071
    if-nez v0, :cond_1

    .line 2072
    return-void

    .line 2075
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 2077
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 2078
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 2079
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 2092
    :goto_0
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    .line 2093
    return-void

    .line 2081
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->size()I

    move-result v0

    if-le v0, v3, :cond_3

    .line 2085
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, v3}, Lcom/android/mms/data/WorkingMessage;->setResendMultiRecipients(Z)V

    .line 2086
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mAddress:Ljava/lang/String;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResendSmsRecipient:Ljava/lang/String;

    .line 2089
    :cond_3
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->editSmsMessageItem(Lcom/android/mms/ui/MessageItem;)V

    goto :goto_0
.end method

.method private resetConfiguration(Landroid/content/res/Configuration;)Z
    .locals 4

    .prologue
    const/4 v2, 0x0

    const/4 v1, 0x1

    .line 3835
    iget v0, p1, Landroid/content/res/Configuration;->keyboardHidden:I

    if-ne v0, v1, :cond_0

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsKeyboardOpen:Z

    .line 3836
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    move v0, v1

    .line 3837
    :goto_1
    iget-boolean v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsLandscape:Z

    if-eq v3, v0, :cond_2

    .line 3838
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsLandscape:Z

    .line 3839
    return v1

    :cond_0
    move v0, v2

    .line 3835
    goto :goto_0

    :cond_1
    move v0, v2

    .line 3836
    goto :goto_1

    .line 3841
    :cond_2
    return v2
.end method

.method private resetCounter()V
    .locals 3

    .prologue
    const/16 v2, 0x8

    .line 1033
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1034
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    .line 1035
    if-eqz v0, :cond_1

    .line 1036
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    const v1, 0x7f0a0058

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1042
    :goto_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_0

    .line 1043
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1044
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1046
    :cond_0
    return-void

    .line 1038
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1039
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method private resetEditorText()V
    .locals 2

    .prologue
    .line 2956
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2958
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/method/TextKeyListener;->clear(Landroid/text/Editable;)V

    .line 2959
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2960
    return-void
.end method

.method private resetGridColumnsCount()V
    .locals 5

    .prologue
    .line 4771
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 4772
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentPagerAdapter;->getPagerGridViews()Ljava/util/ArrayList;

    move-result-object v0

    .line 4773
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 4774
    iget v1, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_0

    .line 4775
    const/4 v1, 0x3

    .line 4774
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setNumColumns(I)V

    goto :goto_0

    .line 4776
    :cond_0
    const/4 v1, 0x6

    goto :goto_1

    .line 4778
    :cond_1
    return-void
.end method

.method private resetMessage()V
    .locals 4

    .prologue
    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 7425
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7426
    const-string/jumbo v0, "resetMessage"

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 7430
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditor:Lcom/android/mms/ui/AttachmentEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/AttachmentEditor;->hideView()V

    .line 7431
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorScrollView:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 7434
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->removeAllViews()V

    .line 7435
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0, v3}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 7436
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v3}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 7440
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 7443
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 7449
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 7452
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/method/TextKeyListener;->clear(Landroid/text/Editable;)V

    .line 7454
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1, v2}, Lcom/android/mms/data/WorkingMessage;->clearConversation(Lcom/android/mms/data/Conversation;Z)V

    .line 7455
    invoke-static {p0}, Lcom/android/mms/data/WorkingMessage;->createEmpty(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 7456
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 7458
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideRecipientEditor()V

    .line 7459
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 7462
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    .line 7465
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 7466
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuOption()V

    .line 7470
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsLandscape:Z

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isInMultiWindowMode()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7471
    :cond_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideKeyboard()V

    .line 7474
    :cond_2
    iput v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastRecipientCount:I

    .line 7475
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendingMessage:Z

    .line 7476
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    .line 7477
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 7478
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 7480
    :cond_3
    return-void
.end method

.method private sanityCheckConversation()V
    .locals 2

    .prologue
    .line 3044
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    if-eq v0, v1, :cond_0

    .line 3046
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "ComposeMessageActivity: mWorkingMessage.mConversation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3047
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getConversation()Lcom/android/mms/data/Conversation;

    move-result-object v1

    .line 3046
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3047
    const-string/jumbo v1, ", mConversation="

    .line 3046
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3048
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 3046
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 3048
    const-string/jumbo v1, ", MISMATCH!"

    .line 3046
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3045
    invoke-static {v0, p0}, Lcom/android/mms/LogTag;->warnPossibleRecipientMismatch(Ljava/lang/String;Landroid/app/Activity;)V

    .line 3050
    :cond_0
    return-void
.end method

.method private saveAttachment(J)V
    .locals 3

    .prologue
    .line 8685
    invoke-direct {p0, p1, p2}, Lcom/android/mms/ui/ComposeMessageActivity;->copyMedia(J)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f0a0149

    .line 8688
    :goto_0
    const/4 v1, 0x0

    .line 8687
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 8689
    return-void

    .line 8686
    :cond_0
    const v0, 0x7f0a014a

    goto :goto_0
.end method

.method private saveDraft(Z)V
    .locals 4

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 7172
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7173
    const-string/jumbo v0, "saveDraft"

    new-array v1, v2, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 7178
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->isDiscarded()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7179
    return-void

    .line 7182
    :cond_1
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWaitingForSubActivity:Z

    if-nez v0, :cond_4

    .line 7183
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->isWorthSaving()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 7182
    if-eqz v0, :cond_4

    .line 7184
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v0

    if-nez v0, :cond_4

    .line 7186
    :cond_2
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7187
    const-string/jumbo v0, "not worth saving, discard WorkingMessage and bail"

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 7189
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 7190
    return-void

    .line 7185
    :cond_4
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkIsPhoneMemoryFull(Landroid/content/Context;)Z

    move-result v0

    .line 7182
    if-nez v0, :cond_2

    .line 7192
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, p1}, Lcom/android/mms/data/WorkingMessage;->saveDraft(Z)V

    .line 7194
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToastForDraftSave:Z

    if-eqz v0, :cond_5

    .line 7195
    const v0, 0x7f0a0081

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 7198
    :cond_5
    return-void
.end method

.method private sendMessage(Z)V
    .locals 5

    .prologue
    const/4 v4, 0x1

    .line 7350
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->checkMessageSizeExceeded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 7351
    const-string/jumbo v0, "MessageSizeExceeded"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 7352
    return-void

    .line 7355
    :cond_0
    if-eqz p1, :cond_1

    .line 7357
    const-string/jumbo v0, "ril.cdma.inecmmode"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 7358
    invoke-static {v0}, Ljava/lang/Boolean;->parseBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7361
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string/jumbo v1, "com.android.internal.intent.action.ACTION_SHOW_NOTICE_ECM_BLOCK_OTHERS"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 7362
    const-string/jumbo v1, "EXIT_ECBM"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 7365
    const/16 v1, 0x6b

    .line 7363
    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7377
    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7378
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->isFocused()Z

    move-result v0

    .line 7377
    if-eqz v0, :cond_2

    .line 7379
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    .line 7377
    if-eqz v0, :cond_2

    .line 7380
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    .line 7383
    :cond_2
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendingMessage:Z

    if-nez v0, :cond_4

    .line 7385
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v0

    .line 7386
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    .line 7387
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getWorkingRecipients()Ljava/lang/String;

    move-result-object v1

    .line 7388
    if-eqz v1, :cond_3

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    if-eqz v2, :cond_3

    .line 7389
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "ComposeMessageActivity.sendMessage recipients in window: \""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 7391
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    .line 7389
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 7391
    const-string/jumbo v3, "\" differ from recipients from conv: \""

    .line 7389
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7392
    const-string/jumbo v2, "\" and working recipients: "

    .line 7389
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p0}, Lcom/android/mms/LogTag;->warnPossibleRecipientMismatch(Ljava/lang/String;Landroid/app/Activity;)V

    .line 7396
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->sanityCheckConversation()V

    .line 7401
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->removeRecipientsListeners()V

    .line 7404
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getResendMultiRecipients()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 7406
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mWorkingMessage send mResendSmsRecipient="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResendSmsRecipient:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 7407
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResendSmsRecipient:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->send(Ljava/lang/String;)V

    .line 7412
    :goto_1
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSentMessage:Z

    .line 7413
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendingMessage:Z

    .line 7414
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->addRecipientsListeners()V

    .line 7416
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mScrollOnSend:Z

    .line 7419
    :cond_4
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-nez v0, :cond_5

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 7420
    :cond_5
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->finish()V

    .line 7422
    :cond_6
    return-void

    .line 7368
    :catch_0
    move-exception v0

    .line 7370
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "Cannot find EmergencyCallbackModeExitDialog"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto/16 :goto_0

    .line 7409
    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "mWorkingMessage send mDebugRecipients="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 7410
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->send(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public static sendMms(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 9862
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    .line 9863
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "mmsto:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 9864
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 9866
    const-string/jumbo v1, "com.android.mms.ui.ForwardMessageActivity"

    .line 9865
    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 9867
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 9868
    return-void
.end method

.method private sendMsimMessage(ZI)V
    .locals 2

    .prologue
    .line 1403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "sendMsimMessage subscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 1404
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, p2}, Lcom/android/mms/data/WorkingMessage;->setWorkingMessageSub(I)V

    .line 1405
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    .line 1406
    return-void
.end method

.method private sendMsimMessageNotPrompt(ZZI)V
    .locals 1

    .prologue
    .line 1582
    invoke-direct {p0, p2, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->isMmsWithMobileDataOff(ZI)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1583
    invoke-direct {p0, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    .line 1587
    :goto_0
    return-void

    .line 1585
    :cond_0
    invoke-direct {p0, p1, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMsimMessage(ZI)V

    goto :goto_0
.end method

.method public static sendSms(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 9853
    const-wide/16 v0, 0x0

    invoke-static {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->createIntent(Landroid/content/Context;J)Landroid/content/Intent;

    move-result-object v0

    .line 9854
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "smsto:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 9855
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 9857
    const-string/jumbo v1, "com.android.mms.ui.ForwardMessageActivity"

    .line 9856
    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    .line 9858
    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 9859
    return-void
.end method

.method private setActionBarColor(I)V
    .locals 0

    .prologue
    .line 9284
    sput p1, Lcom/android/mms/ui/ComposeMessageActivity;->mActionBarColor:I

    .line 9285
    return-void
.end method

.method private setAttachmentSelectorHeight()V
    .locals 4

    .prologue
    .line 4761
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    .line 4762
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v0}, Landroid/support/v4/view/ViewPager;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 4764
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    .line 4763
    const/high16 v3, 0x42b60000    # 91.0f

    mul-float/2addr v1, v3

    .line 4764
    const/high16 v3, 0x3f000000    # 0.5f

    .line 4763
    add-float/2addr v1, v3

    float-to-int v1, v1

    .line 4765
    iget v2, v2, Landroid/content/res/Configuration;->orientation:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    .line 4766
    mul-int/lit8 v1, v1, 0x2

    .line 4765
    :cond_0
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->height:I

    .line 4767
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 4768
    return-void
.end method

.method private setBackgroundWallpaper()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 9211
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 9214
    const-string/jumbo v1, "chat_wallpaper"

    .line 9213
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 9215
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 9218
    const-string/jumbo v1, "chat_wallpaper"

    .line 9216
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 9219
    if-eqz v0, :cond_0

    .line 9220
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v2, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/MessageListView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 9223
    :cond_0
    return-void
.end method

.method private setFocusToAttachmentView(I)V
    .locals 1

    .prologue
    .line 9777
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0, p1}, Lcom/android/mms/ui/MoretAtachmentView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 9779
    if-eqz v0, :cond_0

    .line 9780
    invoke-virtual {v0}, Landroid/view/View;->requestFocus()Z

    .line 9782
    :cond_0
    return-void
.end method

.method private setImageLoadedCallback()V
    .locals 1

    .prologue
    .line 7836
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, p0}, Lcom/android/mms/ui/MessageListAdapter;->setOnImageLoaded(Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;)V

    .line 7837
    return-void
.end method

.method private setMessageBodyLoadedCallback()V
    .locals 1

    .prologue
    .line 7842
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, p0}, Lcom/android/mms/ui/MessageListAdapter;->setOnMessageBodyLoaded(Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;)V

    .line 7843
    return-void
.end method

.method private setNewMessageSubject(Lcom/android/mms/data/WorkingMessage;)V
    .locals 2

    .prologue
    .line 4986
    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasSubject()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4987
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSubject()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 4989
    :cond_0
    return-void
.end method

.method private setSendButtonImage()V
    .locals 7

    .prologue
    const v6, 0x7f020100

    const v5, 0x7f0200a4

    const/4 v4, 0x0

    const v3, 0x7f0200ff

    .line 7556
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/mms/data/Contact;->getMe(Z)Lcom/android/mms/data/Contact;

    move-result-object v0

    .line 7557
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->sDefaultContactImage:Landroid/graphics/drawable/Drawable;

    if-nez v1, :cond_0

    .line 7558
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020020

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    sput-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->sDefaultContactImage:Landroid/graphics/drawable/Drawable;

    .line 7560
    :cond_0
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->sDefaultContactImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0, v1}, Lcom/android/mms/data/Contact;->getAvatar(Landroid/content/Context;Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvatarDrawable:Landroid/graphics/drawable/Drawable;

    .line 7561
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvatarDrawable:Landroid/graphics/drawable/Drawable;

    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->sDefaultContactImage:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 7562
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7563
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7565
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7567
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7600
    :goto_0
    return-void

    .line 7569
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7571
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 7573
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    goto :goto_0

    .line 7576
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7577
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7578
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7579
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7580
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 7583
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7584
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvatarDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7585
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 7588
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 7589
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7590
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7591
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_0

    .line 7594
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 7595
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvatarDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 7596
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto/16 :goto_0
.end method

.method private setTextFontsize()V
    .locals 5

    .prologue
    const/4 v0, 0x0

    .line 9225
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->getFontSize()I

    move-result v2

    .line 9226
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v1, :cond_0

    .line 9227
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    int-to-float v3, v2

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setTextSize(F)V

    .line 9229
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v1, :cond_1

    .line 9230
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    int-to-float v3, v2

    invoke-virtual {v1, v3}, Lcom/android/mms/ui/MessageListAdapter;->setTextSize(F)V

    .line 9233
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    if-eqz v1, :cond_3

    .line 9234
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListView;->getVisibility()I

    move-result v1

    if-nez v1, :cond_3

    .line 9235
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListView;->getChildCount()I

    move-result v3

    move v1, v0

    .line 9236
    :goto_0
    if-ge v1, v3, :cond_3

    .line 9237
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/mms/ui/MessageListItem;

    .line 9239
    if-eqz v0, :cond_2

    .line 9240
    int-to-float v4, v2

    invoke-virtual {v0, v4}, Lcom/android/mms/ui/MessageListItem;->setBodyTextSize(F)V

    .line 9236
    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    .line 9244
    :cond_3
    return-void
.end method

.method private showAddAttachementButton()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 4559
    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowAttachIcon:Z

    if-nez v1, :cond_0

    .line 4560
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    .line 4562
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->hasVcard()Z

    move-result v1

    if-nez v1, :cond_1

    .line 4563
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSlideNumber()I

    move-result v1

    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v2

    if-ge v1, v2, :cond_1

    const/4 v0, 0x1

    .line 4562
    :cond_1
    return v0
.end method

.method private showAirplaneModeDialog()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, -0x2

    .line 1601
    const-string/jumbo v0, "showAirplaneModeDialog"

    new-array v1, v7, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1602
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1603
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 1604
    const v2, 0x7f040002

    invoke-virtual {v0, v2, v8}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 1605
    const v0, 0x7f0f0007

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1606
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0129

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1607
    const v0, 0x7f0f0008

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TctDialogMessage;

    .line 1608
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a012a

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TctDialogMessage;->setText(Ljava/lang/CharSequence;)V

    .line 1610
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v6, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1614
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$32;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$32;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 1641
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    .line 1643
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1644
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1646
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1647
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1648
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 1649
    const v1, 0x7f0a009a

    const v2, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v8}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v1, v7, v2, v8}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 1651
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1652
    invoke-virtual {v0, v6, v5}, Landroid/view/Window;->setLayout(II)V

    .line 1655
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 1656
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1657
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1658
    return-void
.end method

.method private showAttachmentSelector(Z)V
    .locals 8

    .prologue
    const/4 v6, 0x1

    const/4 v7, 0x0

    .line 4678
    const v0, 0x7f0f0058

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/support/v4/view/ViewPager;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    .line 4679
    iput-boolean p1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsReplaceAttachment:Z

    .line 4680
    iput v7, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentAttachmentPager:I

    .line 4681
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideKeyboard()V

    .line 4682
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    if-nez v0, :cond_0

    .line 4683
    new-instance v0, Lcom/android/mms/ui/AttachmentPagerAdapter;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/AttachmentPagerAdapter;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    .line 4686
    :cond_0
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMmsEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v0, :cond_4

    .line 4687
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isSubjectEditorVisible()Z

    move-result v0

    if-nez v0, :cond_4

    move v5, v6

    .line 4691
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v1

    .line 4692
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v2}, Lcom/android/mms/data/WorkingMessage;->hasVcard()Z

    move-result v2

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->hasSlideshow()Z

    move-result v3

    move v4, p1

    .line 4691
    invoke-virtual/range {v0 .. v5}, Lcom/android/mms/ui/AttachmentPagerAdapter;->setExistAttachmentType(ZZZZZ)V

    .line 4693
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$56;

    invoke-direct {v1, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$56;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Z)V

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/AttachmentPagerAdapter;->setGridItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    .line 4707
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setAttachmentSelectorHeight()V

    .line 4708
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerAdapter:Lcom/android/mms/ui/AttachmentPagerAdapter;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setAdapter(Landroid/support/v4/view/PagerAdapter;)V

    .line 4709
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    if-eqz v0, :cond_2

    move v0, v6

    :goto_1
    invoke-virtual {v1, v0}, Landroid/support/v4/view/ViewPager;->setCurrentItem(I)V

    .line 4710
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    if-eqz v0, :cond_3

    :goto_2
    iput v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentAttachmentPager:I

    .line 4711
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPager:Landroid/support/v4/view/ViewPager;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentPagerChangeListener:Landroid/support/v4/view/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Landroid/support/v4/view/ViewPager;->setOnPageChangeListener(Landroid/support/v4/view/ViewPager$OnPageChangeListener;)V

    .line 4712
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    .line 4714
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$57;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$57;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 4719
    const-wide/16 v2, 0xc8

    .line 4714
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 4720
    return-void

    :cond_1
    move v5, v7

    .line 4686
    goto :goto_0

    :cond_2
    move v0, v7

    .line 4709
    goto :goto_1

    :cond_3
    move v6, v7

    .line 4710
    goto :goto_2

    :cond_4
    move v5, v7

    goto :goto_0
.end method

.method private showConvertToMmsToast()V
    .locals 2

    .prologue
    .line 1154
    const v0, 0x7f0a007b

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1155
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_0

    .line 1156
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 1160
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1161
    return-void

    .line 1158
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private showConvertToSmsToast()V
    .locals 2

    .prologue
    .line 1164
    const v0, 0x7f0a007c

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 1165
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_0

    .line 1166
    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 1170
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1172
    return-void

    .line 1168
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private showDisableLTEOnlyDialog(I)V
    .locals 2

    .prologue
    .line 1436
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1437
    const-string/jumbo v1, "com.qualcomm.qti.phonefeature.DISABLE_TDD_LTE"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1438
    const-string/jumbo v1, "slot"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1439
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 1440
    return-void
.end method

.method private showEmptyTextError()Z
    .locals 4

    .prologue
    const v3, 0x7f0a02ad

    const/4 v2, 0x0

    .line 7202
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    .line 7203
    if-nez v0, :cond_1

    .line 7204
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7206
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 7207
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_0

    .line 7208
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 7212
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 7214
    return v2

    .line 7210
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 7218
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7219
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-nez v0, :cond_4

    .line 7221
    invoke-virtual {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 7222
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_3

    .line 7223
    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 7227
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 7229
    return v2

    .line 7225
    :cond_3
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 7233
    :cond_4
    const/4 v0, 0x1

    return v0
.end method

.method private showImportTemplateDialog()Landroid/app/Dialog;
    .locals 7

    .prologue
    const/4 v6, 0x0

    .line 4479
    const-string/jumbo v0, "content://com.ham.flipmessages.MessageTemplateProvider/messages"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    .line 4482
    :try_start_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v1

    .line 4483
    if-eqz v1, :cond_0

    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4484
    const/4 v0, 0x0

    .line 4485
    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    new-array v6, v2, [Ljava/lang/String;

    .line 4488
    :goto_0
    const-string/jumbo v2, "message"

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v2

    invoke-interface {v1, v2}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v3

    .line 4489
    add-int/lit8 v2, v0, 0x1

    aput-object v3, v6, v0

    .line 4490
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto :goto_0

    .line 4493
    :cond_0
    if-eqz v1, :cond_1

    .line 4494
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 4498
    :cond_1
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$TemplateSelectListener;

    invoke-direct {v0, p0, v6}, Lcom/android/mms/ui/ComposeMessageActivity$TemplateSelectListener;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;[Ljava/lang/String;)V

    .line 4499
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 4500
    const v2, 0x7f0a0185

    .line 4499
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v6, v0}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    return-object v0

    .line 4492
    :catchall_0
    move-exception v0

    move-object v1, v6

    .line 4493
    :goto_1
    if-eqz v1, :cond_2

    .line 4494
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 4492
    :cond_2
    throw v0

    :catchall_1
    move-exception v0

    goto :goto_1
.end method

.method private showInvalidRecipientDialog()V
    .locals 1

    .prologue
    .line 1552
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showInvalidRecipientDialog(I)V

    .line 1553
    return-void
.end method

.method private showInvalidRecipientDialog(I)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 1556
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    .line 1557
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/RecipientsEditor;->getValidRecipientsCount(Z)I

    move-result v1

    .line 1558
    const/4 v2, -0x1

    .line 1557
    if-le v1, v2, :cond_0

    .line 1560
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/RecipientsEditor;->formatInvalidNumbers(Z)Ljava/lang/String;

    move-result-object v0

    .line 1559
    const v1, 0x7f0a006f

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResourcesString(ILjava/lang/String;)Ljava/lang/String;

    .line 1569
    const-string/jumbo v0, "invalid_recipient"

    invoke-direct {p0, v0, v3, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    .line 1579
    :goto_0
    return-void

    .line 1576
    :cond_0
    const-string/jumbo v0, "dialog_invalid"

    invoke-direct {p0, v0, v3, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    goto :goto_0
.end method

.method private showMessageDetails(Lcom/android/mms/ui/MessageItem;)Z
    .locals 4

    .prologue
    const/4 v3, 0x1

    const/4 v0, 0x0

    .line 944
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v1, p1}, Lcom/android/mms/ui/MessageListAdapter;->getCursorForItem(Lcom/android/mms/ui/MessageItem;)Landroid/database/Cursor;

    move-result-object v1

    .line 945
    if-nez v1, :cond_0

    .line 946
    return v0

    .line 948
    :cond_0
    iget-object v2, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    if-nez v2, :cond_1

    .line 949
    :goto_0
    iget v2, p1, Lcom/android/mms/ui/MessageItem;->mMessageSize:I

    add-int/2addr v0, v2

    .line 954
    invoke-static {p0, v1, v0}, Lcom/android/mms/ui/MessageUtils;->getMessageDetails(Landroid/content/Context;Landroid/database/Cursor;I)Ljava/lang/String;

    move-result-object v0

    .line 956
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 957
    const v2, 0x7f0a00e6

    .line 956
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgDetailDialog:Landroid/app/AlertDialog;

    .line 961
    return v3

    .line 948
    :cond_1
    iget-object v0, p1, Lcom/android/mms/ui/MessageItem;->mSubject:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    array-length v0, v0

    goto :goto_0
.end method

.method private showMessageReport(Lcom/android/mms/ui/MessageItem;)V
    .locals 4

    .prologue
    .line 9528
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessageReportActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 9529
    const-string/jumbo v1, "message_size"

    iget v2, p1, Lcom/android/mms/ui/MessageItem;->mMessageSize:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 9530
    const-string/jumbo v1, "message_id"

    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->getMessageId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 9531
    const-string/jumbo v1, "message_type"

    iget-object v2, p1, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 9532
    const-string/jumbo v1, "is_sending"

    invoke-virtual {p1}, Lcom/android/mms/ui/MessageItem;->isSending()Z

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 9533
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v1, p1}, Lcom/android/mms/ui/MessageListAdapter;->getCursorForItem(Lcom/android/mms/ui/MessageItem;)Landroid/database/Cursor;

    move-result-object v1

    .line 9535
    if-nez v1, :cond_0

    .line 9536
    return-void

    .line 9539
    :cond_0
    sput-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mCurrentSelectedCursor:Landroid/database/Cursor;

    .line 9540
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 9541
    return-void
.end method

.method private showMobileDataDisabledDialog()V
    .locals 1

    .prologue
    .line 1596
    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showMobileDataDisabledDialog(I)V

    .line 1597
    return-void
.end method

.method private showMobileDataDisabledDialog(I)V
    .locals 3

    .prologue
    .line 1664
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "showMobileDataDisabledDialog subscription: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v0, v1}, Lcom/android/mms/LogTag;->debug(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1666
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    invoke-virtual {v0}, Landroid/app/TctDialog;->isShowing()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 1667
    :cond_0
    new-instance v0, Landroid/app/TctDialog;

    invoke-direct {v0, p0}, Landroid/app/TctDialog;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    .line 1668
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    const v1, 0x7f0a012b

    invoke-virtual {v0, v1}, Landroid/app/TctDialog;->setMessage(I)Landroid/app/TctDialog;

    .line 1669
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$33;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$33;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    const v2, 0x7f0a009a

    invoke-virtual {v0, v2, v1}, Landroid/app/TctDialog;->setLeftButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/TctDialog;

    .line 1675
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$34;

    invoke-direct {v1, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$34;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    const v2, 0x7f0a0099

    invoke-virtual {v0, v2, v1}, Landroid/app/TctDialog;->setRightButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/TctDialog;

    .line 1688
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowMobileDataDialog:Landroid/app/TctDialog;

    invoke-virtual {v0}, Landroid/app/TctDialog;->show()V

    .line 1691
    :cond_1
    return-void
.end method

.method private showSmsOrMmsSendButton(Z)Landroid/view/View;
    .locals 5

    .prologue
    const/16 v4, 0x8

    const/4 v3, 0x0

    .line 4120
    if-eqz p1, :cond_0

    .line 4121
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    .line 4122
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    .line 4123
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsText:Landroid/widget/TextView;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 4129
    :goto_0
    invoke-virtual {v1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4130
    invoke-virtual {v0, v4}, Landroid/view/View;->setVisibility(I)V

    .line 4131
    invoke-virtual {v0, v3}, Landroid/view/View;->setEnabled(Z)V

    .line 4133
    return-object v1

    .line 4125
    :cond_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    .line 4126
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    .line 4127
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsText:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_0
.end method

.method private showSubjectEditor(Z)V
    .locals 7

    .prologue
    const/4 v1, 0x0

    const/16 v3, 0x8

    const/4 v2, 0x0

    .line 2779
    const-string/jumbo v0, "Mms"

    const/4 v4, 0x2

    invoke-static {v0, v4}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2780
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, ""

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 2784
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-nez v0, :cond_2

    .line 2787
    if-nez p1, :cond_1

    .line 2788
    return-void

    .line 2790
    :cond_1
    const v0, 0x7f0f005e

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    .line 2791
    const v0, 0x7f0f0060

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    .line 2792
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    const/4 v4, 0x1

    new-array v4, v4, [Landroid/text/InputFilter;

    .line 2793
    new-instance v5, Landroid/text/InputFilter$LengthFilter;

    sget v6, Lcom/android/mms/ui/ComposeMessageActivity;->SUBJECT_MAX_LENGTH:I

    invoke-direct {v5, v6}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v5, v4, v2

    .line 2792
    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 2795
    :cond_2
    const v0, 0x7f0f005f

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectLable:Landroid/widget/TextView;

    .line 2796
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz p1, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectKeyListener:Landroid/view/View$OnKeyListener;

    :goto_0
    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 2798
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$39;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$39;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 2816
    if-eqz p1, :cond_4

    .line 2817
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2823
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getSubject()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2824
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_5

    move v0, v2

    :goto_2
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2825
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDeviderView:Landroid/view/View;

    if-eqz p1, :cond_6

    :goto_3
    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2826
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideOrShowTopPanel()V

    .line 2827
    return-void

    :cond_3
    move-object v0, v1

    .line 2796
    goto :goto_0

    .line 2819
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectEditorWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2820
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-static {v0}, Landroid/text/method/TextKeyListener;->clear(Landroid/text/Editable;)V

    goto :goto_1

    :cond_5
    move v0, v3

    .line 2824
    goto :goto_2

    :cond_6
    move v2, v3

    .line 2825
    goto :goto_3
.end method

.method private showTwoSmsOrMmsSendButton(Z)[Landroid/view/View;
    .locals 6

    .prologue
    const/16 v5, 0x8

    const/4 v1, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 4137
    new-array v0, v1, [Landroid/view/View;

    .line 4138
    new-array v1, v1, [Landroid/view/View;

    .line 4139
    if-eqz p1, :cond_0

    .line 4140
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsFir:Landroid/view/View;

    aput-object v2, v0, v3

    .line 4141
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsSec:Landroid/view/View;

    aput-object v2, v0, v4

    .line 4142
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsFir:Landroid/view/View;

    aput-object v2, v1, v3

    .line 4143
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsSec:Landroid/view/View;

    aput-object v2, v1, v4

    .line 4150
    :goto_0
    aget-object v2, v0, v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4151
    aget-object v2, v0, v4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 4152
    aget-object v2, v1, v3

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 4153
    aget-object v1, v1, v4

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 4155
    return-object v0

    .line 4145
    :cond_0
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsFir:Landroid/view/View;

    aput-object v2, v0, v3

    .line 4146
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsSec:Landroid/view/View;

    aput-object v2, v0, v4

    .line 4147
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsFir:Landroid/view/View;

    aput-object v2, v1, v3

    .line 4148
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsSec:Landroid/view/View;

    aput-object v2, v1, v4

    goto :goto_0
.end method

.method private smoothScrollToEnd(ZI)V
    .locals 11

    .prologue
    const/4 v3, 0x1

    const/4 v10, 0x2

    const/4 v1, 0x0

    .line 7734
    const-string/jumbo v0, "mmsjump"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "listSizeChange = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 7735
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->getLastVisiblePosition()I

    move-result v5

    .line 7736
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v6, v0, -0x1

    .line 7737
    if-ltz v5, :cond_0

    if-gez v6, :cond_2

    .line 7738
    :cond_0
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7739
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "smoothScrollToEnd: lastItemVisible="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7740
    const-string/jumbo v2, ", lastItemInList="

    .line 7739
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 7741
    const-string/jumbo v2, ", mMsgListView not ready"

    .line 7739
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7743
    :cond_1
    return-void

    .line 7746
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v2}, Lcom/android/mms/ui/MessageListView;->getFirstVisiblePosition()I

    move-result v2

    sub-int v2, v5, v2

    invoke-virtual {v0, v2}, Lcom/android/mms/ui/MessageListView;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    .line 7749
    if-eqz v0, :cond_12

    .line 7750
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v2

    .line 7751
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 7754
    :goto_0
    const-string/jumbo v4, "Mms"

    invoke-static {v4, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 7755
    const-string/jumbo v4, "Mms"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "smoothScrollToEnd newPosition: "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7756
    const-string/jumbo v8, " mLastSmoothScrollPosition: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7756
    iget v8, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastSmoothScrollPosition:I

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7757
    const-string/jumbo v8, " first: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7757
    iget-object v8, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v8}, Lcom/android/mms/ui/MessageListView;->getFirstVisiblePosition()I

    move-result v8

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7758
    const-string/jumbo v8, " lastItemVisible: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7759
    const-string/jumbo v8, " lastVisibleItemBottom: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7760
    const-string/jumbo v8, " lastVisibleItemBottom + listSizeChange: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7761
    add-int v8, v2, p2

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7762
    const-string/jumbo v8, " mMsgListView.getHeight() - mMsgListView.getPaddingBottom(): "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7763
    iget-object v8, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v8}, Lcom/android/mms/ui/MessageListView;->getHeight()I

    move-result v8

    iget-object v9, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v9}, Lcom/android/mms/ui/MessageListView;->getPaddingBottom()I

    move-result v9

    sub-int/2addr v8, v9

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    .line 7764
    const-string/jumbo v8, " listSizeChange: "

    .line 7755
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7779
    :cond_3
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v4}, Lcom/android/mms/ui/MessageListView;->getHeight()I

    move-result v7

    .line 7780
    if-le v0, v7, :cond_9

    move v4, v3

    .line 7781
    :goto_1
    if-nez p1, :cond_a

    .line 7782
    if-nez p2, :cond_4

    iget v8, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastSmoothScrollPosition:I

    if-eq v6, v8, :cond_5

    .line 7783
    :cond_4
    add-int v8, v2, p2

    .line 7784
    iget-object v9, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v9}, Lcom/android/mms/ui/MessageListView;->getPaddingBottom()I

    move-result v9

    sub-int v9, v7, v9

    .line 7783
    if-gt v8, v9, :cond_5

    move v1, v3

    .line 7785
    :cond_5
    :goto_2
    if-nez v1, :cond_6

    if-eqz v4, :cond_11

    if-ne v6, v5, :cond_11

    .line 7786
    :cond_6
    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result v1

    const/16 v2, 0xc8

    if-le v1, v2, :cond_c

    .line 7790
    const-string/jumbo v1, "Mms"

    invoke-static {v1, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_7

    .line 7791
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "keyboard state changed. setSelection="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7793
    :cond_7
    if-eqz v4, :cond_b

    .line 7798
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    .line 7799
    sub-int v0, v7, v0

    .line 7798
    invoke-virtual {v1, v6, v0}, Lcom/android/mms/ui/MessageListView;->setSelectionFromTop(II)V

    .line 7831
    :cond_8
    :goto_3
    return-void

    :cond_9
    move v4, v1

    .line 7780
    goto :goto_1

    :cond_a
    move v1, v3

    .line 7781
    goto :goto_2

    .line 7801
    :cond_b
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MessageListView;->setSelection(I)V

    goto :goto_3

    .line 7803
    :cond_c
    sub-int v1, v6, v5

    const/16 v2, 0x14

    if-le v1, v2, :cond_e

    .line 7804
    const-string/jumbo v0, "Mms"

    invoke-static {v0, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_d

    .line 7805
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "too many to scroll, setSelection="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7807
    :cond_d
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MessageListView;->setSelection(I)V

    goto :goto_3

    .line 7809
    :cond_e
    const-string/jumbo v1, "Mms"

    invoke-static {v1, v10}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_f

    .line 7810
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "smooth scroll to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 7812
    :cond_f
    if-eqz v4, :cond_10

    .line 7818
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    .line 7819
    sub-int v0, v7, v0

    .line 7818
    invoke-virtual {v1, v6, v0}, Lcom/android/mms/ui/MessageListView;->setSelectionFromTop(II)V

    .line 7823
    :goto_4
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setImageLoadedCallback()V

    .line 7824
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setMessageBodyLoadedCallback()V

    .line 7825
    iput v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastSmoothScrollPosition:I

    goto :goto_3

    .line 7821
    :cond_10
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, v6}, Lcom/android/mms/ui/MessageListView;->smoothScrollToPosition(I)V

    goto :goto_4

    .line 7827
    :cond_11
    if-ne v2, v7, :cond_8

    if-nez p2, :cond_8

    .line 7828
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setImageLoadedCallback()V

    .line 7829
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setMessageBodyLoadedCallback()V

    goto :goto_3

    :cond_12
    move v0, v1

    move v2, v1

    goto/16 :goto_0
.end method

.method private startAvailabilityFetch(Ljava/lang/String;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 9491
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    if-eqz v0, :cond_0

    .line 9494
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    invoke-interface {v0, p1}, Lorg/codeaurora/presenceserv/IPresenceService;->invokeAvailabilityFetch(Ljava/lang/String;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    .line 9495
    return v0

    .line 9496
    :catch_0
    move-exception v0

    .line 9497
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "getVTCapOfContact ERROR "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9500
    :cond_0
    return v4
.end method

.method private startMsgListQuery()V
    .locals 4

    .prologue
    .line 7013
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->messageListQueryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 7015
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isFirstQuery:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mLastItemDeleted:Z

    if-eqz v0, :cond_1

    .line 7016
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->messageListQueryRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 7021
    :goto_0
    return-void

    .line 7018
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->messageListQueryRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0
.end method

.method private startMsgListQuery(I)V
    .locals 8

    .prologue
    .line 7024
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMailboxMode()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 7025
    :cond_0
    return-void

    .line 7027
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getUri()Landroid/net/Uri;

    move-result-object v3

    .line 7029
    if-nez v3, :cond_2

    .line 7030
    const-string/jumbo v0, "##### startMsgListQuery: conversationUri is null, bail!"

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 7031
    return-void

    .line 7034
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    .line 7035
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 7036
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "startMsgListQuery for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, ", threadId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7037
    const-string/jumbo v1, " token: "

    .line 7036
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7037
    const-string/jumbo v1, " mConversation: "

    .line 7036
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 7037
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 7036
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 7041
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    invoke-virtual {v0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;->cancelOperation(I)V

    .line 7044
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    .line 7046
    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    .line 7048
    sget-object v4, Lcom/android/mms/ui/MessageListAdapter;->PROJECTION:[Ljava/lang/String;

    .line 7049
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move v1, p1

    .line 7044
    invoke-virtual/range {v0 .. v7}, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;->startQuery(ILjava/lang/Object;Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/sqlite/SQLiteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 7053
    :goto_0
    return-void

    .line 7050
    :catch_0
    move-exception v0

    .line 7051
    invoke-static {p0, v0}, Landroid/database/sqlite/SqliteWrapper;->checkSQLiteException(Landroid/content/Context;Landroid/database/sqlite/SQLiteException;)V

    goto :goto_0
.end method

.method private toSendWhenInvalidSim()V
    .locals 2

    .prologue
    .line 6762
    const-string/jumbo v0, "phone"

    .line 6761
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    .line 6763
    invoke-static {v0}, Lcom/android/mmswrapper/TelephonyManagerWrapper;->isImsRegistered(Landroid/telephony/TelephonyManager;)Z

    move-result v0

    .line 6764
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isIccCardActivated()Z

    move-result v1

    if-eqz v1, :cond_0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 6765
    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    .line 6767
    :cond_1
    return-void
.end method

.method private unbindService(Landroid/content/Context;)V
    .locals 4

    .prologue
    .line 9475
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    if-eqz v0, :cond_0

    .line 9477
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mService:Lorg/codeaurora/presenceserv/IPresenceService;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mCallback:Lorg/codeaurora/presenceserv/IPresenceServiceCB;

    invoke-interface {v0, v1}, Lorg/codeaurora/presenceserv/IPresenceService;->unregisterCallback(Lorg/codeaurora/presenceserv/IPresenceServiceCB;)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 9482
    :cond_0
    :goto_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsBound:Z

    if-eqz v0, :cond_1

    .line 9484
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConnection:Landroid/content/ServiceConnection;

    invoke-virtual {p1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 9485
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsBound:Z

    .line 9487
    :cond_1
    return-void

    .line 9478
    :catch_0
    move-exception v0

    .line 9479
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "PresenceService unregister error "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private updateAttachmentSelectorIndicator(I)V
    .locals 5

    .prologue
    const v4, 0x7f020028

    const v3, 0x7f020027

    .line 4740
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    .line 4741
    const v1, 0x7f0f005a

    .line 4740
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 4742
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    .line 4743
    const v2, 0x7f0f005b

    .line 4742
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 4745
    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    if-eqz v2, :cond_2

    .line 4746
    if-nez p1, :cond_0

    move v2, v3

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4748
    if-nez p1, :cond_1

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4750
    return-void

    :cond_0
    move v2, v4

    .line 4747
    goto :goto_0

    :cond_1
    move v4, v3

    .line 4749
    goto :goto_1

    .line 4753
    :cond_2
    if-nez p1, :cond_3

    move v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4755
    if-nez p1, :cond_4

    :goto_3
    invoke-virtual {v1, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 4757
    return-void

    :cond_3
    move v2, v4

    .line 4754
    goto :goto_2

    :cond_4
    move v4, v3

    .line 4756
    goto :goto_3
.end method

.method private updateAttachmentSize(I)V
    .locals 2

    .prologue
    .line 9827
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateAttachmentViewPosition()V

    .line 9830
    div-int/lit16 v0, p1, 0x400

    .line 9831
    if-nez v0, :cond_0

    .line 9832
    const/4 v0, 0x1

    .line 9834
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, "KB"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 9836
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v1, v0}, Lcom/android/mms/ui/MoretAtachmentView;->setSize(Ljava/lang/String;)V

    .line 9839
    return-void
.end method

.method private updateAttachmentView(I)V
    .locals 6

    .prologue
    const/16 v5, 0x8

    const/4 v0, 0x0

    .line 9786
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v1}, Lcom/android/mms/ui/MoretAtachmentView;->getCount()I

    move-result v1

    .line 9787
    const-string/jumbo v2, "Mms"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateAttachmentView count = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 9788
    if-lez v1, :cond_1

    .line 9789
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 9790
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v2, v0}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 9791
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateAttachmentViewPosition()V

    .line 9792
    :goto_0
    if-ge v0, v1, :cond_2

    .line 9794
    if-gt p1, v0, :cond_0

    .line 9795
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v2, v0}, Lcom/android/mms/ui/MoretAtachmentView;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 9796
    if-eqz v2, :cond_0

    .line 9797
    invoke-virtual {v2, v0}, Landroid/view/View;->setId(I)V

    .line 9792
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 9804
    :cond_1
    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->attachsizeTemp:I

    .line 9805
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentViewer:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    .line 9806
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0, v5}, Lcom/android/mms/ui/MoretAtachmentView;->setVisibility(I)V

    .line 9808
    :cond_2
    return-void
.end method

.method private updateAttachmentViewPosition()V
    .locals 4

    .prologue
    const/4 v3, 0x2

    const/4 v2, 0x0

    .line 9812
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 9814
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 9815
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    const/16 v1, 0x42

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/android/mms/ui/MoretAtachmentView;->setPadding(IIII)V

    .line 9823
    :cond_0
    :goto_0
    return-void

    .line 9816
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-ne v0, v3, :cond_2

    .line 9817
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    const/16 v1, 0x27

    invoke-virtual {v0, v1, v2, v2, v2}, Lcom/android/mms/ui/MoretAtachmentView;->setPadding(IIII)V

    goto :goto_0

    .line 9818
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-le v0, v3, :cond_0

    .line 9819
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0, v3, v2, v2, v2}, Lcom/android/mms/ui/MoretAtachmentView;->setPadding(IIII)V

    goto :goto_0
.end method

.method private updateColorPalette(I)V
    .locals 2

    .prologue
    .line 9247
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->determinePalette(I)Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;

    move-result-object v0

    .line 9250
    iget v1, v0, Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;->mPrimaryColor:I

    iput v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAccentColor:I

    .line 9251
    iget v0, v0, Lcom/android/mms/util/MaterialColorMapUtils$MaterialPalette;->mSecondaryColor:I

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mStatusBarColor:I

    .line 9252
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAccentColor:I

    sput v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendContactColor:I

    .line 9253
    return-void
.end method

.method private updateCounter(Ljava/lang/CharSequence;III)V
    .locals 8

    .prologue
    const/16 v7, 0x8

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1049
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 1050
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 1054
    if-le p3, p4, :cond_0

    move v0, v1

    .line 1055
    :goto_0
    if-nez v0, :cond_2

    .line 1056
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_1

    .line 1057
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showTwoSmsOrMmsSendButton(Z)[Landroid/view/View;

    .line 1062
    :goto_1
    return-void

    :cond_0
    move v0, v2

    .line 1054
    goto :goto_0

    .line 1059
    :cond_1
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showSmsOrMmsSendButton(Z)Landroid/view/View;

    goto :goto_1

    .line 1066
    :cond_2
    invoke-static {p1, v2}, Landroid/telephony/SmsMessage;->calculateLength(Ljava/lang/CharSequence;Z)[I

    move-result-object v0

    .line 1073
    aget v4, v0, v2

    .line 1074
    const/4 v5, 0x2

    aget v5, v0, v5

    .line 1075
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMultipartSmsEnabled()Z

    move-result v0

    if-nez v0, :cond_6

    .line 1078
    iget-object v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    if-le v4, v1, :cond_5

    move v0, v1

    :goto_2
    invoke-virtual {v6, v0, v1}, Lcom/android/mms/data/WorkingMessage;->setLengthRequiresMms(ZZ)V

    .line 1089
    :goto_3
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    if-nez v0, :cond_8

    .line 1090
    if-gt v4, v1, :cond_3

    .line 1091
    const/16 v0, 0xa

    if-gt v5, v0, :cond_8

    :cond_3
    move v0, v1

    .line 1095
    :goto_4
    iget-boolean v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v6, :cond_9

    .line 1096
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showTwoSmsOrMmsSendButton(Z)[Landroid/view/View;

    .line 1101
    :goto_5
    if-eqz v0, :cond_b

    .line 1103
    if-le v4, v1, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " / "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1113
    :goto_6
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1114
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1115
    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v1, :cond_4

    .line 1116
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1117
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1133
    :cond_4
    :goto_7
    return-void

    :cond_5
    move v0, v2

    .line 1078
    goto :goto_2

    .line 1080
    :cond_6
    invoke-static {p0}, Lcom/android/mms/MmsConfig;->getSmsToMmsTextThreshold(Landroid/content/Context;)I

    move-result v0

    .line 1081
    iget-object v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    if-lez v0, :cond_7

    if-le v4, v0, :cond_7

    move v0, v1

    :goto_8
    invoke-virtual {v6, v0, v1}, Lcom/android/mms/data/WorkingMessage;->setLengthRequiresMms(ZZ)V

    goto :goto_3

    :cond_7
    move v0, v2

    goto :goto_8

    :cond_8
    move v0, v2

    .line 1091
    goto :goto_4

    .line 1098
    :cond_9
    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v3

    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showSmsOrMmsSendButton(Z)Landroid/view/View;

    goto :goto_5

    .line 1104
    :cond_a
    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    .line 1121
    :cond_b
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v0

    .line 1122
    if-eqz v0, :cond_c

    .line 1123
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    const v1, 0x7f0a0058

    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1124
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1129
    :goto_9
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_4

    .line 1130
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounterSec:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_7

    .line 1126
    :cond_c
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1127
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_9
.end method

.method private updateMenuOption()V
    .locals 8

    .prologue
    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v2, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 7484
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mErrorDiscardDialog:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_3

    .line 7485
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->canSending()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 7486
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7487
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7489
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0273

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7490
    new-instance v1, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7491
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_1

    .line 7492
    :cond_0
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a004e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7494
    :cond_1
    new-instance v1, Landroid/util/Pair;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7495
    sget-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    if-nez v1, :cond_2

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 7496
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7498
    :cond_2
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    .line 7499
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v0}, Landroid/widget/MenuBar;->setOptionMenu(Ljava/util/List;)V

    .line 7516
    :cond_3
    :goto_0
    return-void

    .line 7501
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 7502
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7504
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0273

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7505
    new-instance v1, Landroid/util/Pair;

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7506
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_6

    .line 7507
    :cond_5
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a004e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7509
    :cond_6
    sget-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    if-nez v1, :cond_7

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_7

    .line 7510
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 7512
    :cond_7
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v1, v5, v4}, Landroid/widget/MenuBar;->setSoftKeyName(ILjava/lang/String;)V

    .line 7513
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v0}, Landroid/widget/MenuBar;->setOptionMenu(Ljava/util/List;)V

    goto/16 :goto_0
.end method

.method private updateMmsSizeIndicator()V
    .locals 2

    .prologue
    .line 4992
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentEditorHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mUpdateMmsSizeIndRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 4993
    return-void
.end method

.method private updateSendButtonState()V
    .locals 6

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 7527
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    .line 7531
    :goto_0
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v3}, Lcom/android/mms/data/WorkingMessage;->requiresMms()Z

    move-result v3

    .line 7532
    iget-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v4, :cond_2

    .line 7533
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showTwoSmsOrMmsSendButton(Z)[Landroid/view/View;

    move-result-object v3

    .line 7534
    aget-object v4, v3, v2

    iget-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsFir:Landroid/view/View;

    if-ne v4, v5, :cond_1

    .line 7535
    aget-object v4, v3, v1

    iget-object v5, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutMmsSec:Landroid/view/View;

    if-ne v4, v5, :cond_1

    .line 7536
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 7537
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsViewSec:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 7538
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setFocusable(Z)V

    .line 7539
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsViewSec:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 7552
    :cond_0
    :goto_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setSendButtonImage()V

    .line 7553
    return-void

    .line 7540
    :cond_1
    aget-object v2, v3, v2

    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsFir:Landroid/view/View;

    if-ne v2, v4, :cond_0

    .line 7541
    aget-object v1, v3, v1

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendLayoutSmsSec:Landroid/view/View;

    if-ne v1, v2, :cond_0

    .line 7542
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 7543
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSmsViewSec:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setEnabled(Z)V

    .line 7544
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setFocusable(Z)V

    .line 7545
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSmsViewSec:Landroid/widget/ImageButton;

    invoke-virtual {v1, v0}, Landroid/widget/ImageButton;->setFocusable(Z)V

    goto :goto_1

    .line 7548
    :cond_2
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showSmsOrMmsSendButton(Z)Landroid/view/View;

    move-result-object v1

    .line 7549
    invoke-virtual {v1, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 7550
    invoke-virtual {v1, v0}, Landroid/view/View;->setFocusable(Z)V

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_0
.end method

.method private updateSendFailedNotification()V
    .locals 4

    .prologue
    .line 3206
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    .line 3207
    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gtz v2, :cond_0

    .line 3208
    return-void

    .line 3212
    :cond_0
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$40;

    invoke-direct {v3, p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$40;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;J)V

    .line 3218
    const-string/jumbo v0, "ComposeMessageActivity.updateSendFailedNotification"

    .line 3212
    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 3219
    return-void
.end method

.method private updateThreadAttachType()V
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 8159
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    .line 8160
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    .line 8161
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0, v1}, Lcom/android/mms/data/Conversation;->getLatestMessageAttachmentUri(Landroid/content/Context;J)Landroid/net/Uri;

    move-result-object v3

    .line 8160
    invoke-static {v2, v3}, Lcom/android/mms/data/Conversation;->getAttachmentInfo(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    .line 8162
    invoke-static {v0, v1}, Lcom/android/mms/data/Conversation;->getUri(J)Landroid/net/Uri;

    move-result-object v0

    .line 8163
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 8164
    const-string/jumbo v3, "attachment_info"

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 8165
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0, v1, v4, v4}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 8166
    return-void
.end method

.method private updateThreadIdIfRunning()V
    .locals 2

    .prologue
    .line 8253
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRunning:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    if-eqz v0, :cond_0

    .line 8258
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/android/mms/transaction/MessagingNotification;->setCurrentlyDisplayedThreadId(J)V

    .line 8266
    :cond_0
    return-void
.end method

.method private updateTitle(Lcom/android/mms/data/ContactList;)V
    .locals 8

    .prologue
    const/4 v7, 0x1

    const v6, 0x7f090005

    const/4 v0, 0x0

    const/16 v4, 0x202d

    const/4 v5, 0x0

    .line 2472
    invoke-virtual {p1}, Lcom/android/mms/data/ContactList;->size()I

    move-result v2

    .line 2473
    packed-switch v2, :pswitch_data_0

    .line 2529
    const-string/jumbo v0, ", "

    invoke-virtual {p1, v0}, Lcom/android/mms/data/ContactList;->formatNames(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2530
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-array v3, v7, [Ljava/lang/Object;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v3, v5

    const v4, 0x7f0c0004

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-object v1, v0

    .line 2534
    :cond_0
    :goto_0
    invoke-virtual {p1}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDebugRecipients:Ljava/lang/String;

    .line 2537
    iput v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mExistsRecipientsCount:I

    .line 2540
    if-lt v2, v7, :cond_9

    .line 2541
    invoke-virtual {p1, v5}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    .line 2542
    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getContactColor()I

    move-result v0

    .line 2544
    if-nez v0, :cond_1

    .line 2545
    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    .line 2548
    :cond_1
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateColorPalette(I)V

    .line 2549
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setActionBarColor(I)V

    .line 2561
    :goto_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTitleText:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2568
    return-void

    .line 2476
    :pswitch_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v1, :cond_2

    .line 2477
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2479
    :cond_2
    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isWapPushNumber(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2480
    const-string/jumbo v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2481
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    aget-object v0, v0, v1

    :cond_3
    :goto_2
    move-object v1, v0

    .line 2487
    goto :goto_0

    .line 2484
    :cond_4
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2485
    const v0, 0x7f0a0006

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 2490
    :pswitch_1
    invoke-virtual {p1, v5}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getName()Ljava/lang/String;

    move-result-object v1

    .line 2492
    invoke-virtual {p1, v5}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    .line 2493
    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isWapPushNumber(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 2494
    const-string/jumbo v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 2495
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    aget-object v0, v0, v3

    .line 2498
    :cond_5
    invoke-static {v1}, Lcom/android/mms/ui/MessageUtils;->isWapPushNumber(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 2499
    const-string/jumbo v3, ":"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 2500
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    aget-object v1, v1, v3

    .line 2503
    :cond_6
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextCounter:Landroid/widget/TextView;

    invoke-virtual {v3}, Landroid/widget/TextView;->isLayoutRtl()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    xor-int/lit8 v3, v3, 0x1

    if-eqz v3, :cond_8

    .line 2506
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 2508
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getCurrentCountryIso()Ljava/lang/String;

    move-result-object v1

    .line 2507
    invoke-static {v0, v0, v1}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2509
    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    if-eq v0, v4, :cond_0

    .line 2510
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x202c

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_0

    .line 2514
    :cond_7
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/mms/MmsApp;->getCurrentCountryIso()Ljava/lang/String;

    move-result-object v3

    .line 2513
    invoke-static {v0, v0, v3}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2515
    invoke-virtual {v0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v4, :cond_0

    .line 2516
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x202c

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto/16 :goto_0

    .line 2520
    :cond_8
    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 2522
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/mms/MmsApp;->getCurrentCountryIso()Ljava/lang/String;

    move-result-object v3

    .line 2521
    invoke-static {v0, v0, v3}, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_0

    .line 2551
    :cond_9
    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateColorPalette(I)V

    .line 2552
    sget v0, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setActionBarColor(I)V

    goto/16 :goto_1

    .line 2473
    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private updateTitleForRecipientsChange(Landroid/text/Editable;)V
    .locals 3

    .prologue
    .line 1774
    invoke-interface {p1}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1775
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->constructContactAndUpdateTitle()V

    .line 1780
    :cond_0
    invoke-interface {p1}, Landroid/text/Editable;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 1781
    invoke-interface {p1, v0}, Landroid/text/Editable;->charAt(I)C

    move-result v1

    .line 1782
    const/16 v2, 0x20

    if-ne v1, v2, :cond_1

    .line 1780
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 1785
    :cond_1
    const/16 v0, 0x2c

    if-ne v1, v0, :cond_2

    .line 1786
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->constructContactAndUpdateTitle()V

    .line 1791
    :cond_2
    return-void
.end method

.method private videoCallRecipient()V
    .locals 3

    .prologue
    .line 4237
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    .line 4238
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.CALL"

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getCallUri(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 4239
    const-string/jumbo v0, "android.telecom.extra.START_CALL_WITH_VIDEO_STATE"

    .line 4240
    const/4 v2, 0x3

    .line 4239
    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4241
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    .line 4242
    return-void
.end method

.method private viewMmsMessageAttachment(I)V
    .locals 4

    .prologue
    .line 831
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    .line 832
    if-nez v0, :cond_0

    .line 833
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string/jumbo v1, "mWorkingMessage.getSlideshow() == null"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 835
    :cond_0
    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->isSimple()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 836
    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->viewSimpleSlideshow(Landroid/content/Context;Lcom/android/mms/model/SlideshowModel;)V

    .line 874
    :goto_0
    return-void

    .line 843
    :cond_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;

    move-result-object v0

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$26;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$26;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 849
    new-instance v2, Lcom/android/mms/ui/ComposeMessageActivity$27;

    invoke-direct {v2, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$27;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    .line 872
    const v3, 0x7f0a0086

    .line 843
    invoke-virtual {v0, v1, v2, v3}, Lcom/android/mms/ui/AsyncDialog;->runAsync(Ljava/lang/Runnable;Ljava/lang/Runnable;I)V

    goto :goto_0
.end method

.method private waitForResizeImages()V
    .locals 2

    .prologue
    .line 5807
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "wait for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResizeImageCount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string/jumbo v1, " resize image finish. "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 5808
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mObjectLock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    .line 5812
    :goto_0
    return-void

    .line 5809
    :catch_0
    move-exception v0

    goto :goto_0
.end method


# virtual methods
.method public canSending()Z
    .locals 2

    .prologue
    const/4 v0, 0x0

    .line 9847
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 9848
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-gtz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSubject()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_2

    :cond_0
    const/4 v0, 0x1

    .line 9847
    :cond_1
    :goto_0
    return v0

    .line 9848
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->hasAttachment()Z

    move-result v0

    goto :goto_0
.end method

.method getAsyncDialog()Lcom/android/mms/ui/AsyncDialog;
    .locals 1

    .prologue
    .line 5590
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

    if-nez v0, :cond_0

    .line 5591
    new-instance v0, Lcom/android/mms/ui/AsyncDialog;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/AsyncDialog;-><init>(Landroid/app/Activity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

    .line 5593
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

    return-object v0
.end method

.method public getCallUri(Ljava/lang/String;)Landroid/net/Uri;
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 4245
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->isUriNumber(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4246
    const-string/jumbo v0, "sip"

    invoke-static {v0, p1, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    .line 4248
    :cond_0
    const-string/jumbo v0, "tel"

    invoke-static {v0, p1, v1}, Landroid/net/Uri;->fromParts(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public initialize(Landroid/os/Bundle;J)V
    .locals 8

    .prologue
    const-wide/16 v6, 0x0

    const/4 v4, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 2837
    invoke-static {p0}, Lcom/android/mms/data/WorkingMessage;->createEmpty(Lcom/android/mms/ui/ComposeMessageActivity;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v2

    iput-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 2839
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080019

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendMmsSupportViaWiFi:Z

    .line 2843
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->initActivityState(Landroid/os/Bundle;)V

    .line 2845
    cmp-long v2, p2, v6

    if-eqz v2, :cond_0

    .line 2846
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    cmp-long v2, p2, v2

    if-nez v2, :cond_0

    .line 2847
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "ComposeMessageActivity.initialize:  threadId didn\'t change from: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p0}, Lcom/android/mms/LogTag;->warnPossibleRecipientMismatch(Ljava/lang/String;Landroid/app/Activity;)V

    .line 2851
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "savedInstanceState = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2852
    const-string/jumbo v3, " intent = "

    .line 2851
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2852
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    .line 2851
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2853
    const-string/jumbo v3, " mConversation = "

    .line 2851
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 2853
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 2851
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 2855
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-static {v2, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedToDeliverNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 2858
    invoke-direct {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->getMessageDate(Landroid/net/Uri;)J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->undeliveredMessageDialog(J)V

    .line 2860
    :cond_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-static {v2, p0}, Lcom/android/mms/ui/MessageUtils;->cancelFailedDownloadNotification(Landroid/content/Intent;Landroid/content/Context;)Z

    .line 2863
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initMessageList()V

    .line 2865
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShouldLoadDraft:Z

    .line 2873
    if-nez p1, :cond_3

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->handleSendIntent()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->handleForwardedMessage()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2874
    :cond_2
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShouldLoadDraft:Z

    .line 2878
    :cond_3
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2, v3}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 2880
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->handleResendMessage()V

    .line 2883
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    cmp-long v2, v2, v6

    if-gtz v2, :cond_6

    .line 2886
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideRecipientEditor()V

    .line 2887
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initRecipientsEditor()V

    .line 2888
    sget v2, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->updateColorPalette(I)V

    .line 2889
    sget v2, Lcom/android/mms/ui/ComposeMessageActivity;->sPrimaryColorDark:I

    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->setActionBarColor(I)V

    .line 2894
    :goto_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    .line 2896
    invoke-direct {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->drawTopPanel(Z)V

    .line 2897
    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShouldLoadDraft:Z

    if-nez v2, :cond_4

    .line 2899
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 2902
    :cond_4
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->onKeyboardStateChanged()V

    .line 2904
    const-string/jumbo v2, "Mms"

    const/4 v3, 0x2

    invoke-static {v2, v3}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 2905
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "update title, mConversation="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v3}, Lcom/android/mms/data/Conversation;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 2908
    :cond_5
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->updateTitle(Lcom/android/mms/data/ContactList;)V

    .line 2916
    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v3}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v3

    invoke-virtual {v3}, Lcom/android/mms/data/ContactList;->size()I

    move-result v3

    if-le v3, v0, :cond_7

    :goto_1
    invoke-virtual {v2, v0}, Lcom/android/mms/ui/MessageListAdapter;->setIsGroupConversation(Z)V

    .line 2917
    return-void

    .line 2891
    :cond_6
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideRecipientEditor()V

    goto :goto_0

    :cond_7
    move v0, v1

    .line 2916
    goto :goto_1
.end method

.method public isUriNumber(Ljava/lang/String;)Z
    .locals 1

    .prologue
    .line 4252
    if-eqz p1, :cond_1

    const-string/jumbo v0, "@"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "%40"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public loadMessageContent()V
    .locals 2

    .prologue
    .line 3174
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/mms/data/Conversation;->blockMarkAsRead(Z)V

    .line 3175
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->markAsRead()V

    .line 3176
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->startMsgListQuery()V

    .line 3177
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendFailedNotification()V

    .line 3178
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 8

    .prologue
    const/16 v7, 0x6c

    const/16 v6, 0xa

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 4786
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWaitingForSubActivity:Z

    .line 4787
    iput-boolean v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShouldLoadDraft:Z

    .line 4788
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->getRequestCode(I)I

    move-result v1

    .line 4789
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->isAppendRequest(I)Z

    move-result v2

    .line 4790
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->isFakeMmsForDraft()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4793
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->removeFakeMmsForDraft()V

    .line 4796
    :cond_0
    const/16 v0, 0x6d

    if-ne v1, v0, :cond_1

    .line 4797
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v3}, Lcom/android/mms/data/WorkingMessage;->asyncDeleteDraftSmsMessage(Lcom/android/mms/data/Conversation;)V

    .line 4800
    :cond_1
    if-ne v1, v7, :cond_3

    .line 4808
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddContactIntent:Landroid/content/Intent;

    if-eqz v0, :cond_3

    .line 4810
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddContactIntent:Landroid/content/Intent;

    const-string/jumbo v3, "email"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4811
    if-nez v0, :cond_2

    .line 4813
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddContactIntent:Landroid/content/Intent;

    const-string/jumbo v3, "phone"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 4815
    :cond_2
    if-eqz v0, :cond_3

    .line 4816
    invoke-static {v0, v4}, Lcom/android/mms/data/Contact;->get(Ljava/lang/String;Z)Lcom/android/mms/data/Contact;

    move-result-object v0

    .line 4817
    if-eqz v0, :cond_3

    .line 4818
    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->reload()V

    .line 4824
    :cond_3
    const/4 v0, -0x1

    if-eq p2, v0, :cond_4

    .line 4826
    return-void

    .line 4829
    :cond_4
    invoke-static {}, Lcom/android/mms/MmsConfig;->isCreationModeEnabled()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 4830
    invoke-static {}, Lcom/android/mms/model/ContentRestrictionFactory;->reset()V

    .line 4834
    :cond_5
    if-eq v1, v7, :cond_7

    const/16 v0, 0x6d

    if-eq v1, v0, :cond_7

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getSlideshow()Lcom/android/mms/model/SlideshowModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideshowModel;->size()I

    move-result v0

    if-lt v0, v6, :cond_7

    .line 4835
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/Object;

    .line 4836
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMaxSlideNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v4

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v5

    .line 4835
    const v1, 0x7f0a02bf

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 4837
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    if-nez v1, :cond_6

    .line 4838
    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    .line 4842
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 4843
    return-void

    .line 4840
    :cond_6
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mToast:Landroid/widget/Toast;

    invoke-virtual {v1, v0}, Landroid/widget/Toast;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 4847
    :cond_7
    packed-switch v1, :pswitch_data_0

    .line 4978
    :cond_8
    :goto_1
    :pswitch_0
    return-void

    .line 4849
    :pswitch_1
    if-eqz p3, :cond_8

    .line 4850
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/mms/data/WorkingMessage;->load(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/net/Uri;)Lcom/android/mms/data/WorkingMessage;

    move-result-object v0

    .line 4851
    if-eqz v0, :cond_8

    .line 4853
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setNewMessageSubject(Lcom/android/mms/data/WorkingMessage;)V

    .line 4854
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    .line 4855
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 4856
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadIdIfRunning()V

    .line 4857
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMmsSizeIndicator()V

    .line 4858
    invoke-direct {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->drawTopPanel(Z)V

    .line 4859
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    .line 4860
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    goto :goto_1

    .line 4869
    :pswitch_2
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lcom/android/mms/TempFileProvider;->getScrapPath(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 4870
    invoke-static {v0}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    .line 4872
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getThumbnailManager()Lcom/android/mms/util/ThumbnailManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/util/ThumbnailManager;->removeThumbnail(Landroid/net/Uri;)V

    .line 4874
    const-string/jumbo v1, "image"

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4875
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addImageAsync(Landroid/net/Uri;ZLjava/lang/String;)V

    goto :goto_1

    .line 4880
    :pswitch_3
    if-eqz p3, :cond_8

    .line 4881
    const-string/jumbo v0, "image"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4882
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addImageAsync(Landroid/net/Uri;ZLjava/lang/String;)V

    goto :goto_1

    .line 4889
    :pswitch_4
    const-string/jumbo v0, ".3gp"

    .line 4890
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getSlideNumber()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    .line 4889
    invoke-static {v0, v1, p0}, Lcom/android/mms/TempFileProvider;->renameScrapFile(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Landroid/net/Uri;

    move-result-object v0

    .line 4892
    invoke-static {}, Lcom/android/mms/MmsApp;->getApplication()Lcom/android/mms/MmsApp;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/MmsApp;->getThumbnailManager()Lcom/android/mms/util/ThumbnailManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/mms/util/ThumbnailManager;->removeThumbnail(Landroid/net/Uri;)V

    .line 4894
    const-string/jumbo v1, "video"

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4895
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addVideoAsync(Landroid/net/Uri;ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 4899
    :pswitch_5
    if-eqz p3, :cond_8

    .line 4900
    const-string/jumbo v0, "video"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4901
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addVideoAsync(Landroid/net/Uri;ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 4908
    :pswitch_6
    const-string/jumbo v0, "android.intent.extra.ringtone.PICKED_URI"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/net/Uri;

    .line 4909
    if-nez v0, :cond_a

    .line 4910
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 4915
    :cond_9
    const-string/jumbo v1, "audio"

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4916
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addAudio(Landroid/net/Uri;ZLjava/lang/String;)V

    .line 4917
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawBottomPanel()V

    goto/16 :goto_1

    .line 4911
    :cond_a
    sget-object v1, Landroid/provider/Settings$System;->DEFAULT_RINGTONE_URI:Landroid/net/Uri;

    invoke-virtual {v1, v0}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    goto/16 :goto_1

    .line 4922
    :pswitch_7
    if-eqz p3, :cond_8

    .line 4923
    const-string/jumbo v0, "audio"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4924
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addAudio(Landroid/net/Uri;ZLjava/lang/String;)V

    goto/16 :goto_1

    .line 4930
    :pswitch_8
    const-string/jumbo v0, "exit_ecm_result"

    invoke-virtual {p3, v0, v4}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 4931
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "outOfEmergencyMode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 4932
    if-eqz v0, :cond_8

    .line 4933
    invoke-direct {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->sendMessage(Z)V

    goto/16 :goto_1

    .line 4939
    :pswitch_9
    if-eqz p3, :cond_8

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_8

    .line 4940
    invoke-direct {p0, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->processPickGroupResult(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 4946
    :pswitch_a
    if-eqz p3, :cond_8

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_8

    .line 4947
    invoke-direct {p0, p3}, Lcom/android/mms/ui/ComposeMessageActivity;->processPickResult(Landroid/content/Intent;)V

    goto/16 :goto_1

    .line 4954
    :pswitch_b
    if-eqz p3, :cond_b

    .line 4955
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, v5}, Lcom/android/mms/data/WorkingMessage;->removeAttachment(Z)V

    .line 4958
    :cond_b
    :pswitch_c
    if-eqz p3, :cond_8

    .line 4959
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 4960
    const-string/jumbo v1, "info"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 4959
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 4961
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1, v0}, Lcom/android/mms/data/WorkingMessage;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_1

    .line 4966
    :pswitch_d
    if-eqz p3, :cond_8

    .line 4968
    const-string/jumbo v0, "vcard"

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    .line 4969
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttach_type:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/android/mms/ui/MessageUtils;->getVcardUri(Landroid/content/Context;Landroid/net/Uri;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->addVcard(Ljava/lang/String;Landroid/net/Uri;)V

    goto/16 :goto_1

    .line 4847
    nop

    :pswitch_data_0
    .packed-switch 0x64
        :pswitch_3
        :pswitch_2
        :pswitch_5
        :pswitch_4
        :pswitch_6
        :pswitch_7
        :pswitch_1
        :pswitch_8
        :pswitch_0
        :pswitch_a
        :pswitch_c
        :pswitch_d
        :pswitch_b
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_9
    .end packed-switch
.end method

.method public onAttachmentChanged()V
    .locals 1

    .prologue
    .line 4067
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$49;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$49;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4077
    return-void
.end method

.method public onAttachmentError(I)V
    .locals 1

    .prologue
    .line 4210
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$53;

    invoke-direct {v0, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$53;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;I)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4218
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 6053
    invoke-virtual {p1}, Landroid/view/View;->getLayoutDirection()I

    move-result v0

    if-ne v0, v1, :cond_1

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRTL:Z

    .line 6054
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    if-eq p1, v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMms:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_6

    :cond_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 6055
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSms:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_2

    .line 6056
    const-string/jumbo v0, "send SMS button clicked"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 6061
    :goto_1
    :try_start_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->isWfcUnavailable(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 6062
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->pupConnectWifiAlertDialog(Landroid/content/Context;)V

    .line 6063
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->pupConnectWifiNotification(Landroid/content/Context;)V

    .line 6064
    const-string/jumbo v0, "not send for pupConnectWifiAlertDialog"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 6065
    return-void

    :cond_1
    move v0, v2

    .line 6053
    goto :goto_0

    .line 6058
    :cond_2
    const-string/jumbo v0, "send MMS button clicked"

    invoke-static {v0}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    goto :goto_1

    .line 6067
    :catch_0
    move-exception v0

    .line 6068
    invoke-virtual {v0}, Landroid/provider/Settings$SettingNotFoundException;->printStackTrace()V

    .line 6070
    :cond_3
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_5

    .line 6071
    invoke-static {v2}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    aget v0, v0, v2

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded(I)V

    .line 6145
    :cond_4
    :goto_2
    return-void

    .line 6074
    :cond_5
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    goto :goto_2

    .line 6076
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonSmsViewSec:Landroid/widget/ImageButton;

    if-eq p1, v0, :cond_7

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendButtonMmsViewSec:Landroid/widget/TextView;

    if-ne p1, v0, :cond_8

    .line 6077
    :cond_7
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    .line 6076
    if-eqz v0, :cond_8

    .line 6077
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    .line 6076
    if-eqz v0, :cond_8

    .line 6078
    invoke-static {v1}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    aget v0, v0, v2

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded(I)V

    goto :goto_2

    .line 6080
    :cond_8
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    if-ne p1, v0, :cond_9

    .line 6082
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->createListDialogOptions()V

    goto :goto_2

    .line 6092
    :cond_9
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mClearButton:Landroid/widget/ImageButton;

    if-ne p1, v0, :cond_a

    .line 6093
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    .line 6095
    :cond_a
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mOneText:Landroid/widget/TextView;

    if-ne p1, v0, :cond_e

    .line 6096
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachMode:I

    if-ne v0, v1, :cond_b

    .line 6097
    invoke-direct {p0, v2, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentFP(IZ)V

    .line 6098
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6099
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto :goto_2

    .line 6100
    :cond_b
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageMode:I

    if-ne v0, v1, :cond_c

    .line 6101
    invoke-direct {p0, v2, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->ImaeAttach(IZ)V

    .line 6102
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6103
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto :goto_2

    .line 6104
    :cond_c
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoMode:I

    if-ne v0, v1, :cond_d

    .line 6105
    invoke-direct {p0, v2, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->VideoAttach(IZ)V

    .line 6106
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6107
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto :goto_2

    .line 6108
    :cond_d
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftMode:I

    if-ne v0, v1, :cond_4

    .line 6109
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRunnable:Ljava/lang/Runnable;

    invoke-direct {p0, v2, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftFP(ILjava/lang/Runnable;)V

    .line 6110
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6111
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto :goto_2

    .line 6113
    :cond_e
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTwoText:Landroid/widget/TextView;

    if-ne p1, v0, :cond_12

    .line 6114
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachMode:I

    if-ne v0, v3, :cond_f

    .line 6115
    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentFP(IZ)V

    .line 6116
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6117
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2

    .line 6118
    :cond_f
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageMode:I

    if-ne v0, v3, :cond_10

    .line 6119
    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->ImaeAttach(IZ)V

    .line 6120
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6121
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2

    .line 6122
    :cond_10
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoMode:I

    if-ne v0, v3, :cond_11

    .line 6123
    invoke-direct {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->VideoAttach(IZ)V

    .line 6124
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6125
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2

    .line 6126
    :cond_11
    iget v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialogMode:I

    iget v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftMode:I

    if-ne v0, v3, :cond_4

    .line 6127
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRunnable:Ljava/lang/Runnable;

    invoke-direct {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftFP(ILjava/lang/Runnable;)V

    .line 6128
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6129
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2

    .line 6131
    :cond_12
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mThreeText:Landroid/widget/TextView;

    if-ne p1, v0, :cond_13

    .line 6132
    const/4 v0, 0x2

    invoke-direct {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentFP(IZ)V

    .line 6133
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6135
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2

    .line 6137
    :cond_13
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mFourText:Landroid/widget/TextView;

    if-ne p1, v0, :cond_4

    .line 6138
    const/4 v0, 0x3

    invoke-direct {p0, v0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->addAttachmentFP(IZ)V

    .line 6139
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 6140
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    goto/16 :goto_2
.end method

.method public onClickCSK()Z
    .locals 1

    .prologue
    .line 10029
    const/4 v0, 0x0

    return v0
.end method

.method public onClickLSK()Z
    .locals 1

    .prologue
    .line 10024
    const/4 v0, 0x0

    return v0
.end method

.method public onClickRSK()Z
    .locals 1

    .prologue
    .line 10034
    const/4 v0, 0x0

    return v0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 3798
    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 3800
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_0

    .line 3801
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->orientation:I

    .line 3802
    const/4 v1, 0x1

    .line 3801
    if-ne v0, v1, :cond_4

    .line 3803
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    sget-object v1, Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;->PORTRAIT:Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOrientation(Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;)V

    .line 3809
    :cond_0
    :goto_0
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->resetConfiguration(Landroid/content/res/Configuration;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3812
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isSubjectEditorVisible()Z

    move-result v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->drawTopPanel(Z)V

    .line 3818
    :cond_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->onKeyboardStateChanged()V

    .line 3822
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3823
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 3824
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showInvalidRecipientDialog()V

    .line 3826
    :cond_2
    iput-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    .line 3827
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 3828
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setAttachmentSelectorHeight()V

    .line 3829
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->resetGridColumnsCount()V

    .line 3831
    :cond_3
    return-void

    .line 3805
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    sget-object v1, Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;->LANDSCAPE:Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setOrientation(Lcom/android/ex/chips/RecipientEditTextView$ScreenOrientation;)V

    goto :goto_0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 2679
    const-string/jumbo v1, "mmstime"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "composemessage oncreate() time is "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2680
    invoke-static {p0}, Lcom/android/mms/MmsConfig;->isSmsEnabled(Landroid/content/Context;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    .line 2681
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 2682
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkPermissionsIfNeeded(Landroid/app/Activity;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2683
    return-void

    .line 2685
    :cond_0
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->checkIsPhoneMemoryFull(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2686
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->finish()V

    .line 2687
    return-void

    .line 2689
    :cond_1
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->resetConfiguration(Landroid/content/res/Configuration;)Z

    .line 2690
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    .line 2691
    const/high16 v2, -0x80000000

    invoke-virtual {v1, v2}, Landroid/view/Window;->addFlags(I)V

    .line 2693
    const/high16 v2, 0x4000000

    invoke-virtual {v1, v2}, Landroid/view/Window;->clearFlags(I)V

    .line 2694
    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x2000

    invoke-virtual {v2, v3}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 2695
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f070048

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 2697
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->setProgressBarVisibility(Z)V

    .line 2698
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f080014

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowAttachIcon:Z

    .line 2700
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f08000a

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v1

    .line 2701
    if-eqz v1, :cond_2

    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->isMsimIccCardActive()Z

    move-result v0

    :cond_2
    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    .line 2703
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initResourceRefs()V

    .line 2705
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mContentResolver:Landroid/content/ContentResolver;

    .line 2706
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mContentResolver:Landroid/content/ContentResolver;

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Landroid/content/ContentResolver;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    .line 2708
    const-wide/16 v0, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->initialize(Landroid/os/Bundle;J)V

    .line 2710
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 2711
    const v1, 0x7f08001a

    .line 2710
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mEnablePresence:Z

    .line 2712
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mEnablePresence:Z

    if-eqz v0, :cond_4

    .line 2713
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsBound:Z

    if-nez v0, :cond_3

    .line 2714
    invoke-direct {p0, p0}, Lcom/android/mms/ui/ComposeMessageActivity;->bindService(Landroid/content/Context;)V

    .line 2716
    :cond_3
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$38;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$38;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAvailabilityfetchHandler:Landroid/os/Handler;

    .line 2737
    :cond_4
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->loadMessagesAndDraft(I)V

    .line 2750
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->initFocus()V

    .line 2752
    return-void
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 1

    .prologue
    .line 4460
    packed-switch p1, :pswitch_data_0

    .line 4464
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreateDialog(I)Landroid/app/Dialog;

    move-result-object v0

    return-object v0

    .line 4462
    :pswitch_0
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showImportTemplateDialog()Landroid/app/Dialog;

    move-result-object v0

    return-object v0

    .line 4460
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 3765
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    if-eqz v0, :cond_0

    .line 3766
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mZoomGestureOverlayView:Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;

    invoke-virtual {v0, p0}, Lcom/android/mms/ui/zoom/ZoomGestureOverlayView;->removeZoomListener(Lcom/android/mms/ui/zoom/ZoomGestureOverlayView$IZoomListener;)V

    .line 3769
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v0, :cond_1

    .line 3770
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 3771
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->cancelBackgroundLoading()V

    .line 3773
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setOnMessageBodyLoaded(Lcom/android/mms/ui/MessageListAdapter$OnMessageBodyLoaded;)V

    .line 3774
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setOnImageLoaded(Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;)V

    .line 3777
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3778
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 3779
    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInvalidRecipientDialog:Landroid/app/AlertDialog;

    .line 3781
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgDetailDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgDetailDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3782
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgDetailDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 3783
    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgDetailDialog:Landroid/app/AlertDialog;

    .line 3786
    :cond_3
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mEnablePresence:Z

    if-eqz v0, :cond_4

    .line 3787
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsBound:Z

    if-eqz v0, :cond_4

    .line 3788
    invoke-direct {p0, p0}, Lcom/android/mms/ui/ComposeMessageActivity;->unbindService(Landroid/content/Context;)V

    .line 3791
    :cond_4
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 3793
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    invoke-interface {v0}, Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;->releaseMediaPlayer()V

    .line 3794
    return-void
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    .prologue
    .line 10172
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 10173
    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    # Flip Messages: OK sends; TT9 reports it as an editor action
    invoke-static {p0, p3}, Lcom/android/mms/transaction/FlipOkSend;->onEditorAction(Landroid/app/Activity;Landroid/view/KeyEvent;)V

    .line 6358
    const/4 v0, 0x1

    return v0
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 7

    .prologue
    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v5, 0x1

    .line 3880
    sparse-switch p1, :sswitch_data_0

    .line 3953
    :cond_0
    :sswitch_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 3882
    :sswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3885
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->getSelectedItem()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    .line 3891
    if-eqz v0, :cond_0

    .line 3892
    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    .line 3893
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v2

    .line 3894
    iget-object v4, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v4, v1, v2, v3, v0}, Lcom/android/mms/ui/MessageListAdapter;->getCachedMessageItem(Ljava/lang/String;JLandroid/database/Cursor;)Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    .line 3896
    if-eqz v0, :cond_1

    .line 3897
    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$DeleteMessageListener;

    invoke-direct {v1, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$DeleteMessageListener;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    .line 3900
    const-string/jumbo v1, "dialog_remove"

    invoke-direct {p0, v1, v0, v6}, Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    .line 3903
    :cond_1
    return v5

    .line 3886
    :catch_0
    move-exception v0

    .line 3887
    const-string/jumbo v1, "Mms"

    const-string/jumbo v2, "Unexpected ClassCastException."

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 3888
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0

    .line 3909
    :sswitch_2
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->canSending()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p2}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-lez v0, :cond_3

    .line 3910
    :cond_2
    return v1

    .line 3912
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showEmptyTextError()Z

    move-result v0

    if-nez v0, :cond_4

    .line 3913
    return v5

    .line 3918
    :cond_4
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->isAirplaneModeOnWithoutIms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 3919
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showAirplaneModeDialog()V

    .line 3920
    return v5

    .line 3922
    :cond_5
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->toSendWhenInvalidSim()V

    .line 3926
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3927
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    .line 3928
    return v5

    .line 3935
    :sswitch_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_6

    .line 3936
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3950
    :goto_0
    return v5

    .line 3937
    :cond_6
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_7

    .line 3938
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    invoke-virtual {v0}, Landroid/app/AlertDialog;->dismiss()V

    .line 3939
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    .line 3940
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    goto :goto_0

    .line 3943
    :cond_7
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$48;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$48;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->exitComposeMessageActivity(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 3880
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_3
        0x17 -> :sswitch_2
        0x42 -> :sswitch_0
        0x43 -> :sswitch_1
    .end sparse-switch
.end method

.method public onKeyUp(ILandroid/view/KeyEvent;)Z
    .locals 1

    .prologue
    .line 10164
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0, p1, p2}, Landroid/widget/MenuBar;->onKeyUp(ILandroid/view/KeyEvent;)Z

    .line 10165
    const/4 v0, 0x1

    return v0
.end method

.method public onMaxPendingMessagesReached()V
    .locals 1

    .prologue
    .line 4197
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->saveDraft(Z)V

    .line 4199
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$52;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$52;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4206
    return-void
.end method

.method public onMessageSent()V
    .locals 1

    .prologue
    .line 4174
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$51;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$51;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4193
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 14

    .prologue
    const-wide/16 v12, 0x0

    const/4 v10, 0x0

    const/4 v2, 0x0

    .line 2964
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 2965
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasBasicPermissions()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2966
    sget-object v0, Lcom/android/mms/ui/MessageUtils;->sSMSExtendPermissions:[Ljava/lang/String;

    .line 2965
    invoke-static {v0}, Lcom/android/mms/ui/MessageUtils;->hasPermissions([Ljava/lang/String;)Z

    move-result v0

    :goto_0
    if-nez v0, :cond_1

    .line 2968
    return-void

    :cond_0
    move v0, v2

    .line 2965
    goto :goto_0

    .line 2970
    :cond_1
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->setIntent(Landroid/content/Intent;)V

    .line 2973
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSentMessage:Z

    .line 2980
    const-string/jumbo v0, "thread_id"

    invoke-virtual {p1, v0, v12, v13}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v4

    .line 2981
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    .line 2982
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    if-nez v0, :cond_2

    .line 2983
    invoke-static {p0, v1, v2}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/android/mms/data/Conversation;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 2985
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v6

    .line 2987
    cmp-long v0, v4, v12

    if-lez v0, :cond_6

    .line 2988
    invoke-static {p0, v4, v5, v2}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;JZ)Lcom/android/mms/data/Conversation;

    move-result-object v0

    .line 3010
    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v8, "onNewIntent: data="

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string/jumbo v3, ", thread_id extra is "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3011
    const-string/jumbo v3, ", new conversation="

    .line 3010
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3011
    const-string/jumbo v3, ", mConversation="

    .line 3010
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 3011
    iget-object v3, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 3010
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 3019
    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v8

    cmp-long v1, v4, v8

    if-nez v1, :cond_8

    .line 3020
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    cmp-long v1, v4, v12

    if-eqz v1, :cond_8

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/Conversation;->equals(Ljava/lang/Object;)Z

    move-result v1

    .line 3021
    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "sameThread:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 3023
    if-nez v1, :cond_5

    .line 3024
    const-string/jumbo v1, "onNewIntent: different conversation"

    invoke-static {v1}, Lcom/android/mms/LogTag;->debugD(Ljava/lang/String;)V

    .line 3025
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessagesAndDraftLoaded:Z

    .line 3026
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    cmp-long v1, v4, v12

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v4

    cmp-long v1, v4, v12

    if-nez v1, :cond_4

    .line 3027
    :cond_3
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    .line 3028
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v1}, Lcom/android/mms/data/WorkingMessage;->setConversation(Lcom/android/mms/data/Conversation;)V

    .line 3029
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadIdIfRunning()V

    .line 3030
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    .line 3031
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v0, :cond_4

    .line 3032
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0, v10}, Lcom/android/mms/ui/MessageListAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 3033
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->cancelBackgroundLoading()V

    .line 3036
    :cond_4
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->saveDraft(Z)V

    .line 3037
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->resetEditorText()V

    .line 3038
    invoke-virtual {p0, v10, v6, v7}, Lcom/android/mms/ui/ComposeMessageActivity;->initialize(Landroid/os/Bundle;J)V

    .line 3040
    :cond_5
    invoke-direct {p0, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->loadMessagesAndDraft(I)V

    .line 3041
    return-void

    .line 2990
    :cond_6
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v8

    cmp-long v0, v8, v12

    if-nez v0, :cond_7

    .line 2994
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    if-eqz v0, :cond_7

    .line 2995
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->syncWorkingRecipients()V

    .line 3007
    :cond_7
    invoke-static {p0, v1, v2}, Lcom/android/mms/data/Conversation;->get(Landroid/content/Context;Landroid/net/Uri;Z)Lcom/android/mms/data/Conversation;

    move-result-object v0

    goto/16 :goto_1

    :cond_8
    move v1, v2

    .line 3019
    goto :goto_2
.end method

.method public onOptionMenuClick(I)V
    .locals 5

    .prologue
    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, p1}, Lcom/android/mms/transaction/FlipMute;->onMenuClick(Landroid/app/Activity;I)Z

    move-result v0

    if-eqz v0, :flip_not_mute

    return-void

    :flip_not_mute
    const/4 v4, 0x0

    const/4 v3, 0x1

    const/4 v2, 0x0

    .line 10045
    packed-switch p1, :pswitch_data_0

    .line 10155
    :cond_0
    :goto_0
    :pswitch_0
    return-void

    .line 10048
    :pswitch_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showEmptyTextError()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 10054
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->isAirplaneModeOnWithoutIms(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 10055
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showAirplaneModeDialog()V

    goto :goto_0

    .line 10058
    :cond_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->toSendWhenInvalidSim()V

    .line 10062
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 10063
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    goto :goto_0

    .line 10068
    :pswitch_2
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->launchMultipleGroupPicker()V

    goto :goto_0

    .line 10073
    :pswitch_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->launchMultiplePhonePicker()V

    goto :goto_0

    .line 10076
    :pswitch_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 10077
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 10078
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 10080
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 10082
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 10083
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 10088
    :pswitch_5
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 10089
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->finish()V

    goto :goto_0

    .line 10097
    :pswitch_6
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->createListDialogOptions()V

    goto :goto_0

    .line 10101
    :pswitch_7
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->showMessageReport(Lcom/android/mms/ui/MessageItem;)V

    goto :goto_0

    .line 10105
    :pswitch_8
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->viewAttachment()V

    goto :goto_0

    .line 10108
    :pswitch_9
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    .line 10109
    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageItem;->isMms()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->isAllowForwardMessage(Lcom/android/mms/ui/MessageItem;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_4

    .line 10110
    const v0, 0x7f0a0211

    invoke-static {p0, v0, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_0

    .line 10114
    :cond_4
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->forwardMessage()V

    goto/16 :goto_0

    .line 10117
    :pswitch_a
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->removeAttachment()V

    goto/16 :goto_0

    .line 10120
    :pswitch_b
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->resendMessage(Lcom/android/mms/ui/MessageItem;)V

    goto/16 :goto_0

    .line 10123
    :pswitch_c
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    if-eqz v0, :cond_0

    .line 10124
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$DeleteMessageListener;

    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$DeleteMessageListener;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/ui/MessageItem;)V

    .line 10127
    const-string/jumbo v0, "dialog_remove"

    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    invoke-direct {p0, v0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->alertDialog(Ljava/lang/String;Lcom/android/mms/ui/MessageItem;Ljava/lang/Runnable;)V

    goto/16 :goto_0

    .line 10132
    :pswitch_d
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->viewAttachment()V

    goto/16 :goto_0

    .line 10136
    :pswitch_e
    invoke-direct {p0, v3}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 10137
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1, v3}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 10138
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    .line 10139
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto/16 :goto_0

    .line 10142
    :pswitch_f
    invoke-direct {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 10143
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, v2, v3}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 10144
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto/16 :goto_0

    .line 10148
    :pswitch_10
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->saveAttachment()V

    goto/16 :goto_0

    .line 10152
    :pswitch_11
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/android/mms/ui/MessageUtils;->callContact(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 10045
    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_1
        :pswitch_4
        :pswitch_0
        :pswitch_5
        :pswitch_6
        :pswitch_7
        :pswitch_8
        :pswitch_9
        :pswitch_a
        :pswitch_b
        :pswitch_c
        :pswitch_d
        :pswitch_11
        :pswitch_e
        :pswitch_f
        :pswitch_10
        :pswitch_2
    .end packed-switch
.end method

.method public onOptionMenuDismiss()V
    .locals 0

    .prologue
    .line 10160
    return-void
.end method

.method public onOptionMenuShow()V
    .locals 0

    .prologue
    .line 10040
    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    .prologue
    const/4 v2, 0x0

    const/4 v4, 0x1

    .line 4367
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    .line 4455
    :cond_0
    :goto_0
    return v4

    .line 4369
    :sswitch_0
    invoke-direct {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->showSubjectEditor(Z)V

    .line 4370
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    const-string/jumbo v1, ""

    invoke-virtual {v0, v1, v4}, Lcom/android/mms/data/WorkingMessage;->setSubject(Ljava/lang/CharSequence;Z)V

    .line 4371
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateSendButtonState()V

    .line 4372
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    goto :goto_0

    .line 4375
    :sswitch_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->discard()V

    .line 4376
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->finish()V

    goto :goto_0

    .line 4379
    :sswitch_2
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4380
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded()V

    goto :goto_0

    .line 4384
    :sswitch_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4386
    invoke-static {v2}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    aget v0, v0, v2

    .line 4385
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded(I)V

    goto :goto_0

    .line 4391
    :sswitch_4
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4393
    invoke-static {v4}, Lcom/android/mmswrapper/SubscriptionManagerWrapper;->getSubId(I)[I

    move-result-object v0

    aget v0, v0, v2

    .line 4392
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmSendMessageIfNeeded(I)V

    goto :goto_0

    .line 4398
    :sswitch_5
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->onSearchRequested()Z

    goto :goto_0

    .line 4401
    :sswitch_6
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->confirmDeleteThread(J)V

    goto :goto_0

    .line 4405
    :sswitch_7
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$55;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$55;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->exitComposeMessageActivity(Ljava/lang/Runnable;)V

    goto :goto_0

    .line 4413
    :sswitch_8
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->dialRecipient()V

    goto :goto_0

    .line 4416
    :sswitch_9
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->videoCallRecipient()V

    goto :goto_0

    .line 4419
    :sswitch_a
    invoke-virtual {p0, v4}, Lcom/android/mms/ui/ComposeMessageActivity;->showDialog(I)V

    goto :goto_0

    .line 4423
    :sswitch_b
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/RecipientListActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 4424
    const-string/jumbo v1, "thread_id"

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 4425
    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 4430
    :sswitch_c
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v1

    .line 4431
    invoke-virtual {v1}, Lcom/android/mms/data/ContactList;->size()I

    move-result v0

    if-ne v0, v4, :cond_0

    invoke-virtual {v1, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->existsInDatabase()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 4432
    invoke-virtual {v1, v2}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 4433
    new-instance v1, Landroid/content/Intent;

    const-string/jumbo v2, "android.intent.action.VIEW"

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 4434
    const/high16 v0, 0x80000

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 4435
    invoke-virtual {p0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 4440
    :sswitch_d
    invoke-interface {p1}, Landroid/view/MenuItem;->getIntent()Landroid/content/Intent;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddContactIntent:Landroid/content/Intent;

    .line 4441
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddContactIntent:Landroid/content/Intent;

    const/16 v1, 0x6c

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_0

    .line 4444
    :sswitch_e
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/android/mms/ui/MessagingPreferenceActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 4445
    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->startActivityIfNeeded(Landroid/content/Intent;I)Z

    goto/16 :goto_0

    .line 4449
    :sswitch_f
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->dump()V

    .line 4450
    invoke-static {}, Lcom/android/mms/data/Conversation;->dump()V

    .line 4451
    invoke-static {p0}, Lcom/android/mms/LogTag;->dumpInternalTables(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 4367
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x1 -> :sswitch_6
        0x3 -> :sswitch_1
        0x4 -> :sswitch_2
        0x5 -> :sswitch_8
        0x6 -> :sswitch_7
        0x7 -> :sswitch_f
        0x9 -> :sswitch_3
        0xa -> :sswitch_4
        0xc -> :sswitch_c
        0x13 -> :sswitch_5
        0x1b -> :sswitch_d
        0x1f -> :sswitch_e
        0x20 -> :sswitch_b
        0x21 -> :sswitch_a
        0x25 -> :sswitch_9
        0x102002c -> :sswitch_7
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 3

    .prologue
    .line 3291
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 3297
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsActvityPause:Z

    .line 3298
    const-wide/16 v0, -0x2

    invoke-static {v0, v1}, Lcom/android/mms/transaction/MessagingNotification;->setCurrentlyDisplayedThreadId(J)V

    .line 3305
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->removeRecipientsListeners()V

    .line 3306
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3307
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->removeTextChangedListener(Landroid/text/TextWatcher;)V

    .line 3311
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

    if-eqz v0, :cond_1

    .line 3312
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAsyncDialog:Lcom/android/mms/ui/AsyncDialog;

    invoke-virtual {v0}, Lcom/android/mms/ui/AsyncDialog;->clearPendingProgressDialog()V

    .line 3317
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    if-eqz v0, :cond_4

    .line 3318
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->getLastVisiblePosition()I

    move-result v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-lt v0, v1, :cond_4

    .line 3319
    const v0, 0x7fffffff

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    .line 3320
    const-string/jumbo v0, "mmsjump"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onPause: mSavedScrollPosition Integer.MAX_VALUE "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3325
    :goto_0
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3326
    const-string/jumbo v0, "Mms"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onPause: mSavedScrollPosition="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 3329
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->markAsRead()V

    .line 3330
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRunning:Z

    .line 3332
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3333
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMMSAudioPlayer:Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;

    invoke-interface {v0}, Lcom/android/mms/ui/ComposeMessageActivity$IMMSAudioPlayer;->pause()V

    .line 3335
    :cond_3
    return-void

    .line 3322
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->getFirstVisiblePosition()I

    move-result v0

    iput v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    .line 3323
    const-string/jumbo v0, "mmsjump"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "onPause: mSavedScrollPosition getFirstVisiblePosition "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSavedScrollPosition:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public onPreMessageSent()V
    .locals 1

    .prologue
    .line 4167
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mResetMessageRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4168
    return-void
.end method

.method protected onPrepareDialog(ILandroid/app/Dialog;)V
    .locals 0

    .prologue
    .line 4469
    packed-switch p1, :pswitch_data_0

    .line 4474
    :goto_0
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->onPrepareDialog(ILandroid/app/Dialog;)V

    .line 4475
    return-void

    .line 4471
    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->removeDialog(I)V

    goto :goto_0

    .line 4469
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)Z
    .locals 9

    .prologue
    const/4 v8, 0x2

    const v7, 0x7f0a000d

    const v6, 0x1080050

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 4257
    invoke-super {p0, p1}, Landroid/app/Activity;->onPrepareOptionsMenu(Landroid/view/Menu;)Z

    .line 4259
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 4261
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mReplyMessageMode:Z

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_0

    .line 4264
    return v5

    .line 4267
    :cond_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mEnablePresence:Z

    if-eqz v0, :cond_1

    .line 4268
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4269
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/android/mms/data/ContactList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/mms/data/Contact;

    invoke-virtual {v0}, Lcom/android/mms/data/Contact;->getNumber()Ljava/lang/String;

    move-result-object v0

    .line 4270
    const/16 v1, 0x25

    invoke-interface {p1, v4, v1, v4, v7}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v1

    .line 4271
    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getVTCapability(Ljava/lang/String;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoCapable:Z

    .line 4272
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$54;

    invoke-direct {v3, p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity$54;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Ljava/lang/String;)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 4283
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mVideoCapable:Z

    if-eqz v0, :cond_7

    .line 4284
    const v0, 0x7f020060

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 4285
    invoke-interface {v1, v5}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    .line 4290
    :goto_0
    invoke-interface {v1, v8}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 4294
    :cond_1
    invoke-static {p0}, Lcom/android/mmswrapper/ConstantsWrapper;->getConfigVoiceCapable(Landroid/content/Context;)Z

    move-result v0

    .line 4295
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_2

    if-eqz v0, :cond_2

    .line 4296
    const/4 v0, 0x5

    invoke-interface {p1, v4, v0, v4, v7}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    .line 4297
    const v1, 0x7f020014

    .line 4296
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v7}, Landroid/view/MenuItem;->setTitle(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 4299
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v1

    if-nez v1, :cond_2

    .line 4301
    invoke-interface {v0, v8}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 4305
    :cond_2
    invoke-static {}, Lcom/android/mms/MmsConfig;->getMmsEnabled()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v0, :cond_3

    .line 4306
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->showAddAttachementButton()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4307
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAddAttachmentButton:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4310
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isPreparedForSending()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v0, :cond_4

    .line 4311
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mShowTwoButtons:Z

    if-eqz v0, :cond_8

    .line 4312
    const/16 v0, 0x9

    const v1, 0x7f0a0056

    invoke-interface {p1, v4, v0, v4, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v6}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 4314
    const/16 v0, 0xa

    const v1, 0x7f0a0057

    invoke-interface {p1, v4, v0, v4, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v6}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 4321
    :cond_4
    :goto_1
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/data/ContactList;->size()I

    move-result v0

    if-le v0, v5, :cond_5

    .line 4322
    const/16 v0, 0x20

    const v1, 0x7f0a014e

    invoke-interface {p1, v4, v0, v4, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    .line 4325
    :cond_5
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    if-lez v0, :cond_9

    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v0, :cond_9

    .line 4329
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCursor()Landroid/database/Cursor;

    move-result-object v0

    .line 4330
    if-eqz v0, :cond_6

    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v0

    if-lez v0, :cond_6

    .line 4331
    const v0, 0x7f0a0025

    invoke-interface {p1, v4, v5, v4, v0}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    .line 4332
    const v1, 0x108003c

    .line 4331
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 4337
    :cond_6
    :goto_2
    invoke-direct {p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity;->buildAddAddressToContactMenuItem(Landroid/view/Menu;)V

    .line 4342
    return v5

    .line 4287
    :cond_7
    const v0, 0x7f02005f

    invoke-interface {v1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 4288
    invoke-interface {v1, v4}, Landroid/view/MenuItem;->setEnabled(Z)Landroid/view/MenuItem;

    goto/16 :goto_0

    .line 4317
    :cond_8
    const/4 v0, 0x4

    const v1, 0x7f0a0055

    invoke-interface {p1, v4, v0, v4, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v6}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_1

    .line 4334
    :cond_9
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eqz v0, :cond_6

    .line 4335
    const/4 v0, 0x3

    const v1, 0x7f0a004f

    invoke-interface {p1, v4, v0, v4, v1}, Landroid/view/Menu;->add(IIII)Landroid/view/MenuItem;

    move-result-object v0

    const v1, 0x108003c

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_2
.end method

.method public onProtocolChanged(Z)V
    .locals 1

    .prologue
    .line 4083
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$50;

    invoke-direct {v0, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$50;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Z)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 4113
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 2

    .prologue
    .line 9434
    const/16 v0, 0x7e0

    if-ne p1, v0, :cond_0

    .line 9435
    invoke-static {}, Lcom/android/mms/ui/MessageUtils;->hasStoragePermission()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9441
    :cond_0
    :goto_0
    return-void

    .line 9438
    :cond_1
    const v0, 0x7f0a0255

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0
.end method

.method protected onRestart()V
    .locals 4

    .prologue
    const/4 v0, 0x0

    .line 3054
    invoke-super {p0}, Landroid/app/Activity;->onRestart()V

    .line 3056
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->isDiscarded()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3062
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v1}, Lcom/android/mms/data/WorkingMessage;->isWorthSaving()Z

    move-result v1

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mInAsyncAddAttathProcess:Z

    if-eqz v1, :cond_2

    .line 3066
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->unDiscard()V

    .line 3068
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->sanityCheckConversation()V

    .line 3086
    :cond_1
    :goto_0
    return-void

    .line 3069
    :cond_2
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->recipientCount()I

    move-result v1

    if-lez v1, :cond_1

    .line 3072
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    .line 3073
    if-eqz v1, :cond_3

    .line 3074
    const-string/jumbo v2, "isFromAnswerCall"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    .line 3079
    :cond_3
    const-string/jumbo v1, "Mms"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v3, "onRestart isFromAnswerCall = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3080
    if-nez v0, :cond_1

    .line 3081
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->goToConversationList()V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 4

    .prologue
    .line 3239
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 3246
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 3248
    const-string/jumbo v0, "Mms"

    const-string/jumbo v1, "onResume update menubar"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3249
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    sput-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    .line 3250
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateMenuBar()V

    .line 3254
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsPickingContact:Z

    .line 3255
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->addRecipientsListeners()V

    .line 3256
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setSendButtonImage()V

    .line 3257
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3258
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/RecipientsEditor;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 3261
    :cond_1
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "update title, mConversation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 3268
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageListItemHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$41;

    invoke-direct {v1, p0}, Lcom/android/mms/ui/ComposeMessageActivity$41;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    .line 3275
    const-wide/16 v2, 0x64

    .line 3268
    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 3277
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRunning:Z

    .line 3278
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateThreadIdIfRunning()V

    .line 3279
    invoke-static {p0}, Lcom/android/mms/ui/MessageUtils;->isAirplaneModeOn(Landroid/content/Context;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsAirplaneModeOn:Z

    .line 3281
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08002a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3282
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setBackgroundWallpaper()V

    .line 3283
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->setTextFontsize()V

    .line 3285
    :cond_3
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver()V

    .line 3286
    const-string/jumbo v0, "mmstime"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, " end composemessage onResume() time is "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3287
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .prologue
    .line 3223
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 3225
    const-string/jumbo v0, "recipients"

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/data/ContactList;->serialize()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 3227
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0, p1}, Lcom/android/mms/data/WorkingMessage;->writeStateToBundle(Landroid/os/Bundle;)V

    .line 3229
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    if-eqz v0, :cond_0

    .line 3230
    const-string/jumbo v0, "exit_on_sent"

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSendDiscreetMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3232
    :cond_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    if-eqz v0, :cond_1

    .line 3233
    const-string/jumbo v0, "forwarded_message"

    iget-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mForwardMessageMode:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 3235
    :cond_1
    return-void
.end method

.method public onShouldShowDialog(Ljava/lang/String;)V
    .locals 10

    .prologue
    const/4 v9, 0x0

    const/4 v8, -0x1

    const/4 v7, -0x2

    const/4 v6, 0x0

    .line 1177
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1178
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    .line 1179
    const v2, 0x7f040002

    invoke-virtual {v0, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 1180
    const v0, 0x7f0f0007

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    .line 1181
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0a0127

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1182
    const v0, 0x7f0f0008

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TctDialogMessage;

    .line 1183
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object p1, v4, v6

    const v5, 0x7f0a0128

    invoke-virtual {v3, v5, v4}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TctDialogMessage;->setText(Ljava/lang/CharSequence;)V

    .line 1185
    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v8, v7}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    .line 1189
    new-instance v3, Lcom/android/mms/ui/ComposeMessageActivity$28;

    invoke-direct {v3, p0}, Lcom/android/mms/ui/ComposeMessageActivity$28;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)Landroid/app/AlertDialog$Builder;

    .line 1210
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    iput-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    .line 1212
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    const/16 v3, 0xe

    invoke-virtual {v1, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1213
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    .line 1215
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v1, v2, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1216
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0, p0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1217
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/android/internal/policy/DecorView;

    invoke-virtual {v0}, Lcom/android/internal/policy/DecorView;->getMenuBar()Landroid/widget/MenuBar;

    move-result-object v0

    .line 1218
    const v1, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v9}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v6, v1, v6, v9}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 1220
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    .line 1221
    invoke-virtual {v0, v8, v7}, Landroid/view/Window;->setLayout(II)V

    .line 1224
    const/16 v1, 0x50

    invoke-virtual {v0, v1}, Landroid/view/Window;->setGravity(I)V

    .line 1225
    const v1, 0x106000d

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    .line 1226
    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1227
    return-void
.end method

.method protected onStart()V
    .locals 7

    .prologue
    const/16 v0, 0x14

    const/4 v6, 0x0

    .line 3090
    invoke-super {p0}, Landroid/app/Activity;->onStart()V

    .line 3091
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string/jumbo v2, "mmsrecipientchip"

    const/4 v3, 0x1

    # Flip Messages: mmsrecipientchip is a system-only setting

    .line 3092
    invoke-static {p0}, Lcom/android/mms/MmsConfig;->isSmsEnabled(Landroid/content/Context;)Z

    move-result v1

    .line 3093
    iget-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    if-eq v1, v2, :cond_0

    .line 3094
    iput-boolean v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsSmsEnabled:Z

    .line 3095
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->invalidateOptionsMenu()V

    .line 3098
    :cond_0
    iput-boolean v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsActvityPause:Z

    .line 3100
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientsEditorVisible()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 3101
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsWatcher:Landroid/text/TextWatcher;

    invoke-virtual {v1, v2}, Lcom/android/mms/ui/RecipientsEditor;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 3105
    :cond_1
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHttpProgressReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHttpProgressFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3108
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getMediaStateFilter()Landroid/content/IntentFilter;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3110
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAirplaneModeBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAirplaneModeFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3111
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSimBroadcastReceiver:Landroid/content/BroadcastReceiver;

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSIMStatusChangeFilter:Landroid/content/IntentFilter;

    invoke-virtual {p0, v1, v2}, Lcom/android/mms/ui/ComposeMessageActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 3119
    invoke-static {}, Lcom/android/mms/util/DraftCache;->getInstance()Lcom/android/mms/util/DraftCache;

    move-result-object v1

    iget-object v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v2}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Lcom/android/mms/util/DraftCache;->hasDraft(J)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 3130
    :cond_2
    :goto_0
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 3133
    iput-boolean v6, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessagesAndDraftLoaded:Z

    .line 3135
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 3136
    if-eqz v0, :cond_3

    .line 3137
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setTextKeepState(Ljava/lang/CharSequence;)V

    .line 3159
    :cond_3
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWorkingMessage:Lcom/android/mms/data/WorkingMessage;

    invoke-virtual {v0}, Lcom/android/mms/data/WorkingMessage;->syncWorkingRecipients()V

    .line 3161
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3162
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "update title, mConversation="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 3165
    :cond_4
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0}, Lcom/android/mms/data/Conversation;->getRecipients()Lcom/android/mms/data/ContactList;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->updateTitle(Lcom/android/mms/data/ContactList;)V

    .line 3168
    return-void

    .line 3121
    :cond_5
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v1}, Lcom/android/mms/data/Conversation;->getThreadId()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-lez v1, :cond_2

    .line 3127
    const/16 v0, 0x12

    goto :goto_0
.end method

.method protected onStop()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 3355
    invoke-super {p0}, Landroid/app/Activity;->onStop()V

    .line 3356
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    const-string/jumbo v1, "mmsrecipientchip"

    # Flip Messages: mmsrecipientchip is a system-only setting

    .line 3358
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mBackgroundQueryHandler:Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;

    const/16 v1, 0x2537

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity$BackgroundQueryHandler;->cancelOperation(I)V

    .line 3361
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mConversation:Lcom/android/mms/data/Conversation;

    invoke-virtual {v0, v2}, Lcom/android/mms/data/Conversation;->blockMarkAsRead(Z)V

    .line 3368
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    .line 3374
    const-string/jumbo v0, "Mms"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3375
    const-string/jumbo v0, "save draft"

    invoke-static {v0}, Lcom/android/mms/ui/ComposeMessageActivity;->log(Ljava/lang/String;)V

    .line 3377
    :cond_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isAvoidingSavingDraft:Z

    if-nez v0, :cond_1

    .line 3379
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->saveDraft(Z)V

    .line 3384
    iput-boolean v2, p0, Lcom/android/mms/ui/ComposeMessageActivity;->isAvoidingSavingDraft:Z

    .line 3388
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHttpProgressReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3389
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMediaStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3390
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAirplaneModeBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3391
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSimBroadcastReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 3393
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 3394
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mAttachmentSelector:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3397
    :cond_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    if-eqz v0, :cond_3

    .line 3399
    :try_start_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mHomeWatcherReceiver:Lcom/android/mms/ui/ComposeMessageActivity$HomeWatcherReceiver;

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 3406
    :cond_3
    :goto_0
    return-void

    .line 3401
    :catch_0
    move-exception v0

    .line 3402
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method public onUpdate(Lcom/android/mms/data/Contact;)V
    .locals 2

    .prologue
    .line 8171
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMessageListItemHandler:Landroid/os/Handler;

    new-instance v1, Lcom/android/mms/ui/ComposeMessageActivity$91;

    invoke-direct {v1, p0, p1}, Lcom/android/mms/ui/ComposeMessageActivity$91;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;Lcom/android/mms/data/Contact;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 8192
    return-void
.end method

.method public onZoomWithScale(F)V
    .locals 2

    .prologue
    .line 2770
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    if-eqz v0, :cond_0

    .line 2771
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/android/mms/ui/MessageListView;->handleZoomWithScale(FZ)V

    .line 2773
    :cond_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_1

    .line 2774
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    const/4 v1, 0x1

    invoke-static {p0, v0, p1, v1}, Lcom/android/mms/ui/zoom/ZoomMessageListItem;->zoomViewByScale(Landroid/content/Context;Landroid/widget/TextView;FZ)V

    .line 2776
    :cond_1
    return-void
.end method

.method public removeAttachment()V
    .locals 1

    .prologue
    .line 9703
    new-instance v0, Lcom/android/mms/ui/ComposeMessageActivity$96;

    invoke-direct {v0, p0}, Lcom/android/mms/ui/ComposeMessageActivity$96;-><init>(Lcom/android/mms/ui/ComposeMessageActivity;)V

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 9728
    return-void
.end method

.method public saveAttachment()V
    .locals 2

    .prologue
    const/4 v1, 0x0

    .line 8880
    :try_start_0
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 8884
    :goto_0
    if-eqz v0, :cond_0

    .line 8885
    iget-wide v0, v0, Lcom/android/mms/ui/MessageItem;->mMsgId:J

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->saveAttachment(J)V

    .line 8887
    :cond_0
    return-void

    .line 8881
    :catch_0
    move-exception v0

    .line 8882
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    move-object v0, v1

    goto :goto_0
.end method

.method public scrollToLastItem(I)V
    .locals 1

    .prologue
    .line 7855
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    .line 7856
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, p1}, Lcom/android/mms/ui/MessageListView;->setSelection(I)V

    .line 7858
    :cond_0
    return-void
.end method

.method public setScrollToEnd(I)V
    .locals 2

    .prologue
    .line 7847
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListAdapter;->getCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_0

    .line 7848
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0, p1}, Lcom/android/mms/ui/MessageListView;->setSelection(I)V

    .line 7849
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListAdapter:Lcom/android/mms/ui/MessageListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/android/mms/ui/MessageListAdapter;->setOnImageLoaded(Lcom/android/mms/ui/MessageListAdapter$OnImageLoaded;)V

    .line 7851
    :cond_0
    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .locals 2

    .prologue
    .line 1139
    if-ltz p2, :cond_0

    .line 1140
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mWaitingForSubActivity:Z

    .line 1145
    :cond_0
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsKeyboardOpen:Z

    if-eqz v0, :cond_1

    const-string/jumbo v0, "android.provider.action.QUICK_CONTACT"

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    if-eqz v0, :cond_1

    .line 1146
    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->hideKeyboard()V

    .line 1149
    :cond_1
    invoke-super {p0, p1, p2}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1150
    return-void
.end method

.method undeliveredMessageDialog(J)V
    .locals 5

    .prologue
    const/4 v3, 0x1

    .line 6993
    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-ltz v0, :cond_0

    .line 6994
    new-array v0, v3, [Ljava/lang/Object;

    .line 6995
    invoke-static {p0, p1, p2}, Lcom/android/mms/ui/MessageUtils;->formatTimeStampString(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    aput-object v1, v0, v2

    .line 6994
    const v1, 0x7f0a0023

    invoke-virtual {p0, v1, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 7001
    :goto_0
    invoke-static {p0, v0, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 7002
    return-void

    .line 6998
    :cond_0
    const v0, 0x7f0a0024

    invoke-virtual {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public updateMenuBar()V
    .locals 7

    .prologue
    const/4 v6, 0x5

    const/4 v2, 0x2

    const/4 v3, 0x0

    const v5, 0x7f0a026b

    const/4 v4, 0x0

    .line 9874
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsChooseDialogShow:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseVideoDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseImageDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_1

    .line 9875
    :cond_0
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0a0269

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v1

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v4}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v4, v1, v4, v4}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 9876
    return-void

    .line 9874
    :cond_1
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->ChooseAttachDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->SaveDraftDialog:Landroid/app/AlertDialog;

    if-nez v0, :cond_0

    .line 9877
    :cond_2
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mIsRemoveDialogShow:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialog:Landroid/app/AlertDialog;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    if-eqz v0, :cond_3

    .line 9878
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mRemoveDialogMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {v0}, Landroid/widget/MenuBar;->refreshMenuBar()V

    .line 9879
    return-void

    .line 9880
    :cond_3
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mDiscardDialog:Z

    if-eqz v0, :cond_4

    .line 9881
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a009a

    const v2, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v4}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 9882
    return-void

    .line 9883
    :cond_4
    iget-boolean v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mErrorDiscardDialog:Z

    if-eqz v0, :cond_5

    .line 9884
    sget-object v0, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    const v1, 0x7f0a0099

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v4}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v0, v3, v1, v3, v4}, Landroid/widget/MenuBar;->updateMenuBar(IIILjava/util/List;)V

    .line 9885
    return-void

    .line 9889
    :cond_5
    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->canSending()Z

    move-result v0

    if-eqz v0, :cond_11

    .line 9890
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 9891
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9892
    new-instance v1, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0266

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9893
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0267

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9894
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 9952
    :cond_6
    :goto_0
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MessageListView;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 9953
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9954
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a00e1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9955
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0026

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9956
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a028b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9957
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    if-eqz v1, :cond_8

    .line 9959
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->actionType()I

    move-result v1

    const/16 v2, 0xd

    if-eq v1, v2, :cond_7

    .line 9960
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x10

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0148

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9963
    :cond_7
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->actionType()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    .line 9978
    :goto_1
    :pswitch_0
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    .line 9979
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageItem;->isFailedMessage()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageItem;->isOutgoingMessage()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 9980
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0028

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9985
    :cond_8
    sget-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    if-nez v1, :cond_9

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_9

    .line 9986
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9989
    :cond_9
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    if-eqz v1, :cond_17

    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->canShowingMore()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 9990
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0052

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    .line 10013
    :cond_a
    :goto_2
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->hasFocus()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 10014
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->setMenubar()V

    .line 10017
    :cond_b
    return-void

    .line 9895
    :cond_c
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_10

    .line 9896
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9897
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9899
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0273

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9900
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9901
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_d

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_e

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_e

    .line 9902
    :cond_d
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a004e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9904
    :cond_e
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9906
    sget-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    if-nez v1, :cond_f

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_f

    .line 9907
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9911
    :cond_f
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 9913
    :cond_10
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 9914
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9915
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9916
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9917
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a02b4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9918
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a026c

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 9923
    :cond_11
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mRecipientsEditor:Lcom/android/mms/ui/RecipientsEditor;

    invoke-virtual {v0}, Lcom/android/mms/ui/RecipientsEditor;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_12

    .line 9924
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9925
    new-instance v1, Landroid/util/Pair;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0266

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9926
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x11

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0267

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9927
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 9928
    :cond_12
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_16

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_16

    .line 9930
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9931
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9933
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0273

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9934
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9935
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_13

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectText:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_14

    .line 9936
    :cond_13
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xe

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a004e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9939
    :cond_14
    sget-boolean v1, Lcom/android/mms/ui/ComposeMessageActivity;->mIsNewMessageUi:Z

    if-nez v1, :cond_15

    invoke-direct {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->isRecipientCallable()Z

    move-result v1

    if-eqz v1, :cond_15

    .line 9940
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xd

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a000d

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9943
    :cond_15
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 9944
    :cond_16
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mSubjectTextEditor:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 9945
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 9946
    new-instance v1, Landroid/util/Pair;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a026e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9947
    new-instance v1, Landroid/util/Pair;

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0261

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9948
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xf

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a02b4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 9949
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_0

    .line 9965
    :pswitch_1
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0052

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 9968
    :pswitch_2
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x7

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0052

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 9971
    :pswitch_3
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a009c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 9974
    :pswitch_4
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xc

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a009c

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 9992
    :cond_17
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    if-eqz v1, :cond_19

    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    iget v1, v1, Lcom/android/mms/ui/MessageItem;->mMessageType:I

    const/16 v2, 0x82

    if-ne v1, v2, :cond_19

    .line 9994
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0x8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a0026

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 9995
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageItem;->getMmsDownloadStatus()I

    move-result v1

    .line 9996
    const/16 v2, 0x83

    .line 9995
    if-eq v1, v2, :cond_18

    .line 9997
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageItem;->getMmsDownloadStatus()I

    move-result v1

    .line 9998
    const/16 v2, 0x81

    .line 9997
    if-eq v1, v2, :cond_18

    .line 9999
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0a0249

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v2, v3, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_2

    .line 10001
    :cond_18
    new-instance v1, Landroid/util/Pair;

    const/16 v2, 0xb

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a00e1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 10002
    new-instance v1, Landroid/util/Pair;

    const/4 v2, 0x6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v3, 0x7f0a028b

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 10003
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_2

    .line 10008
    :cond_19
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mMenuBar:Landroid/widget/MenuBar;

    invoke-virtual {p0}, Lcom/android/mms/ui/ComposeMessageActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    # Flip Messages: Mute / Unmute conversation
    invoke-static {p0, v0}, Lcom/android/mms/transaction/FlipMute;->addMenuEntry(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {v1, v4, v4, v2, v0}, Landroid/widget/MenuBar;->updateMenuBar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    goto/16 :goto_2

    .line 9963
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public viewAttachment()V
    .locals 5

    .prologue
    const/4 v0, 0x0

    const/4 v4, 0x0

    .line 9546
    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9548
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMsgListView:Lcom/android/mms/ui/MessageListView;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListView;->isFocused()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 9549
    sget-object v1, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v1}, Lcom/android/mms/ui/MessageListItem;->getMessageItem()Lcom/android/mms/ui/MessageItem;

    move-result-object v1

    .line 9550
    iget-object v2, v1, Lcom/android/mms/ui/MessageItem;->mType:Ljava/lang/String;

    const-string/jumbo v3, "mms"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 9551
    sget-object v2, Lcom/android/mms/ui/ComposeMessageActivity;->mSelectedMsgItem:Lcom/android/mms/ui/MessageListItem;

    invoke-virtual {v2}, Lcom/android/mms/ui/MessageListItem;->actionType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    .line 9576
    :cond_0
    :goto_0
    :pswitch_0
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    if-eqz v1, :cond_1

    .line 9577
    const-string/jumbo v1, "image"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 9579
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    const-string/jumbo v1, "image/*"

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->previewAttach(Landroid/net/Uri;Ljava/lang/String;)V

    .line 9595
    :cond_1
    :goto_1
    return-void

    .line 9553
    :pswitch_1
    iget-object v0, v1, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v4}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getImage()Lcom/android/mms/model/ImageModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/ImageModel;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9554
    const-string/jumbo v0, "image"

    goto :goto_0

    .line 9557
    :pswitch_2
    iget-object v0, v1, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v4}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVcard()Lcom/android/mms/model/VcardModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VcardModel;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9558
    const-string/jumbo v0, "vcard"

    goto :goto_0

    .line 9561
    :pswitch_3
    iget-object v0, v1, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v4}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getVideo()Lcom/android/mms/model/VideoModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/VideoModel;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9562
    const-string/jumbo v0, "video"

    goto :goto_0

    .line 9565
    :pswitch_4
    iget-object v0, v1, Lcom/android/mms/ui/MessageItem;->mSlideshow:Lcom/android/mms/model/SlideshowModel;

    invoke-virtual {v0, v4}, Lcom/android/mms/model/SlideshowModel;->get(I)Lcom/android/mms/model/SlideModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/SlideModel;->getAudio()Lcom/android/mms/model/AudioModel;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/mms/model/AudioModel;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9566
    const-string/jumbo v0, "audio"

    goto :goto_0

    .line 9571
    :cond_2
    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v1}, Lcom/android/mms/ui/MoretAtachmentView;->isGetFocused()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 9572
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->getUri()Landroid/net/Uri;

    move-result-object v0

    iput-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    .line 9573
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mMoreAttachemntView:Lcom/android/mms/ui/MoretAtachmentView;

    invoke-virtual {v0}, Lcom/android/mms/ui/MoretAtachmentView;->getType()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 9577
    :cond_3
    const-string/jumbo v1, "vcard"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 9582
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    invoke-direct {p0, v0}, Lcom/android/mms/ui/ComposeMessageActivity;->previewVcard(Landroid/net/Uri;)V

    goto :goto_1

    .line 9577
    :cond_4
    const-string/jumbo v1, "video"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    .line 9585
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    const-string/jumbo v1, "video/*"

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->previewAttach(Landroid/net/Uri;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 9577
    :cond_5
    const-string/jumbo v1, "audio"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 9588
    iget-object v0, p0, Lcom/android/mms/ui/ComposeMessageActivity;->mTempMmsUri:Landroid/net/Uri;

    const-string/jumbo v1, "audio/*"

    invoke-direct {p0, v0, v1}, Lcom/android/mms/ui/ComposeMessageActivity;->previewAttach(Landroid/net/Uri;Ljava/lang/String;)V

    goto/16 :goto_1

    .line 9551
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_3
        :pswitch_4
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
