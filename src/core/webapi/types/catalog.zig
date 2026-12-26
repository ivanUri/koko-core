// Koko generated WebIDL structural declaration; status: STRUCTURAL; do not hand-edit.
// Non-runtime structural catalog. It never installs JavaScript globals.
const structural = @import("Structural.zig");
const Definition0 = @import("./dom/callback-interface/EventListener-8cf1fd371376.zig");
const Definition1 = @import("./dom/callback-interface/NodeFilter-d59cc602c48d.zig");
const Definition2 = @import("./dom/callback-interface/XPathNSResolver-2ef3955ba22c.zig");
const Definition3 = @import("./webextensions/callback/AlarmListener-0330a83fbce5.zig");
const Definition4 = @import("./css-animation-worklet/callback/AnimatorInstanceConstructor-3bf9faff0819.zig");
const Definition5 = @import("./webcodecs/callback/AudioDataOutputCallback-b5482e122118.zig");
const Definition6 = @import("./webaudio/callback/AudioWorkletProcessCallback-d8be91258805.zig");
const Definition7 = @import("./webaudio/callback/AudioWorkletProcessorConstructor-5df574d210da.zig");
const Definition8 = @import("./html/callback/BlobCallback-a78441820466.zig");
const Definition9 = @import("./observable/callback/CatchCallback-1cfe86472a92.zig");
const Definition10 = @import("./trusted-types/callback/CreateHTMLCallback-997b70eb1e2f.zig");
const Definition11 = @import("./writing-assistance-apis/callback/CreateMonitorCallback-284865d5572b.zig");
const Definition12 = @import("./trusted-types/callback/CreateParserOptionsCallback-7cbd44042591.zig");
const Definition13 = @import("./trusted-types/callback/CreateScriptCallback-d39d86e21460.zig");
const Definition14 = @import("./trusted-types/callback/CreateScriptURLCallback-ec184a8d38cc.zig");
const Definition15 = @import("./html/callback/CustomElementConstructor-070b99996294.zig");
const Definition16 = @import("./webaudio/callback/DecodeErrorCallback-a855726e36f2.zig");
const Definition17 = @import("./webaudio/callback/DecodeSuccessCallback-28f5dbf9c4dc.zig");
const Definition18 = @import("./web-animations-2/callback/EffectCallback-3d92ff5e7865.zig");
const Definition19 = @import("./webcodecs/callback/EncodedAudioChunkOutputCallback-7b33d393f4a3.zig");
const Definition20 = @import("./webcodecs/callback/EncodedVideoChunkOutputCallback-98498dcab21f.zig");
const Definition21 = @import("./entries-api/callback/ErrorCallback-017a06f34c52.zig");
const Definition22 = @import("./html/callback/EventHandlerNonNull-0f2fd2ef732e.zig");
const Definition23 = @import("./entries-api/callback/FileCallback-a866f7ab6655.zig");
const Definition24 = @import("./entries-api/callback/FileSystemEntriesCallback-4bfe3b938ab1.zig");
const Definition25 = @import("./entries-api/callback/FileSystemEntryCallback-c6dbcefa6d13.zig");
const Definition26 = @import("./html/callback/FrameRequestCallback-a5debfb3b0ff.zig");
const Definition27 = @import("./webidl/callback/Function-ef689b3a2db3.zig");
const Definition28 = @import("./html/callback/FunctionStringCallback-c4c537590806.zig");
const Definition29 = @import("./webrtc-identity/callback/GenerateAssertionCallback-05ff92ef430c.zig");
const Definition30 = @import("./requestidlecallback/callback/IdleRequestCallback-612928a7bc41.zig");
const Definition31 = @import("./intersection-observer/callback/IntersectionObserverCallback-74a20775b290.zig");
const Definition32 = @import("./web-app-launch/callback/LaunchConsumer-d7807add08ca.zig");
const Definition33 = @import("./json-ld-api/callback/LoadDocumentCallback-c2b836e84229.zig");
const Definition34 = @import("./web-locks/callback/LockGrantedCallback-a86bda12c550.zig");
const Definition35 = @import("./observable/callback/Mapper-44d93c9cdb74.zig");
const Definition36 = @import("./mediasession/callback/MediaSessionActionHandler-3595e2bf5df4.zig");
const Definition37 = @import("./dom/callback/MutationCallback-c7b1b6a3aeb5.zig");
const Definition38 = @import("./html/callback/NavigationInterceptHandler-79dff2910ca8.zig");
const Definition39 = @import("./html/callback/NavigationPrecommitHandler-39e17592305e.zig");
const Definition40 = @import("./notifications/callback/NotificationPermissionCallback-75892bd4bd11.zig");
const Definition41 = @import("./observable/callback/ObservableInspectorAbortHandler-e975520c3dff.zig");
const Definition42 = @import("./observable/callback/ObservableSubscriptionCallback-9a66e09b85f2.zig");
const Definition43 = @import("./html/callback/OnBeforeUnloadEventHandlerNonNull-af8789dd83b1.zig");
const Definition44 = @import("./html/callback/OnErrorEventHandlerNonNull-82bd54f822ae.zig");
const Definition45 = @import("./performance-timeline/callback/PerformanceObserverCallback-76b851188651.zig");
const Definition46 = @import("./geolocation/callback/PositionCallback-eace2d9882a6.zig");
const Definition47 = @import("./geolocation/callback/PositionErrorCallback-1b492b5fb8ec.zig");
const Definition48 = @import("./observable/callback/Predicate-5978520f4c79.zig");
const Definition49 = @import("./compute-pressure/callback/PressureUpdateCallback-eb2ebaf11197.zig");
const Definition50 = @import("./streams/callback/QueuingStrategySize-9a5bded0b276.zig");
const Definition51 = @import("./observable/callback/Reducer-20c9f9f1bf1c.zig");
const Definition52 = @import("./autofill-event/callback/RefillCallback-36dbe89f3861.zig");
const Definition53 = @import("./remote-playback/callback/RemotePlaybackAvailabilityCallback-6922cc23026c.zig");
const Definition54 = @import("./reporting/callback/ReportingObserverCallback-c4eafe08c52c.zig");
const Definition55 = @import("./resize-observer/callback/ResizeObserverCallback-96fab38c4fec.zig");
const Definition56 = @import("./webrtc/callback/RTCPeerConnectionErrorCallback-edf9ccbbe580.zig");
const Definition57 = @import("./webrtc/callback/RTCSessionDescriptionCallback-e5f3ffde08ca.zig");
const Definition58 = @import("./scheduling-apis/callback/SchedulerPostTaskCallback-867ca4b9cdac.zig");
const Definition59 = @import("./web-smart-card/callback/SmartCardTransactionCallback-eec72be7a791.zig");
const Definition60 = @import("./observable/callback/SubscribeCallback-dc3a53687961.zig");
const Definition61 = @import("./webmcp/callback/ToolExecuteCallback-eaf5cf493826.zig");
const Definition62 = @import("./streams/callback/TransformerCancelCallback-f60554c97649.zig");
const Definition63 = @import("./streams/callback/TransformerFlushCallback-ddc08282db48.zig");
const Definition64 = @import("./streams/callback/TransformerStartCallback-855469c159f4.zig");
const Definition65 = @import("./streams/callback/TransformerTransformCallback-3a598024b6e8.zig");
const Definition66 = @import("./streams/callback/UnderlyingSinkAbortCallback-83fd39af7ad4.zig");
const Definition67 = @import("./streams/callback/UnderlyingSinkCloseCallback-dbb17a2a8dd7.zig");
const Definition68 = @import("./streams/callback/UnderlyingSinkStartCallback-8588f08b003a.zig");
const Definition69 = @import("./streams/callback/UnderlyingSinkWriteCallback-aa81a1755d0a.zig");
const Definition70 = @import("./streams/callback/UnderlyingSourceCancelCallback-23a1a1c2c0fd.zig");
const Definition71 = @import("./streams/callback/UnderlyingSourcePullCallback-7d0ccbafe812.zig");
const Definition72 = @import("./streams/callback/UnderlyingSourceStartCallback-eaf79073f75b.zig");
const Definition73 = @import("./webrtc-identity/callback/ValidateAssertionCallback-c6e242bd8b5a.zig");
const Definition74 = @import("./webcodecs/callback/VideoFrameOutputCallback-dfe2468ede2b.zig");
const Definition75 = @import("./video-rvfc/callback/VideoFrameRequestCallback-44ef3e94beb9.zig");
const Definition76 = @import("./css-view-transitions/callback/ViewTransitionUpdateCallback-42d6e11a76d1.zig");
const Definition77 = @import("./observable/callback/Visitor-c7f788b88408.zig");
const Definition78 = @import("./webidl/callback/VoidFunction-8a34f3d11dfc.zig");
const Definition79 = @import("./webcodecs/callback/WebCodecsErrorCallback-883e1adfbc25.zig");
const Definition80 = @import("./webxr/callback/XRFrameRequestCallback-f6e10bb62a86.zig");
const Definition81 = @import("./webcodecs-aac-codec-registration/dictionary/AacEncoderConfig-601ba29a577e.zig");
const Definition82 = @import("./accelerometer/dictionary/AccelerometerSensorOptions-d6430eb1303e.zig");
const Definition83 = @import("./dom/dictionary/AddEventListenerOptions-9c302e64e620.zig");
const Definition84 = @import("./payment-request/dictionary/AddressErrors-95339f7319c3.zig");
const Definition85 = @import("./webcrypto-modern-algos/dictionary/AeadParams-7c230616e335.zig");
const Definition86 = @import("./webcrypto/dictionary/AesCbcParams-96fd58149c82.zig");
const Definition87 = @import("./webcrypto/dictionary/AesCtrParams-720e86a58453.zig");
const Definition88 = @import("./webcrypto/dictionary/AesDerivedKeyParams-9f9c6b098856.zig");
const Definition89 = @import("./webcrypto/dictionary/AesGcmParams-ca36c67ebf9a.zig");
const Definition90 = @import("./webcrypto/dictionary/AesKeyAlgorithm-9a1a44cb94f6.zig");
const Definition91 = @import("./webcrypto/dictionary/AesKeyGenParams-cbef9334f016.zig");
const Definition92 = @import("./webextensions/dictionary/Alarm-5bb9ff5a75b6.zig");
const Definition93 = @import("./webextensions/dictionary/AlarmCreateInfo-8b25d2f2fd97.zig");
const Definition94 = @import("./webcrypto/dictionary/Algorithm-0e55815ab49f.zig");
const Definition95 = @import("./webauthn/dictionary/AllAcceptedCredentialsOptions-78434683390c.zig");
const Definition96 = @import("./bluetooth/dictionary/AllowedBluetoothDevice-8b7ae61048a0.zig");
const Definition97 = @import("./usb/dictionary/AllowedUSBDevice-c5e7fe19699b.zig");
const Definition98 = @import("./webaudio/dictionary/AnalyserOptions-3061b1e62037.zig");
const Definition99 = @import("./css-animations/dictionary/AnimationEventInit-494e9822acaf.zig");
const Definition100 = @import("./web-animations-2/dictionary/AnimationPlaybackEventInit-ff8d3e50c66f.zig");
const Definition101 = @import("./animation-triggers/dictionary/AnimationTriggerOptions-19a374da9fab.zig");
const Definition102 = @import("./webcrypto-modern-algos/dictionary/Argon2Params-a4a43b820348.zig");
const Definition103 = @import("./wai-aria/dictionary/AriaNotificationOptions-f2288a415740.zig");
const Definition104 = @import("./html/dictionary/AssignedNodesOptions-18262176ad57.zig");
const Definition105 = @import("./attribution/dictionary/AttributionAggregationService-529cdd37d821.zig");
const Definition106 = @import("./attribution/dictionary/AttributionConversionOptions-dfe5bad9ae43.zig");
const Definition107 = @import("./attribution/dictionary/AttributionConversionResult-04f8d72f4b86.zig");
const Definition108 = @import("./attribution/dictionary/AttributionImpressionOptions-9129616e26a4.zig");
const Definition109 = @import("./attribution/dictionary/AttributionImpressionResult-d1b3e80dab75.zig");
const Definition110 = @import("./webaudio/dictionary/AudioBufferOptions-dca6ee1e9cd9.zig");
const Definition111 = @import("./webaudio/dictionary/AudioBufferSourceOptions-b78b157bf3a3.zig");
const Definition112 = @import("./media-capabilities/dictionary/AudioConfiguration-861a8f65b013.zig");
const Definition113 = @import("./webaudio/dictionary/AudioContextOptions-dff5883fa5ab.zig");
const Definition114 = @import("./webcodecs/dictionary/AudioDataCopyToOptions-44793a616948.zig");
const Definition115 = @import("./webcodecs/dictionary/AudioDataInit-3f3e29cad2ca.zig");
const Definition116 = @import("./webcodecs/dictionary/AudioDecoderConfig-1b077372807b.zig");
const Definition117 = @import("./webcodecs/dictionary/AudioDecoderInit-a3fe733da117.zig");
const Definition118 = @import("./webcodecs/dictionary/AudioDecoderSupport-d7ac7929733a.zig");
const Definition119 = @import("./webcodecs/dictionary/AudioEncoderConfig-d9e597675a37.zig");
const Definition120 = @import("./webcodecs/dictionary/AudioEncoderInit-f794c19818c1.zig");
const Definition121 = @import("./webcodecs/dictionary/AudioEncoderSupport-3da1adef2fcc.zig");
const Definition122 = @import("./webaudio/dictionary/AudioNodeOptions-a2995ea3b679.zig");
const Definition123 = @import("./audio-output/dictionary/AudioOutputOptions-532a6e203d2b.zig");
const Definition124 = @import("./webaudio/dictionary/AudioParamDescriptor-0f58d547b282.zig");
const Definition125 = @import("./webaudio/dictionary/AudioProcessingEventInit-5e9fe0c6811e.zig");
const Definition126 = @import("./webaudio/dictionary/AudioSinkOptions-b751b2d14e46.zig");
const Definition127 = @import("./webaudio/dictionary/AudioTimestamp-220bbab24e1d.zig");
const Definition128 = @import("./webaudio/dictionary/AudioWorkletNodeOptions-10a18726f0dd.zig");
const Definition129 = @import("./webauthn/dictionary/AuthenticationExtensionsClientInputs-d417dfa5de8e.zig");
const Definition130 = @import("./webauthn/dictionary/AuthenticationExtensionsClientInputsJSON-01ccc9cba0b1.zig");
const Definition131 = @import("./webauthn/dictionary/AuthenticationExtensionsClientOutputs-511ed7f56060.zig");
const Definition132 = @import("./webauthn/dictionary/AuthenticationExtensionsClientOutputsJSON-747de17e4a4b.zig");
const Definition133 = @import("./webauthn/dictionary/AuthenticationExtensionsLargeBlobInputs-c3aa5f550f82.zig");
const Definition134 = @import("./webauthn/dictionary/AuthenticationExtensionsLargeBlobInputsJSON-d61b3af909bc.zig");
const Definition135 = @import("./webauthn/dictionary/AuthenticationExtensionsLargeBlobOutputs-266023457e5d.zig");
const Definition136 = @import("./webauthn/dictionary/AuthenticationExtensionsLargeBlobOutputsJSON-1eb01437a6de.zig");
const Definition137 = @import("./secure-payment-confirmation/dictionary/AuthenticationExtensionsPaymentInputs-5936b10ddef2.zig");
const Definition138 = @import("./secure-payment-confirmation/dictionary/AuthenticationExtensionsPaymentOutputs-980130c741da.zig");
const Definition139 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFInputs-67287e437857.zig");
const Definition140 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFInputsJSON-f756c63b91c9.zig");
const Definition141 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFOutputs-9276f0c91a64.zig");
const Definition142 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFOutputsJSON-14f2e00c255d.zig");
const Definition143 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFValues-4020b5770d3f.zig");
const Definition144 = @import("./webauthn/dictionary/AuthenticationExtensionsPRFValuesJSON-4baef735a632.zig");
const Definition145 = @import("./webauthn/dictionary/AuthenticationResponseJSON-5424bf8671e8.zig");
const Definition146 = @import("./webauthn/dictionary/AuthenticatorAssertionResponseJSON-3b3520588060.zig");
const Definition147 = @import("./webauthn/dictionary/AuthenticatorAttestationResponseJSON-e578e0ae2695.zig");
const Definition148 = @import("./webauthn/dictionary/AuthenticatorSelectionCriteria-074e05f8695f.zig");
const Definition149 = @import("./autofill-event/dictionary/AutofillEventInit-b29d9206c59e.zig");
const Definition150 = @import("./autofill-event/dictionary/AutofillValueEntry-e47ca3d8f5e3.zig");
const Definition151 = @import("./webcodecs-avc-codec-registration/dictionary/AvcEncoderConfig-1d66a758d32a.zig");
const Definition152 = @import("./mediacapture-extensions/dictionary/BackgroundBlur-d4e6ab501ad0.zig");
const Definition153 = @import("./background-fetch/dictionary/BackgroundFetchEventInit-9e27aad8b5e5.zig");
const Definition154 = @import("./background-fetch/dictionary/BackgroundFetchOptions-d4c93f54615c.zig");
const Definition155 = @import("./background-fetch/dictionary/BackgroundFetchUIOptions-effe2d8eedfa.zig");
const Definition156 = @import("./periodic-background-sync/dictionary/BackgroundSyncOptions-bd76011c44c1.zig");
const Definition157 = @import("./shape-detection-api/dictionary/BarcodeDetectorOptions-19a6be157285.zig");
const Definition158 = @import("./web-animations/dictionary/BaseComputedKeyframe-02123a73d13d.zig");
const Definition159 = @import("./web-animations/dictionary/BaseKeyframe-85991dccd4f0.zig");
const Definition160 = @import("./web-animations/dictionary/BasePropertyIndexedKeyframe-7352e23485b4.zig");
const Definition161 = @import("./webaudio/dictionary/BiquadFilterOptions-e46637fa1452.zig");
const Definition162 = @import("./mediastream-recording/dictionary/BlobEventInit-2eb948951251.zig");
const Definition163 = @import("./fileapi/dictionary/BlobPropertyBag-d2f70c4535a6.zig");
const Definition164 = @import("./bluetooth/dictionary/BluetoothAdvertisingEventInit-b4255034e303.zig");
const Definition165 = @import("./bluetooth/dictionary/BluetoothDataFilterInit-6a486d46c173.zig");
const Definition166 = @import("./bluetooth/dictionary/BluetoothLEScanFilterInit-aa647df3e66b.zig");
const Definition167 = @import("./bluetooth-scanning/dictionary/BluetoothLEScanOptions-065d927d954a.zig");
const Definition168 = @import("./bluetooth-scanning/dictionary/BluetoothLEScanPermissionDescriptor-b99567054ff2.zig");
const Definition169 = @import("./bluetooth/dictionary/BluetoothManufacturerDataFilterInit-25c55404498f.zig");
const Definition170 = @import("./bluetooth/dictionary/BluetoothPermissionDescriptor-19340aed88f1.zig");
const Definition171 = @import("./bluetooth/dictionary/BluetoothPermissionStorage-7ac5f03fd4e1.zig");
const Definition172 = @import("./bluetooth/dictionary/BluetoothServiceDataFilterInit-e550832eb2a9.zig");
const Definition173 = @import("./cssom-view/dictionary/BoxQuadOptions-c42695ee5710.zig");
const Definition174 = @import("./css-layout-api/dictionary/BreakTokenOptions-697783cbe2a2.zig");
const Definition175 = @import("./secure-payment-confirmation/dictionary/BrowserBoundSignature-13d8f6a6024d.zig");
const Definition176 = @import("./media-source/dictionary/BufferedChangeEventInit-109184ea44e6.zig");
const Definition177 = @import("./service-workers/dictionary/CacheQueryOptions-17dc810aaa85.zig");
const Definition178 = @import("./mediacapture-streams/dictionary/CameraDevicePermissionDescriptor-9e2ab62d5bbb.zig");
const Definition179 = @import("./html/dictionary/CanvasRenderingContext2DSettings-cca5a8296433.zig");
const Definition180 = @import("./html/dictionary/CanvasToneMapping-48f86bd2915d.zig");
const Definition181 = @import("./mediacapture-handle-actions/dictionary/CaptureActionEventInit-5bd767f133ed.zig");
const Definition182 = @import("./captured-mouse-events/dictionary/CapturedMouseEventInit-be290230e456.zig");
const Definition183 = @import("./capture-handle-identity/dictionary/CaptureHandle-13579f702329.zig");
const Definition184 = @import("./capture-handle-identity/dictionary/CaptureHandleConfig-0120a48e2e0e.zig");
const Definition185 = @import("./cssom-view/dictionary/CaretPositionFromPointOptions-a8aefbbac1bb.zig");
const Definition186 = @import("./webaudio/dictionary/ChannelMergerOptions-94da856d5590.zig");
const Definition187 = @import("./webaudio/dictionary/ChannelSplitterOptions-b735b695b594.zig");
const Definition188 = @import("./mediasession/dictionary/ChapterInformationInit-6444b4289091.zig");
const Definition189 = @import("./edit-context/dictionary/CharacterBoundsUpdateEventInit-c901834dac68.zig");
const Definition190 = @import("./cssom-view/dictionary/CheckVisibilityOptions-a29d81fa7685.zig");
const Definition191 = @import("./service-workers/dictionary/ClientQueryOptions-707f8cd5c999.zig");
const Definition192 = @import("./clipboard-apis/dictionary/ClipboardChangeEventInit-63e647a39fc0.zig");
const Definition193 = @import("./clipboard-apis/dictionary/ClipboardEventInit-891e3a3ce7e3.zig");
const Definition194 = @import("./clipboard-apis/dictionary/ClipboardItemOptions-95f142fc25e8.zig");
const Definition195 = @import("./clipboard-apis/dictionary/ClipboardPermissionDescriptor-7df561285319.zig");
const Definition196 = @import("./clipboard-apis/dictionary/ClipboardUnsanitizedFormats-dc89f037db20.zig");
const Definition197 = @import("./websockets/dictionary/CloseEventInit-86cf7a0ad048.zig");
const Definition198 = @import("./html/dictionary/CloseWatcherOptions-369954ab10ee.zig");
const Definition199 = @import("./secure-payment-confirmation/dictionary/CollectedClientAdditionalPaymentData-452199575ec3.zig");
const Definition200 = @import("./secure-payment-confirmation/dictionary/CollectedClientAdditionalPaymentRegistrationData-9d9d20779a3e.zig");
const Definition201 = @import("./webauthn/dictionary/CollectedClientData-915aca42ee68.zig");
const Definition202 = @import("./secure-payment-confirmation/dictionary/CollectedClientPaymentData-b357347312bf.zig");
const Definition203 = @import("./eyedropper-api/dictionary/ColorSelectionOptions-4613297e85a4.zig");
const Definition204 = @import("./eyedropper-api/dictionary/ColorSelectionResult-6fb7678aab6c.zig");
const Definition205 = @import("./html/dictionary/CommandEventInit-2d5ecc39a39b.zig");
const Definition206 = @import("./uievents/dictionary/CompositionEventInit-d441371ba8bc.zig");
const Definition207 = @import("./web-animations/dictionary/ComputedEffectTiming-b038185d05eb.zig");
const Definition208 = @import("./connection-allowlists/dictionary/ConnectionAllowlistViolationReport-aee7e63588d4.zig");
const Definition209 = @import("./webaudio/dictionary/ConstantSourceOptions-a2ceda9353a1.zig");
const Definition210 = @import("./mediacapture-streams/dictionary/ConstrainBooleanOrDOMStringParameters-9f690f9cd9c0.zig");
const Definition211 = @import("./mediacapture-streams/dictionary/ConstrainBooleanParameters-0a02c01d991e.zig");
const Definition212 = @import("./mediacapture-streams/dictionary/ConstrainDOMStringParameters-6ebd5bfea3d6.zig");
const Definition213 = @import("./mediacapture-streams/dictionary/ConstrainDoubleRange-dfd1a19a56f0.zig");
const Definition214 = @import("./image-capture/dictionary/ConstrainPoint2DParameters-7235f392952c.zig");
const Definition215 = @import("./mediacapture-streams/dictionary/ConstrainULongRange-a2c2162474df.zig");
const Definition216 = @import("./contact-picker/dictionary/ContactInfo-15264c41823d.zig");
const Definition217 = @import("./contact-picker/dictionary/ContactsSelectOptions-434b2da9bc1e.zig");
const Definition218 = @import("./content-index/dictionary/ContentDescription-48558eede5fb.zig");
const Definition219 = @import("./content-index/dictionary/ContentIndexEventInit-66813b7db6f1.zig");
const Definition220 = @import("./css-contain/dictionary/ContentVisibilityAutoStateChangeEventInit-fc41643be8cd.zig");
const Definition221 = @import("./webcrypto-modern-algos/dictionary/ContextParams-6c9da45eb833.zig");
const Definition222 = @import("./cssom-view/dictionary/ConvertCoordinateOptions-7950a898ea2e.zig");
const Definition223 = @import("./webaudio/dictionary/ConvolverOptions-ab98cf898686.zig");
const Definition224 = @import("./cookiestore/dictionary/CookieChangeEventInit-700e2c44e3f3.zig");
const Definition225 = @import("./cookiestore/dictionary/CookieInit-32d4592b41d5.zig");
const Definition226 = @import("./cookiestore/dictionary/CookieListItem-bf89363750af.zig");
const Definition227 = @import("./cookiestore/dictionary/CookieStoreDeleteOptions-6330b6177d91.zig");
const Definition228 = @import("./cookiestore/dictionary/CookieStoreGetOptions-e898442a3337.zig");
const Definition229 = @import("./crash-reporting/dictionary/CrashReportBody-ea52552864e2.zig");
const Definition230 = @import("./credential-management/dictionary/CredentialCreationOptions-63408e2d404a.zig");
const Definition231 = @import("./credential-management/dictionary/CredentialData-7740fd1a1fa6.zig");
const Definition232 = @import("./webauthn/dictionary/CredentialPropertiesOutput-ca2499f0379d.zig");
const Definition233 = @import("./credential-management/dictionary/CredentialRequestOptions-5daf97afb09d.zig");
const Definition234 = @import("./cross-origin-storage/dictionary/CrossOriginStorageGetFileHandleHash-2ca0cef38572.zig");
const Definition235 = @import("./cross-origin-storage/dictionary/CrossOriginStorageGetFileHandleOptions-4bb59bbc4d3f.zig");
const Definition236 = @import("./webcrypto/dictionary/CryptoKeyPair-9575ed2bba1f.zig");
const Definition237 = @import("./webcrypto-modern-algos/dictionary/CShakeParams-04d80cd4f35e.zig");
const Definition238 = @import("./csp/dictionary/CSPViolationReportBody-44f66c2e979e.zig");
const Definition239 = @import("./css-conditional-5/dictionary/CSSContainerCondition-9c64bf4dcc96.zig");
const Definition240 = @import("./css-typed-om/dictionary/CSSMatrixComponentOptions-6691250389de.zig");
const Definition241 = @import("./css-typed-om/dictionary/CSSNumericType-428faad24be4.zig");
const Definition242 = @import("./css-parser-api/dictionary/CSSParserOptions-616e0c2d8de2.zig");
const Definition243 = @import("./cssom/dictionary/CSSStyleSheetInit-749d3acd0f3f.zig");
const Definition244 = @import("./webauthn/dictionary/CurrentUserDetailsOptions-fd996829330d.zig");
const Definition245 = @import("./dom/dictionary/CustomEventInit-3e6cb628fcac.zig");
const Definition246 = @import("./fetch/dictionary/DeferredRequestInit-29e80beda279.zig");
const Definition247 = @import("./webaudio/dictionary/DelayOptions-b428a7c50a67.zig");
const Definition248 = @import("./shape-detection-api/dictionary/DetectedBarcode-6d94bc418c52.zig");
const Definition249 = @import("./shape-detection-api/dictionary/DetectedFace-b65b543b9c48.zig");
const Definition250 = @import("./text-detection-api/dictionary/DetectedText-248444b9d5bd.zig");
const Definition251 = @import("./mediacapture-streams/dictionary/DeviceChangeEventInit-814ca2815588.zig");
const Definition252 = @import("./orientation-event/dictionary/DeviceMotionEventAccelerationInit-3edbd5590c43.zig");
const Definition253 = @import("./orientation-event/dictionary/DeviceMotionEventInit-70e736e7e45e.zig");
const Definition254 = @import("./orientation-event/dictionary/DeviceMotionEventRotationRateInit-c5ced57d3cd9.zig");
const Definition255 = @import("./orientation-event/dictionary/DeviceOrientationEventInit-5b44b5bf2344.zig");
const Definition256 = @import("./digital-credentials/dictionary/DigitalCredentialCreateRequest-0178573337ed.zig");
const Definition257 = @import("./digital-credentials/dictionary/DigitalCredentialCreationOptions-8c7ee8fee165.zig");
const Definition258 = @import("./digital-credentials/dictionary/DigitalCredentialGetRequest-138082aed156.zig");
const Definition259 = @import("./digital-credentials/dictionary/DigitalCredentialRequestOptions-2a38967c6f79.zig");
const Definition260 = @import("./file-system-access/dictionary/DirectoryPickerOptions-200cc11d4620.zig");
const Definition261 = @import("./fedcm/dictionary/DisconnectedAccount-3283fa1d573e.zig");
const Definition262 = @import("./screen-capture/dictionary/DisplayMediaStreamOptions-ad1f56e45f3b.zig");
const Definition263 = @import("./document-picture-in-picture/dictionary/DocumentPictureInPictureEventInit-2532da373cdb.zig");
const Definition264 = @import("./document-picture-in-picture/dictionary/DocumentPictureInPictureOptions-89b917ce52c7.zig");
const Definition265 = @import("./web-animations/dictionary/DocumentTimelineOptions-f12877a807d3.zig");
const Definition266 = @import("./geometry/dictionary/DOMMatrix2DInit-259f4feb91a1.zig");
const Definition267 = @import("./geometry/dictionary/DOMMatrixInit-0e6bc2c06ece.zig");
const Definition268 = @import("./geometry/dictionary/DOMPointInit-59acc4ea783c.zig");
const Definition269 = @import("./geometry/dictionary/DOMQuadInit-d044a130b333.zig");
const Definition270 = @import("./geometry/dictionary/DOMRectInit-38b2d9fd6178.zig");
const Definition271 = @import("./mediacapture-streams/dictionary/DoubleRange-c4eb2dac33dd.zig");
const Definition272 = @import("./html/dictionary/DragEventInit-65824cb518f1.zig");
const Definition273 = @import("./webaudio/dictionary/DynamicsCompressorOptions-9105f63e1f6f.zig");
const Definition274 = @import("./webcrypto/dictionary/EcdhKeyDeriveParams-022e499678ac.zig");
const Definition275 = @import("./webcrypto/dictionary/EcdsaParams-3d52ba2d69a6.zig");
const Definition276 = @import("./webcrypto/dictionary/EcKeyAlgorithm-c16b66b341cd.zig");
const Definition277 = @import("./webcrypto/dictionary/EcKeyGenParams-957e723ca786.zig");
const Definition278 = @import("./webcrypto/dictionary/EcKeyImportParams-a7b099bbbdb7.zig");
const Definition279 = @import("./webcrypto-secure-curves/dictionary/Ed448Params-9953b44a80b7.zig");
const Definition280 = @import("./edit-context/dictionary/EditContextInit-dd8fa2696c3e.zig");
const Definition281 = @import("./web-animations/dictionary/EffectTiming-2908614ea628.zig");
const Definition282 = @import("./dom/dictionary/ElementCreationOptions-1ed624e97c6f.zig");
const Definition283 = @import("./html/dictionary/ElementDefinitionOptions-796ea5d9957b.zig");
const Definition284 = @import("./webcrypto-modern-algos/dictionary/EncapsulatedBits-cc7f708e208f.zig");
const Definition285 = @import("./webcrypto-modern-algos/dictionary/EncapsulatedKey-1d1b90446a88.zig");
const Definition286 = @import("./webcodecs/dictionary/EncodedAudioChunkInit-f9be91905c34.zig");
const Definition287 = @import("./webcodecs/dictionary/EncodedAudioChunkMetadata-1a2b95729c0d.zig");
const Definition288 = @import("./webcodecs/dictionary/EncodedVideoChunkInit-47cbff818080.zig");
const Definition289 = @import("./webcodecs/dictionary/EncodedVideoChunkMetadata-589cb0684ae6.zig");
const Definition290 = @import("./html/dictionary/ErrorEventInit-1c4af74d0c30.zig");
const Definition291 = @import("./dom/dictionary/EventInit-8f7c4e761fb9.zig");
const Definition292 = @import("./dom/dictionary/EventListenerOptions-9c37ffbc151b.zig");
const Definition293 = @import("./uievents/dictionary/EventModifierInit-2ddc9c69dee6.zig");
const Definition294 = @import("./html/dictionary/EventSourceInit-eaed50bb56f8.zig");
const Definition295 = @import("./wasm-js-api/dictionary/ExceptionOptions-a3f624cb58e5.zig");
const Definition296 = @import("./cookiestore/dictionary/ExtendableCookieChangeEventInit-033c71a2ca3c.zig");
const Definition297 = @import("./service-workers/dictionary/ExtendableEventInit-f624fd6f0a56.zig");
const Definition298 = @import("./service-workers/dictionary/ExtendableMessageEventInit-4cb4eb75d521.zig");
const Definition299 = @import("./shape-detection-api/dictionary/FaceDetectorOptions-e98a3255d6e4.zig");
const Definition300 = @import("./credential-management/dictionary/FederatedCredentialInit-4a6e343204ed.zig");
const Definition301 = @import("./credential-management/dictionary/FederatedCredentialRequestOptions-997b678172ad.zig");
const Definition302 = @import("./fenced-frame/dictionary/FenceEvent-4a6b5aabf895.zig");
const Definition303 = @import("./service-workers/dictionary/FetchEventInit-a2f32a78dfe4.zig");
const Definition304 = @import("./file-system-access/dictionary/FilePickerAcceptType-e3eebf4e748a.zig");
const Definition305 = @import("./file-system-access/dictionary/FilePickerOptions-44ea72af4f2c.zig");
const Definition306 = @import("./fileapi/dictionary/FilePropertyBag-843aefaf52ab.zig");
const Definition307 = @import("./fs/dictionary/FileSystemCreateWritableOptions-b1ebb70a7969.zig");
const Definition308 = @import("./entries-api/dictionary/FileSystemFlags-0b934a472a91.zig");
const Definition309 = @import("./fs/dictionary/FileSystemGetDirectoryOptions-d792af408408.zig");
const Definition310 = @import("./fs/dictionary/FileSystemGetFileOptions-4b7389e382a3.zig");
const Definition311 = @import("./file-system-access/dictionary/FileSystemHandlePermissionDescriptor-941ccdfd42db.zig");
const Definition312 = @import("./file-system-access/dictionary/FileSystemPermissionDescriptor-408adeef3a73.zig");
const Definition313 = @import("./fs/dictionary/FileSystemReadWriteOptions-8c81e0a15ad0.zig");
const Definition314 = @import("./fs/dictionary/FileSystemRemoveOptions-b03bae6e4631.zig");
const Definition315 = @import("./webcodecs-flac-codec-registration/dictionary/FlacEncoderConfig-227c0c5dccf4.zig");
const Definition316 = @import("./css-nav/dictionary/FocusableAreasOption-484be2fb8678.zig");
const Definition317 = @import("./uievents/dictionary/FocusEventInit-3607f8083b9b.zig");
const Definition318 = @import("./html/dictionary/FocusOptions-2f687a80151a.zig");
const Definition319 = @import("./css-font-loading/dictionary/FontFaceDescriptors-27b0e6ed771a.zig");
const Definition320 = @import("./css-font-loading/dictionary/FontFaceSetLoadEventInit-1ec0d93dfc66.zig");
const Definition321 = @import("./html/dictionary/FormDataEventInit-ac2cdc1501c5.zig");
const Definition322 = @import("./css-layout-api/dictionary/FragmentResultOptions-4ad7f5dd1195.zig");
const Definition323 = @import("./fullscreen/dictionary/FullscreenOptions-a573afca1441.zig");
const Definition324 = @import("./css-mixins/dictionary/FunctionParameter-cd7df5a7cf07.zig");
const Definition325 = @import("./webaudio/dictionary/GainOptions-54522d77f2b7.zig");
const Definition326 = @import("./gamepad/dictionary/GamepadEffectParameters-22eae888dc7d.zig");
const Definition327 = @import("./gamepad/dictionary/GamepadEventInit-025bc52a40bf.zig");
const Definition328 = @import("./gamepad/dictionary/GamepadTouch-77f6b8db3ff1.zig");
const Definition329 = @import("./reporting/dictionary/GenerateTestReportParameters-298662e50c4d.zig");
const Definition330 = @import("./web-animations/dictionary/GetAnimationsOptions-07ea3020dc17.zig");
const Definition331 = @import("./selection-api/dictionary/GetComposedRangesOptions-4de3cfd0a5cf.zig");
const Definition332 = @import("./html/dictionary/GetHTMLOptions-8510fc66a771.zig");
const Definition333 = @import("./notifications/dictionary/GetNotificationOptions-ab1209d5a763.zig");
const Definition334 = @import("./dom/dictionary/GetRootNodeOptions-39672e97150f.zig");
const Definition335 = @import("./wasm-js-api/dictionary/GlobalDescriptor-1888acc6b022.zig");
const Definition336 = @import("./webgpu/dictionary/GPUBindGroupDescriptor-63880fecd581.zig");
const Definition337 = @import("./webgpu/dictionary/GPUBindGroupEntry-2a616a483df8.zig");
const Definition338 = @import("./webgpu/dictionary/GPUBindGroupLayoutDescriptor-f9c75d11878a.zig");
const Definition339 = @import("./webgpu/dictionary/GPUBindGroupLayoutEntry-9362b071784c.zig");
const Definition340 = @import("./webgpu/dictionary/GPUBlendComponent-073a33c7921c.zig");
const Definition341 = @import("./webgpu/dictionary/GPUBlendState-5d34e04f6240.zig");
const Definition342 = @import("./webgpu/dictionary/GPUBufferBinding-c6035356218c.zig");
const Definition343 = @import("./webgpu/dictionary/GPUBufferBindingLayout-1e6ef1655c16.zig");
const Definition344 = @import("./webgpu/dictionary/GPUBufferDescriptor-f5bf2568f8a4.zig");
const Definition345 = @import("./webgpu/dictionary/GPUCanvasConfiguration-499e47aba4ce.zig");
const Definition346 = @import("./webgpu/dictionary/GPUColorDict-ac214f932939.zig");
const Definition347 = @import("./webgpu/dictionary/GPUColorTargetState-3901042e1d6d.zig");
const Definition348 = @import("./webgpu/dictionary/GPUCommandBufferDescriptor-9c6eeca2ba68.zig");
const Definition349 = @import("./webgpu/dictionary/GPUCommandEncoderDescriptor-a81f5de61201.zig");
const Definition350 = @import("./webgpu/dictionary/GPUComputePassDescriptor-19d21468e9f7.zig");
const Definition351 = @import("./webgpu/dictionary/GPUComputePassTimestampWrites-1f7e36e99396.zig");
const Definition352 = @import("./webgpu/dictionary/GPUComputePipelineDescriptor-76b68cce3f03.zig");
const Definition353 = @import("./webgpu/dictionary/GPUCopyExternalImageDestInfo-5283d75b00b3.zig");
const Definition354 = @import("./webgpu/dictionary/GPUCopyExternalImageSourceInfo-9eda3696d29e.zig");
const Definition355 = @import("./webgpu/dictionary/GPUDepthStencilState-91da917fce61.zig");
const Definition356 = @import("./webgpu/dictionary/GPUDeviceDescriptor-493f40e36984.zig");
const Definition357 = @import("./webgpu/dictionary/GPUExtent3DDict-7a38d468c70d.zig");
const Definition358 = @import("./webgpu/dictionary/GPUExternalTextureBindingLayout-b758b6d6a905.zig");
const Definition359 = @import("./webgpu/dictionary/GPUExternalTextureDescriptor-c207a86adf21.zig");
const Definition360 = @import("./webgpu/dictionary/GPUFragmentState-27550e8657dd.zig");
const Definition361 = @import("./webgpu/dictionary/GPUMultisampleState-c8600a7a42cc.zig");
const Definition362 = @import("./webgpu/dictionary/GPUObjectDescriptorBase-a343a984f32b.zig");
const Definition363 = @import("./webgpu/dictionary/GPUOrigin2DDict-5cf5ff7d7fdd.zig");
const Definition364 = @import("./webgpu/dictionary/GPUOrigin3DDict-af335895ce68.zig");
const Definition365 = @import("./webgpu/dictionary/GPUPipelineDescriptorBase-adaf58becebf.zig");
const Definition366 = @import("./webgpu/dictionary/GPUPipelineErrorInit-3bc875649f19.zig");
const Definition367 = @import("./webgpu/dictionary/GPUPipelineLayoutDescriptor-a5ea1423c0a8.zig");
const Definition368 = @import("./webgpu/dictionary/GPUPrimitiveState-d1f881860867.zig");
const Definition369 = @import("./webgpu/dictionary/GPUProgrammableStage-b18b59da5c8f.zig");
const Definition370 = @import("./webgpu/dictionary/GPUQuerySetDescriptor-0a27b7c737ea.zig");
const Definition371 = @import("./webgpu/dictionary/GPUQueueDescriptor-1e3c6b8a97e2.zig");
const Definition372 = @import("./webgpu/dictionary/GPURenderBundleDescriptor-66592a502671.zig");
const Definition373 = @import("./webgpu/dictionary/GPURenderBundleEncoderDescriptor-5eefda35f033.zig");
const Definition374 = @import("./webgpu/dictionary/GPURenderPassColorAttachment-14cd8940c2d3.zig");
const Definition375 = @import("./webgpu/dictionary/GPURenderPassDepthStencilAttachment-5092a7b297d7.zig");
const Definition376 = @import("./webgpu/dictionary/GPURenderPassDescriptor-d5e94c34a472.zig");
const Definition377 = @import("./webgpu/dictionary/GPURenderPassLayout-da18a8a19243.zig");
const Definition378 = @import("./webgpu/dictionary/GPURenderPassTimestampWrites-f24aa132f879.zig");
const Definition379 = @import("./webgpu/dictionary/GPURenderPipelineDescriptor-bb6ac42f87a2.zig");
const Definition380 = @import("./webgpu/dictionary/GPURequestAdapterOptions-b62edc770815.zig");
const Definition381 = @import("./webgpu/dictionary/GPUSamplerBindingLayout-64e2b46987f6.zig");
const Definition382 = @import("./webgpu/dictionary/GPUSamplerDescriptor-783186e80cfa.zig");
const Definition383 = @import("./webgpu/dictionary/GPUShaderModuleCompilationHint-f328e0eb21ad.zig");
const Definition384 = @import("./webgpu/dictionary/GPUShaderModuleDescriptor-7964e73542e2.zig");
const Definition385 = @import("./webgpu/dictionary/GPUStencilFaceState-976e0887338c.zig");
const Definition386 = @import("./webgpu/dictionary/GPUStorageTextureBindingLayout-cba532ccc578.zig");
const Definition387 = @import("./webgpu/dictionary/GPUTexelCopyBufferInfo-a3250cbbd8b4.zig");
const Definition388 = @import("./webgpu/dictionary/GPUTexelCopyBufferLayout-cc14f57a4926.zig");
const Definition389 = @import("./webgpu/dictionary/GPUTexelCopyTextureInfo-88a1c716581f.zig");
const Definition390 = @import("./webgpu/dictionary/GPUTextureBindingLayout-3274270996b2.zig");
const Definition391 = @import("./webgpu/dictionary/GPUTextureDescriptor-f19d64f33e7f.zig");
const Definition392 = @import("./webgpu/dictionary/GPUTextureViewDescriptor-b98acf504adb.zig");
const Definition393 = @import("./webgpu/dictionary/GPUUncapturedErrorEventInit-6858e2312975.zig");
const Definition394 = @import("./webgpu/dictionary/GPUVertexAttribute-13010c90a0ff.zig");
const Definition395 = @import("./webgpu/dictionary/GPUVertexBufferLayout-c669d20ba9db.zig");
const Definition396 = @import("./webgpu/dictionary/GPUVertexState-a18b85c038be.zig");
const Definition397 = @import("./gyroscope/dictionary/GyroscopeSensorOptions-9f184f0ac340.zig");
const Definition398 = @import("./handwriting-recognition/dictionary/HandwritingDrawingSegment-66b57b3259bb.zig");
const Definition399 = @import("./handwriting-recognition/dictionary/HandwritingHints-b1db7bbd8259.zig");
const Definition400 = @import("./handwriting-recognition/dictionary/HandwritingHintsQueryResult-0717c40cfe7b.zig");
const Definition401 = @import("./handwriting-recognition/dictionary/HandwritingModelConstraint-8c425a5eb0ae.zig");
const Definition402 = @import("./handwriting-recognition/dictionary/HandwritingPoint-7665c866c104.zig");
const Definition403 = @import("./handwriting-recognition/dictionary/HandwritingPrediction-e0dafd36ddeb.zig");
const Definition404 = @import("./handwriting-recognition/dictionary/HandwritingRecognizerQueryResult-2711112f3f9b.zig");
const Definition405 = @import("./handwriting-recognition/dictionary/HandwritingSegment-766990e74d8a.zig");
const Definition406 = @import("./html/dictionary/HashChangeEventInit-0b324125e6da.zig");
const Definition407 = @import("./webcodecs-hevc-codec-registration/dictionary/HevcEncoderConfig-e71c4147d6d0.zig");
const Definition408 = @import("./hid/dictionary/HIDCollectionInfo-0daa7a2799c2.zig");
const Definition409 = @import("./hid/dictionary/HIDConnectionEventInit-039fd95585cc.zig");
const Definition410 = @import("./hid/dictionary/HIDDeviceFilter-f9c7542bff05.zig");
const Definition411 = @import("./hid/dictionary/HIDDeviceRequestOptions-fcc3ae73c12c.zig");
const Definition412 = @import("./hid/dictionary/HIDInputReportEventInit-1b264f1d724f.zig");
const Definition413 = @import("./hid/dictionary/HIDReportInfo-36d0dc8bf308.zig");
const Definition414 = @import("./hid/dictionary/HIDReportItem-cf3ba35582ee.zig");
const Definition415 = @import("./css-highlight-api/dictionary/HighlightHitResult-2624bdfd210e.zig");
const Definition416 = @import("./css-highlight-api/dictionary/HighlightsFromPointOptions-f166e9eecb48.zig");
const Definition417 = @import("./webcrypto/dictionary/HkdfParams-7461ccbbddf8.zig");
const Definition418 = @import("./fido-client-to-authenticator-protocol/dictionary/HMACGetSecretInput-058a9c4c594a.zig");
const Definition419 = @import("./fido-client-to-authenticator-protocol/dictionary/HMACGetSecretOutput-ad430bdb23b6.zig");
const Definition420 = @import("./webcrypto/dictionary/HmacImportParams-f2792a3a3e17.zig");
const Definition421 = @import("./webcrypto/dictionary/HmacKeyAlgorithm-bab3bdb94db5.zig");
const Definition422 = @import("./webcrypto/dictionary/HmacKeyGenParams-22bb7919f1fd.zig");
const Definition423 = @import("./mediacapture-extensions/dictionary/HTMLMediaStreamConstraints-894d554b7033.zig");
const Definition424 = @import("./indexeddb/dictionary/IDBDatabaseInfo-8c5f77aa9689.zig");
const Definition425 = @import("./indexeddb/dictionary/IDBGetAllOptions-5bf4afa0c433.zig");
const Definition426 = @import("./indexeddb/dictionary/IDBIndexParameters-ef9ef7e8367a.zig");
const Definition427 = @import("./indexeddb/dictionary/IDBObjectStoreParameters-56ae0fcd3a57.zig");
const Definition428 = @import("./indexeddb/dictionary/IDBTransactionOptions-64fb76e36955.zig");
const Definition429 = @import("./indexeddb/dictionary/IDBVersionChangeEventInit-a391c9f6ad46.zig");
const Definition430 = @import("./fedcm/dictionary/IdentityAssertionResponse-e47d942531bd.zig");
const Definition431 = @import("./fedcm/dictionary/IdentityCredentialDisconnectOptions-09fa4f43bf9a.zig");
const Definition432 = @import("./fedcm/dictionary/IdentityCredentialErrorInit-2ad2ec13e1d8.zig");
const Definition433 = @import("./fedcm/dictionary/IdentityCredentialRequestOptions-de12d698bbcb.zig");
const Definition434 = @import("./fedcm/dictionary/IdentityProviderAccount-251d3ab02d67.zig");
const Definition435 = @import("./fedcm/dictionary/IdentityProviderAccountList-c9071bef6c21.zig");
const Definition436 = @import("./fedcm/dictionary/IdentityProviderAPIConfig-60bb8a5a768d.zig");
const Definition437 = @import("./fedcm/dictionary/IdentityProviderBranding-5ba271023f24.zig");
const Definition438 = @import("./fedcm/dictionary/IdentityProviderClientMetadata-8ba767781e65.zig");
const Definition439 = @import("./fedcm/dictionary/IdentityProviderConfig-965d7e1eb115.zig");
const Definition440 = @import("./fedcm/dictionary/IdentityProviderIcon-3ea1a117c23e.zig");
const Definition441 = @import("./fedcm/dictionary/IdentityProviderRequestOptions-b3f78163973a.zig");
const Definition442 = @import("./fedcm/dictionary/IdentityProviderWellKnown-18940b17d187.zig");
const Definition443 = @import("./fedcm/dictionary/IdentityResolveOptions-69141077de8c.zig");
const Definition444 = @import("./fedcm/dictionary/IdentityUserInfo-8b99ec3b6940.zig");
const Definition445 = @import("./idle-detection/dictionary/IdleOptions-cce30d6eefd1.zig");
const Definition446 = @import("./requestidlecallback/dictionary/IdleRequestOptions-9b05635e5471.zig");
const Definition447 = @import("./webaudio/dictionary/IIRFilterOptions-99185f0e7ad8.zig");
const Definition448 = @import("./html/dictionary/ImageBitmapOptions-992bc71fc690.zig");
const Definition449 = @import("./html/dictionary/ImageBitmapRenderingContextSettings-3f9b46929595.zig");
const Definition450 = @import("./html/dictionary/ImageDataSettings-b3cdf4246ecd.zig");
const Definition451 = @import("./webcodecs/dictionary/ImageDecodeOptions-250320285622.zig");
const Definition452 = @import("./webcodecs/dictionary/ImageDecodeResult-5a2c3a546e25.zig");
const Definition453 = @import("./webcodecs/dictionary/ImageDecoderInit-6cb5c206e69c.zig");
const Definition454 = @import("./html/dictionary/ImageEncodeOptions-ebc9cc06d785.zig");
const Definition455 = @import("./image-resource/dictionary/ImageResource-97371d5b1d6a.zig");
const Definition456 = @import("./dom/dictionary/ImportNodeOptions-16e1a5926b1e.zig");
const Definition457 = @import("./ink-enhancement/dictionary/InkPresenterParam-1774d24239a5.zig");
const Definition458 = @import("./ink-enhancement/dictionary/InkTrailStyle-6206b9203927.zig");
const Definition459 = @import("./input-device-capabilities/dictionary/InputDeviceCapabilitiesInit-fed870053bb4.zig");
const Definition460 = @import("./uievents/dictionary/InputEventInit-3323a949c292.zig");
const Definition461 = @import("./install-element/dictionary/InstallParams-1d787ce4a4e3.zig");
const Definition462 = @import("./install-element/dictionary/InstallResultEventInit-3fbe87a3d5ab.zig");
const Definition463 = @import("./sri/dictionary/IntegrityViolationReportBody-1835be1db680.zig");
const Definition464 = @import("./intersection-observer/dictionary/IntersectionObserverEntryInit-48e17a67f9e2.zig");
const Definition465 = @import("./intersection-observer/dictionary/IntersectionObserverInit-573741db63b6.zig");
const Definition466 = @import("./css-layout-api/dictionary/IntrinsicSizesResultOptions-56c6726f260f.zig");
const Definition467 = @import("./is-input-pending/dictionary/IsInputPendingOptions-9fe1c2b71c9c.zig");
const Definition468 = @import("./digital-goods/dictionary/ItemDetails-bbf65bf2d5fd.zig");
const Definition469 = @import("./json-ld-api/dictionary/JsonLdError-fedef4c866cf.zig");
const Definition470 = @import("./json-ld-framing/dictionary/JsonLdFramingError-e458feb06535.zig");
const Definition471 = @import("./json-ld-api/dictionary/JsonLdOptions-ecf40a0ef671.zig");
const Definition472 = @import("./webcrypto/dictionary/JsonWebKey-5745b1e98e48.zig");
const Definition473 = @import("./webcrypto-modern-algos/dictionary/KangarooTwelveParams-4f564cf1679b.zig");
const Definition474 = @import("./webcrypto/dictionary/KeyAlgorithm-1869a56e1a4f.zig");
const Definition475 = @import("./uievents/dictionary/KeyboardEventInit-8b902cdb93bd.zig");
const Definition476 = @import("./web-animations/dictionary/KeyframeAnimationOptions-cfe1ee2ce510.zig");
const Definition477 = @import("./web-animations/dictionary/KeyframeEffectOptions-59f342f928b8.zig");
const Definition478 = @import("./media-capabilities/dictionary/KeySystemTrackConfiguration-5e806425badf.zig");
const Definition479 = @import("./webcrypto-modern-algos/dictionary/KmacImportParams-0bfef6ada30d.zig");
const Definition480 = @import("./webcrypto-modern-algos/dictionary/KmacKeyAlgorithm-c53ba765aa7f.zig");
const Definition481 = @import("./webcrypto-modern-algos/dictionary/KmacKeyGenParams-75a2407010f9.zig");
const Definition482 = @import("./webcrypto-modern-algos/dictionary/KmacParams-9713a6bcdae4.zig");
const Definition483 = @import("./shape-detection-api/dictionary/Landmark-89154ea6e518.zig");
const Definition484 = @import("./translation-api/dictionary/LanguageDetectionResult-98ec868a84e1.zig");
const Definition485 = @import("./translation-api/dictionary/LanguageDetectorCreateCoreOptions-8702eadda77d.zig");
const Definition486 = @import("./translation-api/dictionary/LanguageDetectorCreateOptions-14b16bcad7bd.zig");
const Definition487 = @import("./translation-api/dictionary/LanguageDetectorDetectOptions-7ed91d805233.zig");
const Definition488 = @import("./prompt-api/dictionary/LanguageModelAppendOptions-e0d2499b99d4.zig");
const Definition489 = @import("./prompt-api/dictionary/LanguageModelCloneOptions-a404970b9574.zig");
const Definition490 = @import("./prompt-api/dictionary/LanguageModelCreateCoreOptions-d0f00103ec52.zig");
const Definition491 = @import("./prompt-api/dictionary/LanguageModelCreateOptions-1c5ff270a315.zig");
const Definition492 = @import("./prompt-api/dictionary/LanguageModelExpected-c99297ece4ad.zig");
const Definition493 = @import("./prompt-api/dictionary/LanguageModelMessage-598eb311751d.zig");
const Definition494 = @import("./prompt-api/dictionary/LanguageModelMessageContent-dfc9ed051e46.zig");
const Definition495 = @import("./prompt-api/dictionary/LanguageModelPromptOptions-9d8f494ffb65.zig");
const Definition496 = @import("./prompt-api/dictionary/LanguageModelToolCallInit-f45a18dc67fd.zig");
const Definition497 = @import("./prompt-api/dictionary/LanguageModelToolDeclaration-c28b2f8c6d5c.zig");
const Definition498 = @import("./prompt-api/dictionary/LanguageModelToolErrorInit-22c2240d263b.zig");
const Definition499 = @import("./prompt-api/dictionary/LanguageModelToolResultContent-54b9844022ac.zig");
const Definition500 = @import("./prompt-api/dictionary/LanguageModelToolSuccessInit-62f9adf0633a.zig");
const Definition501 = @import("./css-layout-api/dictionary/LayoutConstraintsOptions-9c74e5eb19bc.zig");
const Definition502 = @import("./css-layout-api/dictionary/LayoutOptions-e3c33bf5d3c4.zig");
const Definition503 = @import("./json-ld-api/dictionary/LoadDocumentOptions-9e56547baf1f.zig");
const Definition504 = @import("./web-locks/dictionary/LockInfo-36f2d6157a5a.zig");
const Definition505 = @import("./web-locks/dictionary/LockManagerSnapshot-48cb7f85101f.zig");
const Definition506 = @import("./web-locks/dictionary/LockOptions-a599096aa760.zig");
const Definition507 = @import("./magnetometer/dictionary/MagnetometerSensorOptions-2342ba80c1a9.zig");
const Definition508 = @import("./media-capabilities/dictionary/MediaCapabilitiesDecodingInfo-a2756fb2af6d.zig");
const Definition509 = @import("./media-capabilities/dictionary/MediaCapabilitiesEncodingInfo-99364ccd4161.zig");
const Definition510 = @import("./media-capabilities/dictionary/MediaCapabilitiesInfo-7d7650e78343.zig");
const Definition511 = @import("./media-capabilities/dictionary/MediaCapabilitiesKeySystemConfiguration-fc738325de4f.zig");
const Definition512 = @import("./media-capabilities/dictionary/MediaConfiguration-e7b80dbbbde5.zig");
const Definition513 = @import("./media-capabilities/dictionary/MediaDecodingConfiguration-43e406ab1f9b.zig");
const Definition514 = @import("./mediacapture-extensions/dictionary/MediaEffectInfo-5c6232de326d.zig");
const Definition515 = @import("./webaudio/dictionary/MediaElementAudioSourceOptions-ae62cc032a8c.zig");
const Definition516 = @import("./media-capabilities/dictionary/MediaEncodingConfiguration-e2707bb9b78c.zig");
const Definition517 = @import("./encrypted-media/dictionary/MediaEncryptedEventInit-595aa7f6ae76.zig");
const Definition518 = @import("./mediasession/dictionary/MediaImage-df070bc9f743.zig");
const Definition519 = @import("./encrypted-media/dictionary/MediaKeyMessageEventInit-9d1bdf5e2c15.zig");
const Definition520 = @import("./encrypted-media/dictionary/MediaKeysPolicy-71d51d8a0d25.zig");
const Definition521 = @import("./encrypted-media/dictionary/MediaKeySystemConfiguration-8b79c9554889.zig");
const Definition522 = @import("./encrypted-media/dictionary/MediaKeySystemMediaCapability-5f4f4400938f.zig");
const Definition523 = @import("./mediasession/dictionary/MediaMetadataInit-74d44f26f619.zig");
const Definition524 = @import("./mediasession/dictionary/MediaPositionState-5a0731772530.zig");
const Definition525 = @import("./cssom-view/dictionary/MediaQueryListEventInit-ad778594cd42.zig");
const Definition526 = @import("./mediastream-recording/dictionary/MediaRecorderOptions-0e4e04c77c32.zig");
const Definition527 = @import("./mediasession/dictionary/MediaSessionActionDetails-eb37e08c3b62.zig");
const Definition528 = @import("./image-capture/dictionary/MediaSettingsRange-018a0d74d983.zig");
const Definition529 = @import("./webaudio/dictionary/MediaStreamAudioSourceOptions-03fb057ad17e.zig");
const Definition530 = @import("./mediacapture-streams/dictionary/MediaStreamConstraints-0bdfb43e9706.zig");
const Definition531 = @import("./webaudio/dictionary/MediaStreamTrackAudioSourceOptions-6c30ce2dcac4.zig");
const Definition532 = @import("./mediacapture-streams/dictionary/MediaStreamTrackEventInit-4c12db4074f0.zig");
const Definition533 = @import("./mediacapture-transform/dictionary/MediaStreamTrackProcessorInit-50631b840669.zig");
const Definition534 = @import("./mediacapture-streams/dictionary/MediaTrackCapabilities-f89745953768.zig");
const Definition535 = @import("./mediacapture-streams/dictionary/MediaTrackConstraints-936255f733d7.zig");
const Definition536 = @import("./mediacapture-streams/dictionary/MediaTrackConstraintSet-4f5dd595ae48.zig");
const Definition537 = @import("./mediacapture-streams/dictionary/MediaTrackSettings-f2b2acdf1a85.zig");
const Definition538 = @import("./mediacapture-streams/dictionary/MediaTrackSupportedConstraints-8f12e4cb8b98.zig");
const Definition539 = @import("./performance-measure-memory/dictionary/MemoryAttribution-6a57708a174d.zig");
const Definition540 = @import("./performance-measure-memory/dictionary/MemoryAttributionContainer-02331b7af911.zig");
const Definition541 = @import("./performance-measure-memory/dictionary/MemoryBreakdownEntry-fae9f7fa478e.zig");
const Definition542 = @import("./wasm-js-api/dictionary/MemoryDescriptor-cbe2253eeef1.zig");
const Definition543 = @import("./performance-measure-memory/dictionary/MemoryMeasurement-719223b50d10.zig");
const Definition544 = @import("./html/dictionary/MessageEventInit-043065a0bedc.zig");
const Definition545 = @import("./webmidi/dictionary/MIDIConnectionEventInit-12a81cb70c61.zig");
const Definition546 = @import("./webmidi/dictionary/MIDIMessageEventInit-825dfb90bd8f.zig");
const Definition547 = @import("./webmidi/dictionary/MIDIOptions-2d163d08e4f9.zig");
const Definition548 = @import("./webmidi/dictionary/MidiPermissionDescriptor-66a1d7dc41c3.zig");
const Definition549 = @import("./webnn/dictionary/MLArgMinMaxOptions-9ebae3825f89.zig");
const Definition550 = @import("./webnn/dictionary/MLBatchNormalizationOptions-113aa0704575.zig");
const Definition551 = @import("./webnn/dictionary/MLBatchNormalizationSupportLimits-e3dabd6d2611.zig");
const Definition552 = @import("./webnn/dictionary/MLBinarySupportLimits-a56234baccb9.zig");
const Definition553 = @import("./webnn/dictionary/MLClampOptions-af57dd6f11f1.zig");
const Definition554 = @import("./webnn/dictionary/MLConcatSupportLimits-dfa1d5ac9ddc.zig");
const Definition555 = @import("./webnn/dictionary/MLContextLostInfo-2ad9d6c01b6f.zig");
const Definition556 = @import("./webnn/dictionary/MLContextOptions-4e32000eef88.zig");
const Definition557 = @import("./webnn/dictionary/MLConv2dOptions-788917c4a4e4.zig");
const Definition558 = @import("./webnn/dictionary/MLConv2dSupportLimits-34ab0450ed9c.zig");
const Definition559 = @import("./webnn/dictionary/MLConvTranspose2dOptions-2bbdf6106c8d.zig");
const Definition560 = @import("./webnn/dictionary/MLCumulativeSumOptions-4a173bcba30b.zig");
const Definition561 = @import("./webnn/dictionary/MLEluOptions-d87178992d35.zig");
const Definition562 = @import("./webnn/dictionary/MLGatherOptions-ad0e62642116.zig");
const Definition563 = @import("./webnn/dictionary/MLGatherSupportLimits-d86eaa894526.zig");
const Definition564 = @import("./webnn/dictionary/MLGemmOptions-c20475bda2f8.zig");
const Definition565 = @import("./webnn/dictionary/MLGemmSupportLimits-e9fb7d24d439.zig");
const Definition566 = @import("./webnn/dictionary/MLGruCellOptions-ce630595d746.zig");
const Definition567 = @import("./webnn/dictionary/MLGruCellSupportLimits-b7907f5739ab.zig");
const Definition568 = @import("./webnn/dictionary/MLGruOptions-93c0db62a331.zig");
const Definition569 = @import("./webnn/dictionary/MLGruSupportLimits-cfb055e42475.zig");
const Definition570 = @import("./webnn/dictionary/MLHardSigmoidOptions-a919d97bf8ce.zig");
const Definition571 = @import("./webnn/dictionary/MLInstanceNormalizationOptions-a69c37dec7f9.zig");
const Definition572 = @import("./webnn/dictionary/MLLayerNormalizationOptions-999b62982e20.zig");
const Definition573 = @import("./webnn/dictionary/MLLeakyReluOptions-75e2860a0138.zig");
const Definition574 = @import("./webnn/dictionary/MLLinearOptions-b2bfa4969e57.zig");
const Definition575 = @import("./webnn/dictionary/MLLogicalNotSupportLimits-dc2210e2a15d.zig");
const Definition576 = @import("./webnn/dictionary/MLLstmCellOptions-e0e3fcfb2701.zig");
const Definition577 = @import("./webnn/dictionary/MLLstmCellSupportLimits-d56a32fd1beb.zig");
const Definition578 = @import("./webnn/dictionary/MLLstmOptions-0f56dc8bff92.zig");
const Definition579 = @import("./webnn/dictionary/MLLstmSupportLimits-920b1139430c.zig");
const Definition580 = @import("./webnn/dictionary/MLNormalizationSupportLimits-51d8f1ddb6be.zig");
const Definition581 = @import("./webnn/dictionary/MLOperandDescriptor-f3278d206eee.zig");
const Definition582 = @import("./webnn/dictionary/MLOperatorOptions-e764c044c33a.zig");
const Definition583 = @import("./webnn/dictionary/MLOpSupportLimits-c6b52b8fafbb.zig");
const Definition584 = @import("./webnn/dictionary/MLPadOptions-b055d47515e7.zig");
const Definition585 = @import("./webnn/dictionary/MLPool2dOptions-b2ee9180cdce.zig");
const Definition586 = @import("./webnn/dictionary/MLPreluSupportLimits-21f6eecd959f.zig");
const Definition587 = @import("./webnn/dictionary/MLQuantizeDequantizeLinearSupportLimits-0c52b80d5282.zig");
const Definition588 = @import("./webnn/dictionary/MLRankRange-1f84a45325b2.zig");
const Definition589 = @import("./webnn/dictionary/MLReduceOptions-54e57acd259b.zig");
const Definition590 = @import("./webnn/dictionary/MLResample2dOptions-d3243a68afc1.zig");
const Definition591 = @import("./webnn/dictionary/MLReverseOptions-6e255ca537fb.zig");
const Definition592 = @import("./webnn/dictionary/MLScatterOptions-1244529420ef.zig");
const Definition593 = @import("./webnn/dictionary/MLScatterSupportLimits-ca64d90e0ad5.zig");
const Definition594 = @import("./webnn/dictionary/MLSingleInputSupportLimits-7d08548e339e.zig");
const Definition595 = @import("./webnn/dictionary/MLSliceOptions-da29b3ba4c48.zig");
const Definition596 = @import("./webnn/dictionary/MLSplitOptions-44610a41823b.zig");
const Definition597 = @import("./webnn/dictionary/MLSplitSupportLimits-4ea2fe9d8b32.zig");
const Definition598 = @import("./webnn/dictionary/MLTensorDescriptor-636c0f392a26.zig");
const Definition599 = @import("./webnn/dictionary/MLTensorLimits-afd0a6c00722.zig");
const Definition600 = @import("./webnn/dictionary/MLTransposeOptions-2944f6a94ff9.zig");
const Definition601 = @import("./webnn/dictionary/MLTriangularOptions-608f71097b8c.zig");
const Definition602 = @import("./webnn/dictionary/MLWhereSupportLimits-72fa3fa538f3.zig");
const Definition603 = @import("./mediacapture-automation/dictionary/MockCameraConfiguration-37ce98fd1187.zig");
const Definition604 = @import("./mediacapture-automation/dictionary/MockCaptureDeviceConfiguration-a3ccb29347b5.zig");
const Definition605 = @import("./mediacapture-automation/dictionary/MockCapturePromptResultConfiguration-3b8c17041ee5.zig");
const Definition606 = @import("./mediacapture-automation/dictionary/MockMicrophoneConfiguration-d6acecb37e10.zig");
const Definition607 = @import("./webmcp/dictionary/ModelContextExecuteToolOptions-9621d339d23c.zig");
const Definition608 = @import("./webmcp/dictionary/ModelContextGetToolOptions-bf69a026d58b.zig");
const Definition609 = @import("./webmcp/dictionary/ModelContextRegisterToolOptions-288c57753ff1.zig");
const Definition610 = @import("./webmcp/dictionary/ModelContextTool-44d0afef0b6d.zig");
const Definition611 = @import("./wasm-js-api/dictionary/ModuleExportDescriptor-52372fade5df.zig");
const Definition612 = @import("./wasm-js-api/dictionary/ModuleImportDescriptor-569644cf4395.zig");
const Definition613 = @import("./pointerevents/dictionary/MouseEventInit-1848e1581aba.zig");
const Definition614 = @import("./service-workers/dictionary/MultiCacheQueryOptions-b2e3bc18643c.zig");
const Definition615 = @import("./direct-sockets/dictionary/MulticastGroupOptions-c0ab5cf242da.zig");
const Definition616 = @import("./direct-sockets/dictionary/MulticastMembership-35c2ab638d3a.zig");
const Definition617 = @import("./dom/dictionary/MutationObserverInit-d05b661750f4.zig");
const Definition618 = @import("./html/dictionary/NavigateEventInit-01bd456af13d.zig");
const Definition619 = @import("./html/dictionary/NavigationCurrentEntryChangeEventInit-445a4c593156.zig");
const Definition620 = @import("./css-nav/dictionary/NavigationEventInit-27670ef6514f.zig");
const Definition621 = @import("./html/dictionary/NavigationInterceptOptions-ae7bdcf5aab9.zig");
const Definition622 = @import("./html/dictionary/NavigationNavigateOptions-0d40d247d88f.zig");
const Definition623 = @import("./html/dictionary/NavigationOptions-061a51f5de59.zig");
const Definition624 = @import("./service-workers/dictionary/NavigationPreloadState-506858754046.zig");
const Definition625 = @import("./html/dictionary/NavigationReloadOptions-8f29508a4f3f.zig");
const Definition626 = @import("./html/dictionary/NavigationResult-c2e31cd59b9d.zig");
const Definition627 = @import("./html/dictionary/NavigationUpdateCurrentEntryOptions-1cf1875938c4.zig");
const Definition628 = @import("./ua-client-hints/dictionary/NavigatorUABrandVersion-caba4856faa7.zig");
const Definition629 = @import("./web-nfc/dictionary/NDEFMakeReadOnlyOptions-ca8fe003a616.zig");
const Definition630 = @import("./web-nfc/dictionary/NDEFMessageInit-7c27f5600c6b.zig");
const Definition631 = @import("./web-nfc/dictionary/NDEFReadingEventInit-ac6c499297b3.zig");
const Definition632 = @import("./web-nfc/dictionary/NDEFRecordInit-1b30496e9018.zig");
const Definition633 = @import("./web-nfc/dictionary/NDEFScanOptions-ccd264ab0daf.zig");
const Definition634 = @import("./web-nfc/dictionary/NDEFWriteOptions-60055be79535.zig");
const Definition635 = @import("./notifications/dictionary/NotificationAction-2499517ce8c5.zig");
const Definition636 = @import("./notifications/dictionary/NotificationEventInit-c78a072d2db2.zig");
const Definition637 = @import("./notifications/dictionary/NotificationOptions-c1c12c957683.zig");
const Definition638 = @import("./observable/dictionary/ObservableEventListenerOptions-b482e62589ce.zig");
const Definition639 = @import("./observable/dictionary/ObservableInspector-a3576c92d558.zig");
const Definition640 = @import("./webaudio/dictionary/OfflineAudioCompletionEventInit-2a08eb50a147.zig");
const Definition641 = @import("./webaudio/dictionary/OfflineAudioContextOptions-e7a9d0318d1f.zig");
const Definition642 = @import("./file-system-access/dictionary/OpenFilePickerOptions-66b8dc9a1bb3.zig");
const Definition643 = @import("./web-animations/dictionary/OptionalEffectTiming-db418593d5e7.zig");
const Definition644 = @import("./webcodecs-opus-codec-registration/dictionary/OpusEncoderConfig-3d5509abc376.zig");
const Definition645 = @import("./orientation-sensor/dictionary/OrientationSensorOptions-aadf3f131ad8.zig");
const Definition646 = @import("./webaudio/dictionary/OscillatorOptions-bb5aad8b2a83.zig");
const Definition647 = @import("./web-otp/dictionary/OTPCredentialRequestOptions-cc563f4ad792.zig");
const Definition648 = @import("./css-overscroll/dictionary/OverscrollEventInit-507391fc0992.zig");
const Definition649 = @import("./html/dictionary/PageRevealEventInit-550a951503c5.zig");
const Definition650 = @import("./html/dictionary/PageSwapEventInit-0f06fbb858b4.zig");
const Definition651 = @import("./html/dictionary/PageTransitionEventInit-8f98e699f88c.zig");
const Definition652 = @import("./css-paint-api/dictionary/PaintRenderingContext2DSettings-9180abd4f5c1.zig");
const Definition653 = @import("./webaudio/dictionary/PannerOptions-0acd8f163517.zig");
const Definition654 = @import("./html/dictionary/ParseHTMLUnsafeOptions-738941977f76.zig");
const Definition655 = @import("./credential-management/dictionary/PasswordCredentialData-0b30e3222cc8.zig");
const Definition656 = @import("./payment-request/dictionary/PayerErrors-c89fbadf5174.zig");
const Definition657 = @import("./payment-request/dictionary/PaymentCompleteDetails-d3cb256a65a4.zig");
const Definition658 = @import("./secure-payment-confirmation/dictionary/PaymentCredentialInstrument-939faa089c09.zig");
const Definition659 = @import("./payment-request/dictionary/PaymentCurrencyAmount-c4ec172fa76a.zig");
const Definition660 = @import("./payment-request/dictionary/PaymentDetailsBase-6a235da414e5.zig");
const Definition661 = @import("./payment-request/dictionary/PaymentDetailsInit-d5de59353adb.zig");
const Definition662 = @import("./payment-request/dictionary/PaymentDetailsModifier-e172abfa4d6b.zig");
const Definition663 = @import("./payment-request/dictionary/PaymentDetailsUpdate-12744426e15f.zig");
const Definition664 = @import("./secure-payment-confirmation/dictionary/PaymentEntityLogo-30675fe1cecd.zig");
const Definition665 = @import("./web-based-payment-handler/dictionary/PaymentHandlerResponse-eaae0196ee94.zig");
const Definition666 = @import("./payment-request/dictionary/PaymentItem-3d851556cc4a.zig");
const Definition667 = @import("./payment-request/dictionary/PaymentMethodChangeEventInit-bd713a799123.zig");
const Definition668 = @import("./payment-request/dictionary/PaymentMethodData-290cf0c77c14.zig");
const Definition669 = @import("./payment-request/dictionary/PaymentOptions-121a2d7592a4.zig");
const Definition670 = @import("./web-based-payment-handler/dictionary/PaymentRequestDetailsUpdate-57bd4bd18cf3.zig");
const Definition671 = @import("./web-based-payment-handler/dictionary/PaymentRequestEventInit-6e02e9b3be53.zig");
const Definition672 = @import("./payment-request/dictionary/PaymentRequestUpdateEventInit-40a37b606f98.zig");
const Definition673 = @import("./payment-request/dictionary/PaymentShippingOption-6b4549a33a1a.zig");
const Definition674 = @import("./payment-request/dictionary/PaymentValidationErrors-464671913793.zig");
const Definition675 = @import("./webcrypto/dictionary/Pbkdf2Params-ef6fa8c9c8c8.zig");
const Definition676 = @import("./user-timing/dictionary/PerformanceMarkOptions-3e94d44ae69f.zig");
const Definition677 = @import("./user-timing/dictionary/PerformanceMeasureOptions-3a3c079ccd74.zig");
const Definition678 = @import("./performance-timeline/dictionary/PerformanceObserverCallbackOptions-9d1b8b1250a4.zig");
const Definition679 = @import("./performance-timeline/dictionary/PerformanceObserverInit-ff225cb4e4e7.zig");
const Definition680 = @import("./periodic-background-sync/dictionary/PeriodicSyncEventInit-76802bd792dc.zig");
const Definition681 = @import("./webaudio/dictionary/PeriodicWaveConstraints-672b23c3f2d2.zig");
const Definition682 = @import("./webaudio/dictionary/PeriodicWaveOptions-64119ec6f211.zig");
const Definition683 = @import("./permissions/dictionary/PermissionDescriptor-a0e23b47cc71.zig");
const Definition684 = @import("./permissions/dictionary/PermissionSetParameters-2fd83925fc19.zig");
const Definition685 = @import("./image-capture/dictionary/PhotoCapabilities-d58388fb623f.zig");
const Definition686 = @import("./image-capture/dictionary/PhotoSettings-dac40745775d.zig");
const Definition687 = @import("./picture-in-picture/dictionary/PictureInPictureEventInit-9cf8d669a89f.zig");
const Definition688 = @import("./webcodecs/dictionary/PlaneLayout-09825f61d789.zig");
const Definition689 = @import("./image-capture/dictionary/Point2D-066448926785.zig");
const Definition690 = @import("./pointerevents/dictionary/PointerEventInit-93ad7342091c.zig");
const Definition691 = @import("./pointerlock/dictionary/PointerLockOptions-7258f3d8f562.zig");
const Definition692 = @import("./pointer-animations/dictionary/PointerTimelineOptions-1bf44be6ab42.zig");
const Definition693 = @import("./html/dictionary/PopStateEventInit-ae091e137fc6.zig");
const Definition694 = @import("./portals/dictionary/PortalActivateEventInit-5cacbd0986c2.zig");
const Definition695 = @import("./portals/dictionary/PortalActivateOptions-6b66bd489f2b.zig");
const Definition696 = @import("./geolocation/dictionary/PositionOptions-8b95f1c116da.zig");
const Definition697 = @import("./presentation-api/dictionary/PresentationConnectionAvailableEventInit-f77e7ef0dd07.zig");
const Definition698 = @import("./presentation-api/dictionary/PresentationConnectionCloseEventInit-571df1809c3c.zig");
const Definition699 = @import("./compute-pressure/dictionary/PressureObserverOptions-015768660861.zig");
const Definition700 = @import("./trust-token-api/dictionary/PrivateToken-5da4af4fa3f6.zig");
const Definition701 = @import("./js-self-profiling/dictionary/ProfilerFrame-8103ef622819.zig");
const Definition702 = @import("./js-self-profiling/dictionary/ProfilerInitOptions-601b556d1441.zig");
const Definition703 = @import("./js-self-profiling/dictionary/ProfilerSample-46ed2f9c22ae.zig");
const Definition704 = @import("./js-self-profiling/dictionary/ProfilerStack-605cd42c40be.zig");
const Definition705 = @import("./js-self-profiling/dictionary/ProfilerTrace-af80f6c440fc.zig");
const Definition706 = @import("./xhr/dictionary/ProgressEventInit-bec1ef0b6eab.zig");
const Definition707 = @import("./html/dictionary/PromiseRejectionEventInit-61edc0033924.zig");
const Definition708 = @import("./manifest-incubations/dictionary/PromptResponseObject-0dc8bdecde34.zig");
const Definition709 = @import("./proofreader-api/dictionary/ProofreadCorrection-712dc84fb4b7.zig");
const Definition710 = @import("./proofreader-api/dictionary/ProofreaderCreateCoreOptions-afd97c34400a.zig");
const Definition711 = @import("./proofreader-api/dictionary/ProofreaderCreateOptions-df13b0ecb32c.zig");
const Definition712 = @import("./proofreader-api/dictionary/ProofreaderProofreadOptions-2ef823c7604b.zig");
const Definition713 = @import("./proofreader-api/dictionary/ProofreadResult-4e19a053b006.zig");
const Definition714 = @import("./css-properties-values-api/dictionary/PropertyDefinition-e6189b95bc90.zig");
const Definition715 = @import("./webauthn/dictionary/PublicKeyCredentialCreationOptions-43721d243215.zig");
const Definition716 = @import("./webauthn/dictionary/PublicKeyCredentialCreationOptionsJSON-d66af771baf1.zig");
const Definition717 = @import("./webauthn/dictionary/PublicKeyCredentialDescriptor-c98d62f3daa7.zig");
const Definition718 = @import("./webauthn/dictionary/PublicKeyCredentialDescriptorJSON-1af041e778e0.zig");
const Definition719 = @import("./webauthn/dictionary/PublicKeyCredentialEntity-357af8f8f531.zig");
const Definition720 = @import("./webauthn/dictionary/PublicKeyCredentialParameters-11b27a0ac1e6.zig");
const Definition721 = @import("./webauthn/dictionary/PublicKeyCredentialRequestOptions-c07a7a8b993c.zig");
const Definition722 = @import("./webauthn/dictionary/PublicKeyCredentialRequestOptionsJSON-e116fcb566bb.zig");
const Definition723 = @import("./webauthn/dictionary/PublicKeyCredentialRpEntity-15a4aced692a.zig");
const Definition724 = @import("./webauthn/dictionary/PublicKeyCredentialUserEntity-9f29dbe45666.zig");
const Definition725 = @import("./webauthn/dictionary/PublicKeyCredentialUserEntityJSON-900975b99bd6.zig");
const Definition726 = @import("./digital-goods/dictionary/PurchaseDetails-de52c4887cbb.zig");
const Definition727 = @import("./push-api/dictionary/PushEventInit-798bde7bf670.zig");
const Definition728 = @import("./push-api/dictionary/PushPermissionDescriptor-b968c8f9febb.zig");
const Definition729 = @import("./push-api/dictionary/PushSubscriptionChangeEventInit-8a9fc05a2a73.zig");
const Definition730 = @import("./push-api/dictionary/PushSubscriptionJSON-c74479af8e83.zig");
const Definition731 = @import("./push-api/dictionary/PushSubscriptionKeys-6b3e099a67a2.zig");
const Definition732 = @import("./push-api/dictionary/PushSubscriptionOptionsInit-6a1d653055fb.zig");
const Definition733 = @import("./local-font-access/dictionary/QueryOptions-d0531302bc9b.zig");
const Definition734 = @import("./streams/dictionary/QueuingStrategy-08352fac3f2c.zig");
const Definition735 = @import("./streams/dictionary/QueuingStrategyInit-fefd3b8ba88e.zig");
const Definition736 = @import("./webidl/dictionary/QuotaExceededErrorOptions-2a3cdf712373.zig");
const Definition737 = @import("./streams/dictionary/ReadableStreamBYOBReaderReadOptions-7b4b57abaadc.zig");
const Definition738 = @import("./streams/dictionary/ReadableStreamGetReaderOptions-c65efb1fd3ee.zig");
const Definition739 = @import("./streams/dictionary/ReadableStreamIteratorOptions-66a332d1a0e5.zig");
const Definition740 = @import("./streams/dictionary/ReadableStreamReadResult-9ddf8bc13ab8.zig");
const Definition741 = @import("./streams/dictionary/ReadableWritablePair-5502362f34a4.zig");
const Definition742 = @import("./service-workers/dictionary/RegistrationOptions-ef12949bc4a8.zig");
const Definition743 = @import("./webauthn/dictionary/RegistrationResponseJSON-989ba1db1bad.zig");
const Definition744 = @import("./get-installed-related-apps/dictionary/RelatedApplication-3698eca4ee46.zig");
const Definition745 = @import("./reporting/dictionary/Report-896455c6333e.zig");
const Definition746 = @import("./reporting/dictionary/ReportBody-679dd9884f2c.zig");
const Definition747 = @import("./reporting/dictionary/ReportingObserverOptions-7d79ad4b45a9.zig");
const Definition748 = @import("./bluetooth/dictionary/RequestDeviceOptions-944b759dbfe6.zig");
const Definition749 = @import("./fetch/dictionary/RequestInit-51fd983e6fcb.zig");
const Definition750 = @import("./resize-observer/dictionary/ResizeObserverOptions-18e0f5157d0e.zig");
const Definition751 = @import("./fetch/dictionary/ResponseInit-05e2b496cd7c.zig");
const Definition752 = @import("./writing-assistance-apis/dictionary/RewriterCreateCoreOptions-3a4a81a29558.zig");
const Definition753 = @import("./writing-assistance-apis/dictionary/RewriterCreateOptions-e39814ef6eae.zig");
const Definition754 = @import("./writing-assistance-apis/dictionary/RewriterRewriteOptions-4e92fdbb80a2.zig");
const Definition755 = @import("./service-workers/dictionary/RouterCondition-793fdaadb439.zig");
const Definition756 = @import("./service-workers/dictionary/RouterRule-0dd42f76a506.zig");
const Definition757 = @import("./service-workers/dictionary/RouterSourceDict-aa9268aea2d3.zig");
const Definition758 = @import("./webcrypto/dictionary/RsaHashedImportParams-c35e2590a3cd.zig");
const Definition759 = @import("./webcrypto/dictionary/RsaHashedKeyAlgorithm-208bb6369d32.zig");
const Definition760 = @import("./webcrypto/dictionary/RsaHashedKeyGenParams-4db5dc15e6ab.zig");
const Definition761 = @import("./webcrypto/dictionary/RsaKeyAlgorithm-24608e76a2ca.zig");
const Definition762 = @import("./webcrypto/dictionary/RsaKeyGenParams-7d5177cd8011.zig");
const Definition763 = @import("./webcrypto/dictionary/RsaOaepParams-824d227b1b38.zig");
const Definition764 = @import("./webcrypto/dictionary/RsaOtherPrimesInfo-dfabb6ff24b7.zig");
const Definition765 = @import("./webcrypto/dictionary/RsaPssParams-2c9297b2da50.zig");
const Definition766 = @import("./webrtc/dictionary/RTCAnswerOptions-6b8e3d22d77f.zig");
const Definition767 = @import("./webrtc-stats/dictionary/RTCAudioPlayoutStats-3bff0bc04619.zig");
const Definition768 = @import("./webrtc-stats/dictionary/RTCAudioSourceStats-6e038365cdd1.zig");
const Definition769 = @import("./webrtc/dictionary/RTCCertificateExpiration-20a8992d1144.zig");
const Definition770 = @import("./webrtc-stats/dictionary/RTCCertificateStats-0fb8f536c56b.zig");
const Definition771 = @import("./webrtc-stats/dictionary/RTCCodecStats-1a3d89263fde.zig");
const Definition772 = @import("./webrtc/dictionary/RTCConfiguration-57e2c9b03edd.zig");
const Definition773 = @import("./webrtc/dictionary/RTCDataChannelEventInit-1f8a6ae25955.zig");
const Definition774 = @import("./webrtc/dictionary/RTCDataChannelInit-bb2873a574cf.zig");
const Definition775 = @import("./webrtc-stats/dictionary/RTCDataChannelStats-b8387ceb33e4.zig");
const Definition776 = @import("./webrtc-extensions/dictionary/RTCDiagnosticLoggingOptions-bbfd7e7e4b0d.zig");
const Definition777 = @import("./webrtc/dictionary/RTCDtlsFingerprint-9302813d945a.zig");
const Definition778 = @import("./webrtc/dictionary/RTCDTMFToneChangeEventInit-1bce7ca0f8d6.zig");
const Definition779 = @import("./webrtc-encoded-transform/dictionary/RTCEncodedAudioFrameMetadata-59c6067104c7.zig");
const Definition780 = @import("./webrtc-encoded-transform/dictionary/RTCEncodedAudioFrameOptions-db4803161282.zig");
const Definition781 = @import("./webrtc-encoded-transform/dictionary/RTCEncodedFrameMetadata-5ce7fa18109f.zig");
const Definition782 = @import("./webrtc-encoded-transform/dictionary/RTCEncodedVideoFrameMetadata-b9ac31d2cd01.zig");
const Definition783 = @import("./webrtc-encoded-transform/dictionary/RTCEncodedVideoFrameOptions-2af4553195ad.zig");
const Definition784 = @import("./webrtc-extensions/dictionary/RTCEncodingOptions-de07116d0fee.zig");
const Definition785 = @import("./webrtc/dictionary/RTCErrorEventInit-8814ef0e1493.zig");
const Definition786 = @import("./webrtc/dictionary/RTCErrorInit-4453edfc949d.zig");
const Definition787 = @import("./webrtc/dictionary/RTCIceCandidateInit-b249c737ce61.zig");
const Definition788 = @import("./webrtc-extensions/dictionary/RTCIceCandidatePairEventInit-2553b22987c9.zig");
const Definition789 = @import("./webrtc-stats/dictionary/RTCIceCandidatePairStats-d72142e00641.zig");
const Definition790 = @import("./webrtc-stats/dictionary/RTCIceCandidateStats-4e4df8e737aa.zig");
const Definition791 = @import("./webrtc-ice/dictionary/RTCIceGatherOptions-fea0e4e22c2b.zig");
const Definition792 = @import("./webrtc/dictionary/RTCIceParameters-293fb0710252.zig");
const Definition793 = @import("./webrtc/dictionary/RTCIceServer-8a533349318c.zig");
const Definition794 = @import("./webrtc-identity/dictionary/RTCIdentityAssertionResult-673ccfa3a889.zig");
const Definition795 = @import("./webrtc-identity/dictionary/RTCIdentityProvider-4cd7ca024a8b.zig");
const Definition796 = @import("./webrtc-identity/dictionary/RTCIdentityProviderDetails-813f4203cf9c.zig");
const Definition797 = @import("./webrtc-identity/dictionary/RTCIdentityProviderOptions-88ce2273362c.zig");
const Definition798 = @import("./webrtc-identity/dictionary/RTCIdentityValidationResult-01dd80ca6441.zig");
const Definition799 = @import("./webrtc-stats/dictionary/RTCInboundRtpStreamStats-560f0b061fa4.zig");
const Definition800 = @import("./webrtc/dictionary/RTCLocalIceCandidateInit-e0ce58c65293.zig");
const Definition801 = @import("./webrtc/dictionary/RTCLocalSessionDescriptionInit-41ace63062e6.zig");
const Definition802 = @import("./webrtc-stats/dictionary/RTCMediaSourceStats-11a64ac3d433.zig");
const Definition803 = @import("./webrtc/dictionary/RTCOfferAnswerOptions-eaaf85b4d470.zig");
const Definition804 = @import("./webrtc/dictionary/RTCOfferOptions-99708f04404b.zig");
const Definition805 = @import("./webrtc-stats/dictionary/RTCOutboundRtpStreamStats-300f557fd660.zig");
const Definition806 = @import("./webrtc/dictionary/RTCPeerConnectionIceErrorEventInit-6b8810efab90.zig");
const Definition807 = @import("./webrtc/dictionary/RTCPeerConnectionIceEventInit-78d20bc247a4.zig");
const Definition808 = @import("./webrtc-stats/dictionary/RTCPeerConnectionStats-613baeafca57.zig");
const Definition809 = @import("./webrtc-stats/dictionary/RTCReceivedRtpStreamStats-aeeebe642e6c.zig");
const Definition810 = @import("./webrtc-stats/dictionary/RTCRemoteInboundRtpStreamStats-4c55abc6be1d.zig");
const Definition811 = @import("./webrtc-stats/dictionary/RTCRemoteOutboundRtpStreamStats-dc5dcb96b10e.zig");
const Definition812 = @import("./webrtc-extensions/dictionary/RTCResolutionRestriction-af1805c2daa7.zig");
const Definition813 = @import("./webrtc/dictionary/RTCRtcpParameters-436700c6ed65.zig");
const Definition814 = @import("./webrtc/dictionary/RTCRtpCapabilities-6eaed1e6106b.zig");
const Definition815 = @import("./webrtc/dictionary/RTCRtpCodec-ce4655253b17.zig");
const Definition816 = @import("./webrtc/dictionary/RTCRtpCodecParameters-0edec73d07cc.zig");
const Definition817 = @import("./webrtc/dictionary/RTCRtpCodingParameters-18c12256a5fe.zig");
const Definition818 = @import("./webrtc/dictionary/RTCRtpContributingSource-284900c20ec0.zig");
const Definition819 = @import("./webrtc/dictionary/RTCRtpEncodingParameters-40e1e2ae61a2.zig");
const Definition820 = @import("./webrtc/dictionary/RTCRtpHeaderExtensionCapability-0a2d389a528f.zig");
const Definition821 = @import("./webrtc/dictionary/RTCRtpHeaderExtensionParameters-9a3ded6e4a00.zig");
const Definition822 = @import("./webrtc/dictionary/RTCRtpParameters-39ee2a9075e9.zig");
const Definition823 = @import("./webrtc/dictionary/RTCRtpReceiveParameters-6a823073a6dc.zig");
const Definition824 = @import("./webrtc/dictionary/RTCRtpSendParameters-10a80293c538.zig");
const Definition825 = @import("./webrtc-encoded-transform/dictionary/RTCRtpSFrameEncryptorOptions-c2b75f698a83.zig");
const Definition826 = @import("./webrtc-stats/dictionary/RTCRtpStreamStats-94c7b3a4548f.zig");
const Definition827 = @import("./webrtc/dictionary/RTCRtpSynchronizationSource-8c9c3ee44571.zig");
const Definition828 = @import("./webrtc/dictionary/RTCRtpTransceiverInit-9583d6123af5.zig");
const Definition829 = @import("./webrtc-stats/dictionary/RTCSentRtpStreamStats-c9dbbc0af2ce.zig");
const Definition830 = @import("./webrtc/dictionary/RTCSessionDescriptionInit-ad2f49470d45.zig");
const Definition831 = @import("./webrtc/dictionary/RTCSetParameterOptions-2f49e6abf572.zig");
const Definition832 = @import("./webrtc/dictionary/RTCStats-6459733ca9ba.zig");
const Definition833 = @import("./webrtc/dictionary/RTCTrackEventInit-006da7adf5e9.zig");
const Definition834 = @import("./webrtc-stats/dictionary/RTCTransportStats-f8fe5bfdc85d.zig");
const Definition835 = @import("./webrtc-stats/dictionary/RTCVideoSourceStats-36965f088d31.zig");
const Definition836 = @import("./html/dictionary/SanitizerAttributeNamespace-ca974f7697aa.zig");
const Definition837 = @import("./html/dictionary/SanitizerConfig-e6638e3f90f1.zig");
const Definition838 = @import("./html/dictionary/SanitizerElementNamespace-56c3967b0a10.zig");
const Definition839 = @import("./html/dictionary/SanitizerElementNamespaceWithAttributes-ea37e1fb661e.zig");
const Definition840 = @import("./html/dictionary/SanitizerProcessingInstruction-2a6fa48827e8.zig");
const Definition841 = @import("./file-system-access/dictionary/SaveFilePickerOptions-c9f426315c07.zig");
const Definition842 = @import("./scheduling-apis/dictionary/SchedulerPostTaskOptions-e15450ad06b4.zig");
const Definition843 = @import("./cssom-view/dictionary/ScrollIntoViewOptions-24559640b6ea.zig");
const Definition844 = @import("./cssom-view/dictionary/ScrollOptions-51d4bafe3795.zig");
const Definition845 = @import("./cssom-view/dictionary/ScrollResult-52db5abc6447.zig");
const Definition846 = @import("./scroll-animations/dictionary/ScrollTimelineOptions-376018fd5f4f.zig");
const Definition847 = @import("./cssom-view/dictionary/ScrollToOptions-21bea20fae2a.zig");
const Definition848 = @import("./secure-payment-confirmation/dictionary/SecurePaymentConfirmationRequest-aab3f76f3500.zig");
const Definition849 = @import("./csp/dictionary/SecurityPolicyViolationEventInit-d6949d3a69eb.zig");
const Definition850 = @import("./mediacapture-extensions/dictionary/Segment-42585b42a31b.zig");
const Definition851 = @import("./generic-sensor/dictionary/SensorErrorEventInit-ddb5c71cf9cf.zig");
const Definition852 = @import("./generic-sensor/dictionary/SensorOptions-10fc0daa158b.zig");
const Definition853 = @import("./serial/dictionary/SerialInputSignals-5bfdc47f8cc0.zig");
const Definition854 = @import("./serial/dictionary/SerialOptions-f51b9197a1eb.zig");
const Definition855 = @import("./serial/dictionary/SerialOutputSignals-7d5af196217e.zig");
const Definition856 = @import("./serial/dictionary/SerialPortFilter-ef53637b7351.zig");
const Definition857 = @import("./serial/dictionary/SerialPortInfo-2d9e02734c8c.zig");
const Definition858 = @import("./serial/dictionary/SerialPortRequestOptions-095d290b4697.zig");
const Definition859 = @import("./html/dictionary/SetHTMLOptions-4a37d05d04f2.zig");
const Definition860 = @import("./html/dictionary/SetHTMLUnsafeOptions-d6d66cc90fe7.zig");
const Definition861 = @import("./webrtc-encoded-transform/dictionary/SFrameTransformErrorEventInit-1a3e1db2ca53.zig");
const Definition862 = @import("./webrtc-encoded-transform/dictionary/SFrameTransformOptions-a638d0fd6fa5.zig");
const Definition863 = @import("./dom/dictionary/ShadowRootInit-572a6124f970.zig");
const Definition864 = @import("./web-share/dictionary/ShareData-72b049f9140a.zig");
const Definition865 = @import("./html/dictionary/SharedWorkerOptions-61dce5831c69.zig");
const Definition866 = @import("./html/dictionary/ShowPopoverOptions-7a1ad423f9ab.zig");
const Definition867 = @import("./web-smart-card/dictionary/SmartCardConnectionStatus-980f8855f03d.zig");
const Definition868 = @import("./web-smart-card/dictionary/SmartCardConnectOptions-a969ef01f2bb.zig");
const Definition869 = @import("./web-smart-card/dictionary/SmartCardConnectResult-4f9d545dce1f.zig");
const Definition870 = @import("./web-smart-card/dictionary/SmartCardErrorOptions-a208b5871d5c.zig");
const Definition871 = @import("./web-smart-card/dictionary/SmartCardGetStatusChangeOptions-1c51c3892894.zig");
const Definition872 = @import("./web-smart-card/dictionary/SmartCardReaderStateFlagsIn-185b7367a105.zig");
const Definition873 = @import("./web-smart-card/dictionary/SmartCardReaderStateFlagsOut-0e8d0eaf56ee.zig");
const Definition874 = @import("./web-smart-card/dictionary/SmartCardReaderStateIn-4adf7bf6032f.zig");
const Definition875 = @import("./web-smart-card/dictionary/SmartCardReaderStateOut-ee8941baca2c.zig");
const Definition876 = @import("./web-smart-card/dictionary/SmartCardTransactionOptions-de9e8ae19e97.zig");
const Definition877 = @import("./web-smart-card/dictionary/SmartCardTransmitOptions-32d608e3388c.zig");
const Definition878 = @import("./css-scroll-snap-2/dictionary/SnapEventInit-0640d2c8ccfe.zig");
const Definition879 = @import("./css-nav/dictionary/SpatialNavigationSearchOptions-c399b9f0f785.zig");
const Definition880 = @import("./speech-api/dictionary/SpeechRecognitionErrorEventInit-9b40b21ba997.zig");
const Definition881 = @import("./speech-api/dictionary/SpeechRecognitionEventInit-aca161a6200d.zig");
const Definition882 = @import("./speech-api/dictionary/SpeechRecognitionOptions-b34b6b2ab0ec.zig");
const Definition883 = @import("./speech-api/dictionary/SpeechSynthesisErrorEventInit-3d11343548b7.zig");
const Definition884 = @import("./speech-api/dictionary/SpeechSynthesisEventInit-fa1ce3843848.zig");
const Definition885 = @import("./css-view-transitions/dictionary/StartViewTransitionOptions-de74720643fe.zig");
const Definition886 = @import("./dom/dictionary/StaticRangeInit-bea1b6a152b7.zig");
const Definition887 = @import("./webaudio/dictionary/StereoPannerOptions-eca75d114162.zig");
const Definition888 = @import("./saa-non-cookie-storage/dictionary/StorageAccessTypes-ad30f7357707.zig");
const Definition889 = @import("./storage-buckets/dictionary/StorageBucketOptions-96656012a056.zig");
const Definition890 = @import("./storage/dictionary/StorageEstimate-929425b42700.zig");
const Definition891 = @import("./html/dictionary/StorageEventInit-ba05af4bb0bf.zig");
const Definition892 = @import("./streams/dictionary/StreamPipeOptions-fbe278e58af9.zig");
const Definition893 = @import("./html/dictionary/StructuredSerializeOptions-2824662112a6.zig");
const Definition894 = @import("./html/dictionary/SubmitEventInit-5f459325a9db.zig");
const Definition895 = @import("./observable/dictionary/SubscribeOptions-d1208a2f2bf9.zig");
const Definition896 = @import("./observable/dictionary/SubscriptionObserver-24290c64b4db.zig");
const Definition897 = @import("./writing-assistance-apis/dictionary/SummarizerCreateCoreOptions-880088cb7158.zig");
const Definition898 = @import("./writing-assistance-apis/dictionary/SummarizerCreateOptions-7f6f6f831fc3.zig");
const Definition899 = @import("./writing-assistance-apis/dictionary/SummarizerSummarizeOptions-b9b4a7f86bf9.zig");
const Definition900 = @import("./webcodecs/dictionary/SvcOutputMetadata-5dd2d8678a3b.zig");
const Definition901 = @import("./svg/dictionary/SVGBoundingBoxOptions-88edcf91f5a4.zig");
const Definition902 = @import("./svg-paths/dictionary/SVGPathDataSettings-35221a146b4b.zig");
const Definition903 = @import("./background-sync/dictionary/SyncEventInit-fea5546e56a4.zig");
const Definition904 = @import("./wasm-js-api/dictionary/TableDescriptor-4506a9250a5b.zig");
const Definition905 = @import("./wasm-js-api/dictionary/TagType-be60675e1489.zig");
const Definition906 = @import("./scheduling-apis/dictionary/TaskControllerInit-af55fe89c97d.zig");
const Definition907 = @import("./scheduling-apis/dictionary/TaskPriorityChangeEventInit-de47d72e4b00.zig");
const Definition908 = @import("./scheduling-apis/dictionary/TaskSignalAnyInit-0b502cfee41b.zig");
const Definition909 = @import("./direct-sockets/dictionary/TCPServerSocketOpenInfo-92273aeb1020.zig");
const Definition910 = @import("./direct-sockets/dictionary/TCPServerSocketOptions-3bce3a5f7e82.zig");
const Definition911 = @import("./direct-sockets/dictionary/TCPSocketOpenInfo-e3f590b891fb.zig");
const Definition912 = @import("./direct-sockets/dictionary/TCPSocketOptions-ea4b7fc55528.zig");
const Definition913 = @import("./encoding/dictionary/TextDecodeOptions-7785fb59f537.zig");
const Definition914 = @import("./encoding/dictionary/TextDecoderOptions-b42fc5d9f2b7.zig");
const Definition915 = @import("./text-detection-api/dictionary/TextDetectorCreateOptions-71aab5eb5e00.zig");
const Definition916 = @import("./text-detection-api/dictionary/TextDetectorOptions-30d53a4c8190.zig");
const Definition917 = @import("./encoding/dictionary/TextEncoderEncodeIntoResult-6530696eaedd.zig");
const Definition918 = @import("./edit-context/dictionary/TextFormatInit-84f97e9af557.zig");
const Definition919 = @import("./edit-context/dictionary/TextFormatUpdateEventInit-27269fb536a0.zig");
const Definition920 = @import("./edit-context/dictionary/TextUpdateEventInit-b8e11a0ab6cc.zig");
const Definition921 = @import("./web-animations-2/dictionary/TimelineRangeOffset-c302e04c8306.zig");
const Definition922 = @import("./html/dictionary/ToggleEventInit-e95c68fc13e1.zig");
const Definition923 = @import("./html/dictionary/TogglePopoverOptions-4426de4e06f7.zig");
const Definition924 = @import("./webauthn/dictionary/TokenBinding-c2f53276d33b.zig");
const Definition925 = @import("./webmcp/dictionary/ToolActivatedEventInit-075538e07796.zig");
const Definition926 = @import("./webmcp/dictionary/ToolAnnotations-a2cb8601a526.zig");
const Definition927 = @import("./webmcp/dictionary/ToolCancelEventInit-cc71ed94c88c.zig");
const Definition928 = @import("./webmcp/dictionary/ToolExecuteCallbackOptions-be1bdd4375c4.zig");
const Definition929 = @import("./touch-events/dictionary/TouchEventInit-057b582e99ae.zig");
const Definition930 = @import("./touch-events/dictionary/TouchInit-ab9aff595b1d.zig");
const Definition931 = @import("./html/dictionary/TrackEventInit-5ca98fc142b8.zig");
const Definition932 = @import("./streams/dictionary/Transformer-b415f8dea12d.zig");
const Definition933 = @import("./css-transitions/dictionary/TransitionEventInit-af6ecc0ad28c.zig");
const Definition934 = @import("./translation-api/dictionary/TranslatorCreateCoreOptions-286ca81adbcb.zig");
const Definition935 = @import("./translation-api/dictionary/TranslatorCreateOptions-ee8b651ed0ae.zig");
const Definition936 = @import("./translation-api/dictionary/TranslatorTranslateOptions-3bbc474b7a62.zig");
const Definition937 = @import("./trusted-types/dictionary/TrustedTypePolicyOptions-9e2f5786fd4e.zig");
const Definition938 = @import("./webcrypto-modern-algos/dictionary/TurboShakeParams-9135ad082c0e.zig");
const Definition939 = @import("./ua-client-hints/dictionary/UADataValues-c4685fa41c20.zig");
const Definition940 = @import("./ua-client-hints/dictionary/UALowEntropyJSON-a78d80bf630e.zig");
const Definition941 = @import("./direct-sockets/dictionary/UDPMessage-8b81492e40bd.zig");
const Definition942 = @import("./direct-sockets/dictionary/UDPSocketOpenInfo-1c8511c3fda5.zig");
const Definition943 = @import("./direct-sockets/dictionary/UDPSocketOptions-25b81ba38e00.zig");
const Definition944 = @import("./uievents/dictionary/UIEventInit-e412847f035d.zig");
const Definition945 = @import("./mediacapture-streams/dictionary/ULongRange-243680c2b8df.zig");
const Definition946 = @import("./streams/dictionary/UnderlyingSink-a514486c33f7.zig");
const Definition947 = @import("./streams/dictionary/UnderlyingSource-bdc87fa66f6c.zig");
const Definition948 = @import("./webauthn/dictionary/UnknownCredentialOptions-cbda43a4fec9.zig");
const Definition949 = @import("./urlpattern/dictionary/URLPatternComponentResult-13a05bd4dfe9.zig");
const Definition950 = @import("./urlpattern/dictionary/URLPatternInit-3067e997d34a.zig");
const Definition951 = @import("./urlpattern/dictionary/URLPatternOptions-24c6df842803.zig");
const Definition952 = @import("./urlpattern/dictionary/URLPatternResult-8f836b986c5b.zig");
const Definition953 = @import("./usb/dictionary/USBBlocklistEntry-6267dd7e0b7e.zig");
const Definition954 = @import("./usb/dictionary/USBConnectionEventInit-16f2a7c1f0e6.zig");
const Definition955 = @import("./usb/dictionary/USBControlTransferParameters-1682cb201758.zig");
const Definition956 = @import("./usb/dictionary/USBDeviceFilter-b83a98f2428f.zig");
const Definition957 = @import("./usb/dictionary/USBDeviceRequestOptions-64c828de6b0c.zig");
const Definition958 = @import("./usb/dictionary/USBPermissionDescriptor-ee5cc3bf58e0.zig");
const Definition959 = @import("./usb/dictionary/USBPermissionStorage-b94129949cae.zig");
const Definition960 = @import("./html/dictionary/ValidityStateFlags-7970d8d00bc2.zig");
const Definition961 = @import("./bluetooth/dictionary/ValueEventInit-1abce3aa5dd1.zig");
const Definition962 = @import("./webcodecs/dictionary/VideoColorSpaceInit-86e524536935.zig");
const Definition963 = @import("./media-capabilities/dictionary/VideoConfiguration-87031259a849.zig");
const Definition964 = @import("./webcodecs/dictionary/VideoDecoderConfig-86691efac82a.zig");
const Definition965 = @import("./webcodecs/dictionary/VideoDecoderInit-f833413a7c03.zig");
const Definition966 = @import("./webcodecs/dictionary/VideoDecoderSupport-d7106442828f.zig");
const Definition967 = @import("./webcodecs/dictionary/VideoEncoderConfig-2ffe85fea6b6.zig");
const Definition968 = @import("./webcodecs/dictionary/VideoEncoderEncodeOptions-9ccdf877d199.zig");
const Definition969 = @import("./webcodecs-av1-codec-registration/dictionary/VideoEncoderEncodeOptionsForAv1-2a21d9e3866a.zig");
const Definition970 = @import("./webcodecs-avc-codec-registration/dictionary/VideoEncoderEncodeOptionsForAvc-982b54fa262f.zig");
const Definition971 = @import("./webcodecs-hevc-codec-registration/dictionary/VideoEncoderEncodeOptionsForHevc-cac6a81642fe.zig");
const Definition972 = @import("./webcodecs-vp9-codec-registration/dictionary/VideoEncoderEncodeOptionsForVp9-d2fe8c0feff3.zig");
const Definition973 = @import("./webcodecs/dictionary/VideoEncoderInit-e3f3ded1264b.zig");
const Definition974 = @import("./webcodecs/dictionary/VideoEncoderSupport-e485a297d13f.zig");
const Definition975 = @import("./webcodecs/dictionary/VideoFrameBufferInit-2dd4e61108af.zig");
const Definition976 = @import("./video-rvfc/dictionary/VideoFrameCallbackMetadata-89a54d573aad.zig");
const Definition977 = @import("./webcodecs/dictionary/VideoFrameCopyToOptions-d80a1a74404f.zig");
const Definition978 = @import("./webcodecs/dictionary/VideoFrameInit-31671692c10c.zig");
const Definition979 = @import("./webcodecs/dictionary/VideoFrameMetadata-3157ba8f035a.zig");
const Definition980 = @import("./scroll-animations/dictionary/ViewTimelineOptions-cd33303d437a.zig");
const Definition981 = @import("./bluetooth/dictionary/WatchAdvertisementsOptions-7f6120c124b7.zig");
const Definition982 = @import("./webaudio/dictionary/WaveShaperOptions-a6688f48a08b.zig");
const Definition983 = @import("./wasm-js-api/dictionary/WebAssemblyCompileOptions-323fb5f144b8.zig");
const Definition984 = @import("./wasm-js-api/dictionary/WebAssemblyInstantiatedSource-b2127f9c1802.zig");
const Definition985 = @import("./webgl1/dictionary/WebGLContextAttributes-4f711c81ceb9.zig");
const Definition986 = @import("./webgl1/dictionary/WebGLContextEventInit-34e1942456f6.zig");
const Definition987 = @import("./install-element/dictionary/WebInstallResult-3992e346241c.zig");
const Definition988 = @import("./webtransport/dictionary/WebTransportCloseInfo-7e3c67a80672.zig");
const Definition989 = @import("./webtransport/dictionary/WebTransportConnectionStats-0f81cdc60b3e.zig");
const Definition990 = @import("./webtransport/dictionary/WebTransportDatagramStats-4c2c41f5a6c7.zig");
const Definition991 = @import("./webtransport/dictionary/WebTransportErrorOptions-db442f1c9299.zig");
const Definition992 = @import("./webtransport/dictionary/WebTransportHash-858c01500afe.zig");
const Definition993 = @import("./webtransport/dictionary/WebTransportOptions-33ef21ac5e65.zig");
const Definition994 = @import("./webtransport/dictionary/WebTransportReceiveStreamStats-e56d9377ba51.zig");
const Definition995 = @import("./webtransport/dictionary/WebTransportSendOptions-3850fc004dfb.zig");
const Definition996 = @import("./webtransport/dictionary/WebTransportSendStreamOptions-3373cb3ca773.zig");
const Definition997 = @import("./webtransport/dictionary/WebTransportSendStreamStats-4831c6187ab5.zig");
const Definition998 = @import("./pointerevents/dictionary/WheelEventInit-82996f46af80.zig");
const Definition999 = @import("./window-controls-overlay/dictionary/WindowControlsOverlayGeometryChangeEventInit-22a27b127d5f.zig");
const Definition1000 = @import("./html/dictionary/WindowPostMessageOptions-b3308cbeb621.zig");
const Definition1001 = @import("./webrtc-encoded-transform/dictionary/WorkerAndParameters-f1f11bf044d0.zig");
const Definition1002 = @import("./html/dictionary/WorkerOptions-c59b8baacdef.zig");
const Definition1003 = @import("./html/dictionary/WorkletOptions-fdd3d726fe1d.zig");
const Definition1004 = @import("./fs/dictionary/WriteParams-bf39e23ae92e.zig");
const Definition1005 = @import("./writing-assistance-apis/dictionary/WriterCreateCoreOptions-c2617aaa2f20.zig");
const Definition1006 = @import("./writing-assistance-apis/dictionary/WriterCreateOptions-9d5527fd4613.zig");
const Definition1007 = @import("./writing-assistance-apis/dictionary/WriterWriteOptions-bca9e2d0d5bd.zig");
const Definition1008 = @import("./webxrlayers/dictionary/XRCubeLayerInit-27debd395797.zig");
const Definition1009 = @import("./webxrlayers/dictionary/XRCylinderLayerInit-f7f77265a027.zig");
const Definition1010 = @import("./webxr-depth-sensing/dictionary/XRDepthStateInit-cfafc3fa2af6.zig");
const Definition1011 = @import("./webxr-dom-overlays/dictionary/XRDOMOverlayInit-367c4731ff87.zig");
const Definition1012 = @import("./webxr-dom-overlays/dictionary/XRDOMOverlayState-3fb3b3e5d380.zig");
const Definition1013 = @import("./webxrlayers/dictionary/XREquirectLayerInit-e5bf6b29a3a8.zig");
const Definition1014 = @import("./webxrlayers/dictionary/XRFisheyeLens-4c77b0d2013d.zig");
const Definition1015 = @import("./webxr-webgpu-binding/dictionary/XRGPUCubeLayerInit-7ee017a465f9.zig");
const Definition1016 = @import("./webxr-webgpu-binding/dictionary/XRGPUCylinderLayerInit-6aeb4a287f05.zig");
const Definition1017 = @import("./webxr-webgpu-binding/dictionary/XRGPUEquirectLayerInit-f666ad53f0c2.zig");
const Definition1018 = @import("./webxr-webgpu-binding/dictionary/XRGPULayerInit-28f2c432dfff.zig");
const Definition1019 = @import("./webxr-webgpu-binding/dictionary/XRGPUProjectionLayerInit-7bf5e20130fa.zig");
const Definition1020 = @import("./webxr-webgpu-binding/dictionary/XRGPUQuadLayerInit-7e71d5d4ae6f.zig");
const Definition1021 = @import("./webxr-hand-input/dictionary/XRHandTrackingStateInit-adcac3a76f79.zig");
const Definition1022 = @import("./webxr-hit-test/dictionary/XRHitTestOptionsInit-cfd26edffbcf.zig");
const Definition1023 = @import("./webxr/dictionary/XRInputSourceEventInit-8cba15b49094.zig");
const Definition1024 = @import("./webxr/dictionary/XRInputSourcesChangeEventInit-f584e80f46ca.zig");
const Definition1025 = @import("./webxrlayers/dictionary/XRLayerEventInit-75e5b002be95.zig");
const Definition1026 = @import("./webxrlayers/dictionary/XRLayerInit-333541954c79.zig");
const Definition1027 = @import("./webxr-lighting-estimation/dictionary/XRLightProbeInit-b747ff31d865.zig");
const Definition1028 = @import("./webxrlayers/dictionary/XRMediaCylinderLayerInit-6e1e1265e3f9.zig");
const Definition1029 = @import("./webxrlayers/dictionary/XRMediaEquirectLayerInit-db2e473e6b47.zig");
const Definition1030 = @import("./webxrlayers/dictionary/XRMediaFisheyeLayerInit-e8ed324a8c3f.zig");
const Definition1031 = @import("./webxrlayers/dictionary/XRMediaLayerInit-c9a109257ba3.zig");
const Definition1032 = @import("./webxrlayers/dictionary/XRMediaQuadLayerInit-024111c57998.zig");
const Definition1033 = @import("./webxr/dictionary/XRPermissionDescriptor-6f4819c8c775.zig");
const Definition1034 = @import("./webxrlayers/dictionary/XRProjectionLayerInit-3362f7efae6f.zig");
const Definition1035 = @import("./webxrlayers/dictionary/XRQuadLayerInit-a0b7e43dd8b0.zig");
const Definition1036 = @import("./webxr-hit-test/dictionary/XRRayDirectionInit-99d2b976ce5c.zig");
const Definition1037 = @import("./webxr/dictionary/XRReferenceSpaceEventInit-603e4af879b9.zig");
const Definition1038 = @import("./webxr/dictionary/XRRenderStateInit-e12b3b4a998b.zig");
const Definition1039 = @import("./webxr/dictionary/XRSessionEventInit-4eea73f1a990.zig");
const Definition1040 = @import("./webxr/dictionary/XRSessionInit-320b3305fee7.zig");
const Definition1041 = @import("./webxr/dictionary/XRSessionSupportedPermissionDescriptor-906e6fe60ed6.zig");
const Definition1042 = @import("./webxr-hit-test/dictionary/XRTransientInputHitTestOptionsInit-792dae3590f4.zig");
const Definition1043 = @import("./webxr/dictionary/XRVisibilityMaskChangeEventInit-c8c460db62ba.zig");
const Definition1044 = @import("./webxr/dictionary/XRWebGLLayerInit-7e0c8b59b2a7.zig");
const Definition1045 = @import("./webcodecs-aac-codec-registration/enum/AacBitstreamFormat-c5f02113f7db.zig");
const Definition1046 = @import("./accelerometer/enum/AccelerometerLocalCoordinateSystem-b01dd8c5fa74.zig");
const Definition1047 = @import("./geolocation-element/enum/ActivationBlockersMixinBlockerReason-85daa4c2cef1.zig");
const Definition1048 = @import("./wasm-js-api/enum/AddressType-72d310b8ba3a.zig");
const Definition1049 = @import("./webvtt/enum/AlignSetting-787e1498d67d.zig");
const Definition1050 = @import("./webcodecs/enum/AlphaOption-9538b819f4c8.zig");
const Definition1051 = @import("./web-animations/enum/AnimationPlayState-4a492197ec07.zig");
const Definition1052 = @import("./web-animations/enum/AnimationReplaceState-fb78552a5414.zig");
const Definition1053 = @import("./manifest-incubations/enum/AppBannerPromptOutcome-1bb6fdceaf8c.zig");
const Definition1054 = @import("./media-source/enum/AppendMode-a02e173410e4.zig");
const Definition1055 = @import("./wai-aria/enum/AriaNotifyPriority-7865ccc49c87.zig");
const Definition1056 = @import("./webauthn/enum/AttestationConveyancePreference-eb6cfaa745d0.zig");
const Definition1057 = @import("./attribution/enum/AttributionAggregationProtocol-03bb73c49360.zig");
const Definition1058 = @import("./webaudio/enum/AudioContextLatencyCategory-432ff2245a74.zig");
const Definition1059 = @import("./webaudio/enum/AudioContextRenderSizeCategory-df398d92ecf7.zig");
const Definition1060 = @import("./webaudio/enum/AudioContextState-c8a86fce41e8.zig");
const Definition1061 = @import("./webcodecs/enum/AudioSampleFormat-d778bd75023c.zig");
const Definition1062 = @import("./screen-capture/enum/AudioSelectionPreferenceEnum-1a87611651c6.zig");
const Definition1063 = @import("./audio-session/enum/AudioSessionState-4906f80fa0c7.zig");
const Definition1064 = @import("./audio-session/enum/AudioSessionType-d917b4a840fd.zig");
const Definition1065 = @import("./webaudio/enum/AudioSinkType-fa8dce03514f.zig");
const Definition1066 = @import("./webauthn/enum/AuthenticatorAttachment-fa82ff6d1b77.zig");
const Definition1067 = @import("./webauthn/enum/AuthenticatorTransport-d3af3f5e506d.zig");
const Definition1068 = @import("./webvtt/enum/AutoKeyword-c133f7078ef5.zig");
const Definition1069 = @import("./webaudio/enum/AutomationRate-5736639c1b9f.zig");
const Definition1070 = @import("./autoplay-detection/enum/AutoplayPolicy-b00e48a9a599.zig");
const Definition1071 = @import("./autoplay-detection/enum/AutoplayPolicyMediaType-7ba98ff9b786.zig");
const Definition1072 = @import("./writing-assistance-apis/enum/Availability-437d274be0a4.zig");
const Definition1073 = @import("./webcodecs-avc-codec-registration/enum/AvcBitstreamFormat-606d4a800252.zig");
const Definition1074 = @import("./background-fetch/enum/BackgroundFetchFailureReason-73e3af00d8ab.zig");
const Definition1075 = @import("./background-fetch/enum/BackgroundFetchResult-4673340baeaa.zig");
const Definition1076 = @import("./shape-detection-api/enum/BarcodeFormat-37e01f73f9d4.zig");
const Definition1077 = @import("./websockets/enum/BinaryType-56e8701f0b0c.zig");
const Definition1078 = @import("./webaudio/enum/BiquadFilterType-1166d1be6eab.zig");
const Definition1079 = @import("./mediastream-recording/enum/BitrateMode-70edeb9b250d.zig");
const Definition1080 = @import("./css-layout-api/enum/BlockFragmentationType-ed284522b504.zig");
const Definition1081 = @import("./css-layout-api/enum/BreakType-1a3c6732f5c2.zig");
const Definition1082 = @import("./html/enum/CanPlayTypeResult-f93bd7b4e300.zig");
const Definition1083 = @import("./html/enum/CanvasColorType-868691786758.zig");
const Definition1084 = @import("./html/enum/CanvasDirection-93e118e9b5ec.zig");
const Definition1085 = @import("./html/enum/CanvasFillRule-95e8f914fc3d.zig");
const Definition1086 = @import("./html/enum/CanvasFontKerning-7d853f433696.zig");
const Definition1087 = @import("./html/enum/CanvasFontStretch-0ecef07ea171.zig");
const Definition1088 = @import("./html/enum/CanvasFontVariantCaps-01e52f363ae9.zig");
const Definition1089 = @import("./html/enum/CanvasLineCap-36062bb8c870.zig");
const Definition1090 = @import("./html/enum/CanvasLineJoin-e04024ee009f.zig");
const Definition1091 = @import("./html/enum/CanvasTextAlign-fc8519dff5b9.zig");
const Definition1092 = @import("./html/enum/CanvasTextBaseline-192fcdc2eda5.zig");
const Definition1093 = @import("./html/enum/CanvasTextRendering-412a2665fce7.zig");
const Definition1094 = @import("./html/enum/CanvasToneMappingMode-08886f1638e0.zig");
const Definition1095 = @import("./mediacapture-handle-actions/enum/CaptureAction-40e7969b53e2.zig");
const Definition1096 = @import("./screen-capture/enum/CaptureStartFocusBehavior-1d103ea8687e.zig");
const Definition1097 = @import("./webaudio/enum/ChannelCountMode-742ea4a56bf8.zig");
const Definition1098 = @import("./webaudio/enum/ChannelInterpretation-9b71eb9d5cb8.zig");
const Definition1099 = @import("./css-layout-api/enum/ChildDisplayType-947054f6a50a.zig");
const Definition1100 = @import("./webauthn/enum/ClientCapability-083d807de8b8.zig");
const Definition1101 = @import("./page-lifecycle/enum/ClientLifecycleState-ba0712a1724a.zig");
const Definition1102 = @import("./service-workers/enum/ClientType-5f35fde67ae8.zig");
const Definition1103 = @import("./webcodecs/enum/CodecState-394d2ec35cf9.zig");
const Definition1104 = @import("./media-capabilities/enum/ColorGamut-5fc606722ac3.zig");
const Definition1105 = @import("./html/enum/ColorSpaceConversion-ad3f6c29496b.zig");
const Definition1106 = @import("./web-animations/enum/CompositeOperation-2601ff3cd36d.zig");
const Definition1107 = @import("./web-animations/enum/CompositeOperationOrAuto-ec918c00114c.zig");
const Definition1108 = @import("./compression/enum/CompressionFormat-d465cf0c28c4.zig");
const Definition1109 = @import("./connection-allowlists/enum/ConnectionAllowlistDisposition-a22eb3956cba.zig");
const Definition1110 = @import("./netinfo/enum/ConnectionType-b41bffd3662e.zig");
const Definition1111 = @import("./contact-picker/enum/ContactProperty-84b445720ef6.zig");
const Definition1112 = @import("./content-index/enum/ContentCategory-ac87fe92e680.zig");
const Definition1113 = @import("./cookiestore/enum/CookieSameSite-6f4a8c5411ee.zig");
const Definition1114 = @import("./proofreader-api/enum/CorrectionType-1bdfd95acf36.zig");
const Definition1115 = @import("./credential-management/enum/CredentialMediationRequirement-6eecd8f0e51c.zig");
const Definition1116 = @import("./credential-management/enum/CredentialUiMode-c89fd0d7a2e8.zig");
const Definition1117 = @import("./cssom-view/enum/CSSBoxType-f3a9830526a1.zig");
const Definition1118 = @import("./css-typed-om/enum/CSSMathOperator-0ddeac112ec3.zig");
const Definition1119 = @import("./css-typed-om/enum/CSSNumericBaseType-901cd16e49d7.zig");
const Definition1120 = @import("./screen-capture/enum/CursorCaptureConstraint-35d51cb708f4.zig");
const Definition1121 = @import("./device-posture/enum/DevicePostureType-d5457b69b55f.zig");
const Definition1122 = @import("./digital-credentials/enum/DigitalCredentialIssuanceProtocol-00d78d6d3d21.zig");
const Definition1123 = @import("./digital-credentials/enum/DigitalCredentialPresentationProtocol-7e177202c4e4.zig");
const Definition1124 = @import("./webvtt/enum/DirectionSetting-67269bb21c99.zig");
const Definition1125 = @import("./screen-capture/enum/DisplayCaptureSurfaceType-55689d372358.zig");
const Definition1126 = @import("./webaudio/enum/DistanceModelType-a0efb7ede899.zig");
const Definition1127 = @import("./html/enum/DocumentReadyState-3a90d19cf20f.zig");
const Definition1128 = @import("./html/enum/DocumentVisibilityState-3dbbc5445ef3.zig");
const Definition1129 = @import("./html/enum/DOMParserSupportedType-7a36a5604359.zig");
const Definition1130 = @import("./mediacapture-streams/enum/EchoCancellationModeEnum-cb2dd35bf8d5.zig");
const Definition1131 = @import("./netinfo/enum/EffectiveConnectionType-fd48d8b66792.zig");
const Definition1132 = @import("./webcodecs/enum/EncodedAudioChunkType-2445eb308481.zig");
const Definition1133 = @import("./webcodecs/enum/EncodedVideoChunkType-e8ce8ca75d97.zig");
const Definition1134 = @import("./fileapi/enum/EndingType-05e1923a7feb.zig");
const Definition1135 = @import("./media-source/enum/EndOfStreamError-f5555555115f.zig");
const Definition1136 = @import("./webextensions/enum/ExecutionWorld-cef37214d882.zig");
const Definition1137 = @import("./fenced-frame/enum/FenceReportingDestination-4eba30daff19.zig");
const Definition1138 = @import("./fs/enum/FileSystemHandleKind-0f815dc46765.zig");
const Definition1139 = @import("./file-system-access/enum/FileSystemPermissionMode-38f1e5d8f49f.zig");
const Definition1140 = @import("./image-capture/enum/FillLightMode-be36fd945515.zig");
const Definition1141 = @import("./web-animations-2/enum/FillMode-a2a54c455656.zig");
const Definition1142 = @import("./serial/enum/FlowControlType-73da0092a784.zig");
const Definition1143 = @import("./css-nav/enum/FocusableAreaSearchMode-ebb34fbb617b.zig");
const Definition1144 = @import("./css-font-loading/enum/FontFaceLoadStatus-4fcd02523561.zig");
const Definition1145 = @import("./css-font-loading/enum/FontFaceSetLoadStatus-4c4b548865ae.zig");
const Definition1146 = @import("./css-color-adjust/enum/ForcedColorsModeAutomationTheme-7c5203689a73.zig");
const Definition1147 = @import("./service-workers/enum/FrameType-2d37a06b41d6.zig");
const Definition1148 = @import("./fullscreen/enum/FullscreenKeyboardLock-7b77049eebd0.zig");
const Definition1149 = @import("./fullscreen/enum/FullscreenNavigationUI-7abf928bfad8.zig");
const Definition1150 = @import("./gamepad/enum/GamepadHapticEffectType-9dfa74c7a110.zig");
const Definition1151 = @import("./gamepad/enum/GamepadHapticsResult-c20bff001ff4.zig");
const Definition1152 = @import("./gamepad/enum/GamepadMappingType-8a89f4e45ac8.zig");
const Definition1153 = @import("./mediacapture-extensions/enum/GetUserMediaSemantics-68055d6c8d3e.zig");
const Definition1154 = @import("./webgpu/enum/GPUAddressMode-73a608e2aba8.zig");
const Definition1155 = @import("./webgpu/enum/GPUAutoLayoutMode-c1b4ee94f05a.zig");
const Definition1156 = @import("./webgpu/enum/GPUBlendFactor-2126df59207b.zig");
const Definition1157 = @import("./webgpu/enum/GPUBlendOperation-5b3951163a0a.zig");
const Definition1158 = @import("./webgpu/enum/GPUBufferBindingType-d60f3d0332b3.zig");
const Definition1159 = @import("./webgpu/enum/GPUBufferMapState-975c768e741d.zig");
const Definition1160 = @import("./webgpu/enum/GPUCanvasAlphaMode-720c9cb92b24.zig");
const Definition1161 = @import("./webgpu/enum/GPUCompareFunction-6706cc175bae.zig");
const Definition1162 = @import("./webgpu/enum/GPUCompilationMessageType-da7af0b1caaf.zig");
const Definition1163 = @import("./webgpu/enum/GPUCullMode-1388f5e0cccb.zig");
const Definition1164 = @import("./webgpu/enum/GPUDeviceLostReason-4f4b9bae8e24.zig");
const Definition1165 = @import("./webgpu/enum/GPUErrorFilter-f6cc2b7c94a7.zig");
const Definition1166 = @import("./webgpu/enum/GPUFeatureName-4e6710f3fad3.zig");
const Definition1167 = @import("./webgpu/enum/GPUFilterMode-6cf31567c5d6.zig");
const Definition1168 = @import("./webgpu/enum/GPUFrontFace-4c0cdfe5d5c5.zig");
const Definition1169 = @import("./webgpu/enum/GPUIndexFormat-8ec81eae2c41.zig");
const Definition1170 = @import("./webgpu/enum/GPULoadOp-80973a2f5464.zig");
const Definition1171 = @import("./webgpu/enum/GPUMipmapFilterMode-0e168590b2e0.zig");
const Definition1172 = @import("./webgpu/enum/GPUPipelineErrorReason-4d06ca6af7fb.zig");
const Definition1173 = @import("./webgpu/enum/GPUPowerPreference-a0fbb0904a5e.zig");
const Definition1174 = @import("./webgpu/enum/GPUPrimitiveTopology-19f0ee12434f.zig");
const Definition1175 = @import("./webgpu/enum/GPUQueryType-5be0153d7659.zig");
const Definition1176 = @import("./webgpu/enum/GPUSamplerBindingType-2fc70fb0ca4a.zig");
const Definition1177 = @import("./webgpu/enum/GPUStencilOperation-da6d08476e1b.zig");
const Definition1178 = @import("./webgpu/enum/GPUStorageTextureAccess-b892fe35f753.zig");
const Definition1179 = @import("./webgpu/enum/GPUStoreOp-b8ee58781bb1.zig");
const Definition1180 = @import("./webgpu/enum/GPUTextureAspect-2c6ac3f0a4d6.zig");
const Definition1181 = @import("./webgpu/enum/GPUTextureDimension-3def1f710fd2.zig");
const Definition1182 = @import("./webgpu/enum/GPUTextureFormat-be27f93bf1cd.zig");
const Definition1183 = @import("./webgpu/enum/GPUTextureSampleType-7d3ebad48f54.zig");
const Definition1184 = @import("./webgpu/enum/GPUTextureViewDimension-6f83418c5b41.zig");
const Definition1185 = @import("./webgpu/enum/GPUVertexFormat-9d9b46dd1aad.zig");
const Definition1186 = @import("./webgpu/enum/GPUVertexStepMode-931e0f0a09ec.zig");
const Definition1187 = @import("./gyroscope/enum/GyroscopeLocalCoordinateSystem-58e1045e7c96.zig");
const Definition1188 = @import("./handwriting-recognition/enum/HandwritingInputType-45774607104c.zig");
const Definition1189 = @import("./handwriting-recognition/enum/HandwritingRecognitionType-ee2b2d0fa567.zig");
const Definition1190 = @import("./webcodecs/enum/HardwareAcceleration-eb7e6724d5ec.zig");
const Definition1191 = @import("./media-capabilities/enum/HdrMetadataType-7f95517c7893.zig");
const Definition1192 = @import("./webcodecs-hevc-codec-registration/enum/HevcBitstreamFormat-758d96fc9da3.zig");
const Definition1193 = @import("./hid/enum/HIDUnitSystem-aa5b7525b93d.zig");
const Definition1194 = @import("./css-highlight-api/enum/HighlightType-290ffa93114d.zig");
const Definition1195 = @import("./mediacapture-extensions/enum/HumanFaceDetectionModeEnum-21e30c8f6d9c.zig");
const Definition1196 = @import("./indexeddb/enum/IDBCursorDirection-984436ee8d8c.zig");
const Definition1197 = @import("./indexeddb/enum/IDBRequestReadyState-86feeb3d600f.zig");
const Definition1198 = @import("./indexeddb/enum/IDBTransactionDurability-67a02163930d.zig");
const Definition1199 = @import("./indexeddb/enum/IDBTransactionMode-3c7137dc32b3.zig");
const Definition1200 = @import("./fedcm/enum/IdentityCredentialRequestOptionsContext-719506fe9278.zig");
const Definition1201 = @import("./fedcm/enum/IdentityCredentialRequestOptionsMode-b3ca2ac8e85f.zig");
const Definition1202 = @import("./html/enum/ImageDataPixelFormat-2e76261003ec.zig");
const Definition1203 = @import("./html/enum/ImageOrientation-31378abe74e0.zig");
const Definition1204 = @import("./html/enum/ImageSmoothingQuality-ed6d673fdced.zig");
const Definition1205 = @import("./wasm-js-api/enum/ImportExportKind-e9712d3afe9b.zig");
const Definition1206 = @import("./install-element/enum/InstallResult-346745023e93.zig");
const Definition1207 = @import("./local-network-access/enum/IPAddressSpace-66e0aa470574.zig");
const Definition1208 = @import("./digital-goods/enum/ItemType-758efce9a132.zig");
const Definition1209 = @import("./web-animations-2/enum/IterationCompositeOperation-9221128ef3b1.zig");
const Definition1210 = @import("./json-ld-framing/enum/JsonLdEmbed-263f0e0e6baa.zig");
const Definition1211 = @import("./json-ld-api/enum/JsonLdErrorCode-d504fe9fa5af.zig");
const Definition1212 = @import("./json-ld-framing/enum/JsonLdFramingErrorCode-7244e7ea8b89.zig");
const Definition1213 = @import("./webcrypto-modern-algos/enum/KeyFormat-e4f99f963b0f.zig");
const Definition1214 = @import("./webcrypto/enum/KeyType-5d79ebdaaf53.zig");
const Definition1215 = @import("./webcrypto-modern-algos/enum/KeyUsage-5638d033ada4.zig");
const Definition1216 = @import("./shape-detection-api/enum/LandmarkType-e83137bdf26c.zig");
const Definition1217 = @import("./prompt-api/enum/LanguageModelMessageRole-000b90f629b5.zig");
const Definition1218 = @import("./prompt-api/enum/LanguageModelMessageType-1d74e103ffba.zig");
const Definition1219 = @import("./prompt-api/enum/LanguageModelSamplingMode-fe1d5b53baca.zig");
const Definition1220 = @import("./prompt-api/enum/LanguageModelToolResultType-6aafa7d887b6.zig");
const Definition1221 = @import("./webauthn/enum/LargeBlobSupport-536556b5e44e.zig");
const Definition1222 = @import("./webcodecs/enum/LatencyMode-6320247a9db8.zig");
const Definition1223 = @import("./css-layout-api/enum/LayoutSizingMode-29362b3f7961.zig");
const Definition1224 = @import("./webvtt/enum/LineAlignSetting-ce73b76842f9.zig");
const Definition1225 = @import("./web-locks/enum/LockMode-3a7727302bad.zig");
const Definition1226 = @import("./login-status/enum/LoginStatus-a9ea8bc4d137.zig");
const Definition1227 = @import("./magnetometer/enum/MagnetometerLocalCoordinateSystem-c5487d7d11a8.zig");
const Definition1228 = @import("./webaudio/enum/MakeupGainOptions-b022167eece7.zig");
const Definition1229 = @import("./media-capabilities/enum/MediaDecodingType-7bb2730e89fa.zig");
const Definition1230 = @import("./mediacapture-streams/enum/MediaDeviceKind-101d393070b4.zig");
const Definition1231 = @import("./media-capabilities/enum/MediaEncodingType-4834822d81b0.zig");
const Definition1232 = @import("./encrypted-media/enum/MediaKeyMessageType-15eef0729fd8.zig");
const Definition1233 = @import("./encrypted-media/enum/MediaKeySessionClosedReason-acd72bc6e7a8.zig");
const Definition1234 = @import("./encrypted-media/enum/MediaKeySessionType-9f71e17ebecc.zig");
const Definition1235 = @import("./encrypted-media/enum/MediaKeysRequirement-f7cdf50d63bb.zig");
const Definition1236 = @import("./encrypted-media/enum/MediaKeyStatus-a2389fb0a34a.zig");
const Definition1237 = @import("./mediasession/enum/MediaSessionAction-e42f8f322492.zig");
const Definition1238 = @import("./mediasession/enum/MediaSessionEnterPictureInPictureReason-9030760456ed.zig");
const Definition1239 = @import("./mediasession/enum/MediaSessionPlaybackState-7b9f3718fab1.zig");
const Definition1240 = @import("./mediacapture-streams/enum/MediaStreamTrackState-aee9d95589a6.zig");
const Definition1241 = @import("./image-capture/enum/MeteringMode-dd25243ccfdb.zig");
const Definition1242 = @import("./webmidi/enum/MIDIPortConnectionState-56f43cd547c8.zig");
const Definition1243 = @import("./webmidi/enum/MIDIPortDeviceState-509090bb63e1.zig");
const Definition1244 = @import("./webmidi/enum/MIDIPortType-09d004ea1d58.zig");
const Definition1245 = @import("./webnn/enum/MLConv2dFilterOperandLayout-1d037bd20582.zig");
const Definition1246 = @import("./webnn/enum/MLConvTranspose2dFilterOperandLayout-635abed320d5.zig");
const Definition1247 = @import("./webnn/enum/MLGruWeightLayout-092c6ee037df.zig");
const Definition1248 = @import("./webnn/enum/MLInputOperandLayout-65262c056cc0.zig");
const Definition1249 = @import("./webnn/enum/MLInterpolationMode-5b54978f6441.zig");
const Definition1250 = @import("./webnn/enum/MLLstmWeightLayout-600767a7041d.zig");
const Definition1251 = @import("./webnn/enum/MLOperandDataType-f2cae558798e.zig");
const Definition1252 = @import("./webnn/enum/MLPaddingMode-0e2488a102d4.zig");
const Definition1253 = @import("./webnn/enum/MLPowerPreference-6465284594fc.zig");
const Definition1254 = @import("./webnn/enum/MLRecurrentNetworkActivation-fab63561f8fa.zig");
const Definition1255 = @import("./webnn/enum/MLRecurrentNetworkDirection-23dc887b9777.zig");
const Definition1256 = @import("./webnn/enum/MLRoundingType-29043dc6e430.zig");
const Definition1257 = @import("./mediacapture-automation/enum/MockCapturePromptResult-d19508da02db.zig");
const Definition1258 = @import("./screen-capture/enum/MonitorTypeSurfacesEnum-b2ed3d78896f.zig");
const Definition1259 = @import("./html/enum/NavigationFocusReset-b270e03e0428.zig");
const Definition1260 = @import("./html/enum/NavigationHistoryBehavior-3c7681eaeb91.zig");
const Definition1261 = @import("./html/enum/NavigationScrollBehavior-457b98e7a1d2.zig");
const Definition1262 = @import("./navigation-timing/enum/NavigationTimingType-473f8eb0cf4d.zig");
const Definition1263 = @import("./html/enum/NavigationType-f30efafb7884.zig");
const Definition1264 = @import("./notifications/enum/NotificationDirection-aa0f1b4f57ec.zig");
const Definition1265 = @import("./notifications/enum/NotificationPermission-9c5cc29f3225.zig");
const Definition1266 = @import("./html/enum/OffscreenRenderingContextId-4a5942488993.zig");
const Definition1267 = @import("./fenced-frame/enum/OpaqueProperty-9db2824a4cee.zig");
const Definition1268 = @import("./trust-token-api/enum/OperationType-7606f1a080fe.zig");
const Definition1269 = @import("./webcodecs-opus-codec-registration/enum/OpusApplication-aedce921a6e0.zig");
const Definition1270 = @import("./webcodecs-opus-codec-registration/enum/OpusBitstreamFormat-679f46d87fb1.zig");
const Definition1271 = @import("./webcodecs-opus-codec-registration/enum/OpusSignal-26126acd051f.zig");
const Definition1272 = @import("./screen-orientation/enum/OrientationLockType-c3832869cc51.zig");
const Definition1273 = @import("./orientation-sensor/enum/OrientationSensorLocalCoordinateSystem-71a41dd242cb.zig");
const Definition1274 = @import("./screen-orientation/enum/OrientationType-d3e793107c52.zig");
const Definition1275 = @import("./webaudio/enum/OscillatorType-3c49364a2822.zig");
const Definition1276 = @import("./web-otp/enum/OTPCredentialTransportType-b3ad8101e034.zig");
const Definition1277 = @import("./webaudio/enum/OverSampleType-3a4736ed5987.zig");
const Definition1278 = @import("./webaudio/enum/PanningModelType-8eca8bf0a770.zig");
const Definition1279 = @import("./serial/enum/ParityType-a1243e4bdd7e.zig");
const Definition1280 = @import("./payment-request/enum/PaymentComplete-e116eae7f1b9.zig");
const Definition1281 = @import("./web-based-payment-handler/enum/PaymentDelegation-68a589e99834.zig");
const Definition1282 = @import("./payment-request/enum/PaymentShippingType-79b66f0c93bb.zig");
const Definition1283 = @import("./writing-assistance-apis/enum/PerformancePreference-eda9fcda1be4.zig");
const Definition1284 = @import("./navigation-timing/enum/PerformanceTimingConfidenceValue-47c6e2707f7a.zig");
const Definition1285 = @import("./permissions/enum/PermissionState-67fe0fa9aa0f.zig");
const Definition1286 = @import("./web-animations/enum/PlaybackDirection-8b66bfc040df.zig");
const Definition1287 = @import("./pointer-animations/enum/PointerAxis-90374b464c21.zig");
const Definition1288 = @import("./webvtt/enum/PositionAlignSetting-d815573871b6.zig");
const Definition1289 = @import("./html/enum/PredefinedColorSpace-289501090b63.zig");
const Definition1290 = @import("./html/enum/PremultiplyAlpha-09a5566547dd.zig");
const Definition1291 = @import("./presentation-api/enum/PresentationConnectionCloseReason-7071838b4497.zig");
const Definition1292 = @import("./presentation-api/enum/PresentationConnectionState-01ac42f2b03a.zig");
const Definition1293 = @import("./clipboard-apis/enum/PresentationStyle-9ea77e3fec3e.zig");
const Definition1294 = @import("./compute-pressure/enum/PressureSource-0798e396a862.zig");
const Definition1295 = @import("./compute-pressure/enum/PressureState-6906fa69eaf7.zig");
const Definition1296 = @import("./js-self-profiling/enum/ProfilerMarker-484cfd773b73.zig");
const Definition1297 = @import("./webauthn/enum/PublicKeyCredentialHint-f4965cd1479f.zig");
const Definition1298 = @import("./webauthn/enum/PublicKeyCredentialType-6f93e12b7fc7.zig");
const Definition1299 = @import("./push-api/enum/PushEncryptionKeyName-efbf7037620c.zig");
const Definition1300 = @import("./streams/enum/ReadableStreamReaderMode-50954506e5e2.zig");
const Definition1301 = @import("./streams/enum/ReadableStreamType-d655b8a08e48.zig");
const Definition1302 = @import("./media-source/enum/ReadyState-d461f62feb21.zig");
const Definition1303 = @import("./mediastream-recording/enum/RecordingState-c99e71d03c2c.zig");
const Definition1304 = @import("./image-capture/enum/RedEyeReduction-9841a44d84b2.zig");
const Definition1305 = @import("./referrer-policy/enum/ReferrerPolicy-8b743c33e5b5.zig");
const Definition1306 = @import("./trust-token-api/enum/RefreshPolicy-2d817d32c3b2.zig");
const Definition1307 = @import("./remote-playback/enum/RemotePlaybackState-e7349f820427.zig");
const Definition1308 = @import("./resource-timing/enum/RenderBlockingStatusType-96706adaa411.zig");
const Definition1309 = @import("./fetch/enum/RequestCache-bad2ee2e3cfe.zig");
const Definition1310 = @import("./fetch/enum/RequestCredentials-4abfbb6bc143.zig");
const Definition1311 = @import("./fetch/enum/RequestDestination-9bc9844187f3.zig");
const Definition1312 = @import("./fetch/enum/RequestDuplex-9ee478226d30.zig");
const Definition1313 = @import("./fetch/enum/RequestMode-75bc038264ad.zig");
const Definition1314 = @import("./fetch/enum/RequestPriority-e92be9d3016a.zig");
const Definition1315 = @import("./fetch/enum/RequestRedirect-11904c3464b4.zig");
const Definition1316 = @import("./webauthn/enum/ResidentKeyRequirement-b92699ec3f77.zig");
const Definition1317 = @import("./resize-observer/enum/ResizeObserverBoxOptions-e170ac77034a.zig");
const Definition1318 = @import("./html/enum/ResizeQuality-4f8d6dfc6d34.zig");
const Definition1319 = @import("./fetch/enum/ResponseType-66a2476f85eb.zig");
const Definition1320 = @import("./writing-assistance-apis/enum/RewriterFormat-c30732cb064a.zig");
const Definition1321 = @import("./writing-assistance-apis/enum/RewriterLength-cc474fecffe0.zig");
const Definition1322 = @import("./writing-assistance-apis/enum/RewriterTone-1e3829b36f6b.zig");
const Definition1323 = @import("./service-workers/enum/RouterSourceEnum-af10a971da1e.zig");
const Definition1324 = @import("./webrtc/enum/RTCBundlePolicy-adf43ac250ad.zig");
const Definition1325 = @import("./webrtc-extensions/enum/RTCConfigurationTargetLatency-3091f885f840.zig");
const Definition1326 = @import("./webrtc/enum/RTCDataChannelState-291bbfb6cde4.zig");
const Definition1327 = @import("./mst-content-hint/enum/RTCDegradationPreference-1efe1dee61a1.zig");
const Definition1328 = @import("./webrtc-stats/enum/RTCDtlsRole-4b44168ff3bb.zig");
const Definition1329 = @import("./webrtc/enum/RTCDtlsTransportState-619881e2af70.zig");
const Definition1330 = @import("./webrtc/enum/RTCErrorDetailType-f6a57153988e.zig");
const Definition1331 = @import("./webrtc-identity/enum/RTCErrorDetailTypeIdp-c49c3aac621c.zig");
const Definition1332 = @import("./webrtc/enum/RTCIceCandidateType-3127b0cbfef1.zig");
const Definition1333 = @import("./webrtc/enum/RTCIceComponent-3aade03cef51.zig");
const Definition1334 = @import("./webrtc/enum/RTCIceConnectionState-fbff58818139.zig");
const Definition1335 = @import("./webrtc/enum/RTCIceGathererState-8f726c462679.zig");
const Definition1336 = @import("./webrtc/enum/RTCIceGatheringState-77d24ece25a7.zig");
const Definition1337 = @import("./webrtc/enum/RTCIceProtocol-0712aef4c8d5.zig");
const Definition1338 = @import("./webrtc/enum/RTCIceRole-f3dd720e3b24.zig");
const Definition1339 = @import("./webrtc/enum/RTCIceServerTransportProtocol-495ef0f49ffb.zig");
const Definition1340 = @import("./webrtc/enum/RTCIceTcpCandidateType-482ff6523679.zig");
const Definition1341 = @import("./webrtc/enum/RTCIceTransportPolicy-e5fee9903ae1.zig");
const Definition1342 = @import("./webrtc/enum/RTCIceTransportState-a32c3a45a0fe.zig");
const Definition1343 = @import("./webrtc/enum/RTCPeerConnectionState-268bf256746c.zig");
const Definition1344 = @import("./webrtc-priority/enum/RTCPriorityType-94c4a1f35678.zig");
const Definition1345 = @import("./webrtc-stats/enum/RTCQualityLimitationReason-bbef7b2385e1.zig");
const Definition1346 = @import("./webrtc/enum/RTCRtcpMuxPolicy-f427a77d901b.zig");
const Definition1347 = @import("./webrtc-extensions/enum/RTCRtpHeaderEncryptionPolicy-aad12d09e7cf.zig");
const Definition1348 = @import("./webrtc-encoded-transform/enum/RTCRtpScriptTransformType-a69fd466e465.zig");
const Definition1349 = @import("./webrtc/enum/RTCRtpTransceiverDirection-f100a7fa87b3.zig");
const Definition1350 = @import("./webrtc/enum/RTCSctpTransportState-bd1736ff88b3.zig");
const Definition1351 = @import("./webrtc/enum/RTCSdpType-09f1a439ba9a.zig");
const Definition1352 = @import("./webrtc/enum/RTCSignalingState-9db2db4dd669.zig");
const Definition1353 = @import("./webrtc-stats/enum/RTCStatsIceCandidatePairState-2ca919f6c6b8.zig");
const Definition1354 = @import("./webrtc-stats/enum/RTCStatsType-565da314fd3c.zig");
const Definition1355 = @import("./webextensions/enum/RunAt-0252f913b603.zig");
const Definition1356 = @import("./service-workers/enum/RunningStatus-49b1115e2a57.zig");
const Definition1357 = @import("./saa-non-cookie-storage/enum/SameSiteCookiesType-761a90d57e3b.zig");
const Definition1358 = @import("./html/enum/SanitizerPresets-cdbdd0caced3.zig");
const Definition1359 = @import("./idle-detection/enum/ScreenIdleState-c1cd50677dfa.zig");
const Definition1360 = @import("./csp-next/enum/ScriptingPolicyViolationType-b010064ae0de.zig");
const Definition1361 = @import("./long-animation-frames/enum/ScriptInvokerType-c9b93998903f.zig");
const Definition1362 = @import("./long-animation-frames/enum/ScriptWindowAttribution-054413259f73.zig");
const Definition1363 = @import("./scroll-animations/enum/ScrollAxis-62b9001df704.zig");
const Definition1364 = @import("./cssom-view/enum/ScrollBehavior-67e2995cfe22.zig");
const Definition1365 = @import("./cssom-view/enum/ScrollIntoViewContainer-df5eaf54a7bc.zig");
const Definition1366 = @import("./cssom-view/enum/ScrollLogicalPosition-4946b287ca4e.zig");
const Definition1367 = @import("./html/enum/ScrollRestoration-cabbe32d3fdb.zig");
const Definition1368 = @import("./webvtt/enum/ScrollSetting-718f0f356208.zig");
const Definition1369 = @import("./secure-payment-confirmation/enum/SecurePaymentConfirmationAvailability-c53e9525af8d.zig");
const Definition1370 = @import("./secure-payment-confirmation/enum/SecurePaymentConfirmationCapability-f0e57b267991.zig");
const Definition1371 = @import("./csp/enum/SecurityPolicyViolationEventDisposition-1a61a00451b1.zig");
const Definition1372 = @import("./mediacapture-extensions/enum/SegmentType-245294e72d89.zig");
const Definition1373 = @import("./html/enum/SelectionMode-22656da86531.zig");
const Definition1374 = @import("./screen-capture/enum/SelfCapturePreferenceEnum-2e7abb43557a.zig");
const Definition1375 = @import("./service-workers/enum/ServiceWorkerState-547973469109.zig");
const Definition1376 = @import("./service-workers/enum/ServiceWorkerUpdateViaCache-b9e4f620dcd6.zig");
const Definition1377 = @import("./webrtc-encoded-transform/enum/SFrameCipherSuite-000f01a3154c.zig");
const Definition1378 = @import("./webrtc-encoded-transform/enum/SFrameTransformErrorEventType-3beca8f78516.zig");
const Definition1379 = @import("./webrtc-encoded-transform/enum/SFrameType-a12b006eb643.zig");
const Definition1380 = @import("./dom/enum/ShadowRootMode-5b7e8099f785.zig");
const Definition1381 = @import("./dom/enum/SlotAssignmentMode-23f2d68fdc0b.zig");
const Definition1382 = @import("./web-smart-card/enum/SmartCardAccessMode-63b3d0373a33.zig");
const Definition1383 = @import("./web-smart-card/enum/SmartCardConnectionState-52ca815f2c07.zig");
const Definition1384 = @import("./web-smart-card/enum/SmartCardDisposition-be13fa693e02.zig");
const Definition1385 = @import("./web-smart-card/enum/SmartCardProtocol-84d40d2220c5.zig");
const Definition1386 = @import("./web-smart-card/enum/SmartCardResponseCode-f43dd0f01ee0.zig");
const Definition1387 = @import("./direct-sockets/enum/SocketDnsQueryType-fb335fea10e4.zig");
const Definition1388 = @import("./css-nav/enum/SpatialNavigationDirection-d767df65090f.zig");
const Definition1389 = @import("./speech-api/enum/SpeechRecognitionAvailabilityStatus-a95d43b5a8f4.zig");
const Definition1390 = @import("./speech-api/enum/SpeechRecognitionErrorCode-d3052e147631.zig");
const Definition1391 = @import("./speech-api/enum/SpeechRecognitionQuality-e41eb52a7712.zig");
const Definition1392 = @import("./speech-api/enum/SpeechSynthesisErrorCode-535acbc938ed.zig");
const Definition1393 = @import("./writing-assistance-apis/enum/SummarizerFormat-8e0e71a352cb.zig");
const Definition1394 = @import("./writing-assistance-apis/enum/SummarizerLength-ce8d908c31ec.zig");
const Definition1395 = @import("./writing-assistance-apis/enum/SummarizerType-ac65e5d53510.zig");
const Definition1396 = @import("./screen-capture/enum/SurfaceSwitchingPreferenceEnum-5f7b9d21ea36.zig");
const Definition1397 = @import("./screen-capture/enum/SystemAudioPreferenceEnum-989fbe3b4396.zig");
const Definition1398 = @import("./wasm-js-api/enum/TableKind-c974dd980a28.zig");
const Definition1399 = @import("./scheduling-apis/enum/TaskPriority-2d3d8702912b.zig");
const Definition1400 = @import("./html/enum/TextTrackKind-c4574a01a389.zig");
const Definition1401 = @import("./html/enum/TextTrackMode-8fc7ecc16f38.zig");
const Definition1402 = @import("./webauthn/enum/TokenBindingStatus-f68112f7ee4a.zig");
const Definition1403 = @import("./trust-token-api/enum/TokenVersion-62808ebd5c37.zig");
const Definition1404 = @import("./touch-events/enum/TouchType-56812ee70f45.zig");
const Definition1405 = @import("./media-capabilities/enum/TransferFunction-bc5d374093f6.zig");
const Definition1406 = @import("./edit-context/enum/UnderlineStyle-261d2f614ff9.zig");
const Definition1407 = @import("./edit-context/enum/UnderlineThickness-8358d7997e12.zig");
const Definition1408 = @import("./usb/enum/USBDirection-7afa63f31a28.zig");
const Definition1409 = @import("./usb/enum/USBEndpointType-b4c48776cd9a.zig");
const Definition1410 = @import("./usb/enum/USBRecipient-99a80e39d1af.zig");
const Definition1411 = @import("./usb/enum/USBRequestType-e5acb3b6935b.zig");
const Definition1412 = @import("./usb/enum/USBTransferStatus-012d4c16e3ff.zig");
const Definition1413 = @import("./idle-detection/enum/UserIdleState-640171105f3c.zig");
const Definition1414 = @import("./webauthn/enum/UserVerificationRequirement-ec670e2592e6.zig");
const Definition1415 = @import("./wasm-js-api/enum/ValueType-b4ba2f762af3.zig");
const Definition1416 = @import("./webcodecs/enum/VideoColorPrimaries-312735c59380.zig");
const Definition1417 = @import("./webcodecs/enum/VideoEncoderBitrateMode-eae6b4faa9e7.zig");
const Definition1418 = @import("./mediacapture-streams/enum/VideoFacingModeEnum-c6551dd211e4.zig");
const Definition1419 = @import("./webcodecs/enum/VideoMatrixCoefficients-3415c029f052.zig");
const Definition1420 = @import("./webcodecs/enum/VideoPixelFormat-a31cde4cbb37.zig");
const Definition1421 = @import("./mediacapture-streams/enum/VideoResizeModeEnum-672b12823c4b.zig");
const Definition1422 = @import("./webcodecs/enum/VideoTransferCharacteristics-52292bd9fe0f.zig");
const Definition1423 = @import("./screen-wake-lock/enum/WakeLockType-97a938530429.zig");
const Definition1424 = @import("./webgl1/enum/WebGLPowerPreference-d40328ee3cb0.zig");
const Definition1425 = @import("./webtransport/enum/WebTransportCongestionControl-d09f9841d856.zig");
const Definition1426 = @import("./webtransport/enum/WebTransportErrorSource-0651f2e5c232.zig");
const Definition1427 = @import("./webtransport/enum/WebTransportReliabilityMode-7f68eff87529.zig");
const Definition1428 = @import("./file-system-access/enum/WellKnownDirectory-b17f9201a5a7.zig");
const Definition1429 = @import("./screen-capture/enum/WindowAudioPreferenceEnum-1a3f4809a5a8.zig");
const Definition1430 = @import("./html/enum/WorkerType-89da668d84be.zig");
const Definition1431 = @import("./fs/enum/WriteCommandType-6a6f98eb4693.zig");
const Definition1432 = @import("./writing-assistance-apis/enum/WriterFormat-e779e6223479.zig");
const Definition1433 = @import("./writing-assistance-apis/enum/WriterLength-e53d4d9f0c9a.zig");
const Definition1434 = @import("./writing-assistance-apis/enum/WriterTone-5460e86d8725.zig");
const Definition1435 = @import("./xhr/enum/XMLHttpRequestResponseType-652e25933ea2.zig");
const Definition1436 = @import("./body-tracking/enum/XRBodyJoint-21aa13735516.zig");
const Definition1437 = @import("./webxr-depth-sensing/enum/XRDepthDataFormat-de0752a59403.zig");
const Definition1438 = @import("./webxr-depth-sensing/enum/XRDepthType-9aa450895154.zig");
const Definition1439 = @import("./webxr-depth-sensing/enum/XRDepthUsage-2e27254d157c.zig");
const Definition1440 = @import("./webxr-dom-overlays/enum/XRDOMOverlayType-6256148af3b5.zig");
const Definition1441 = @import("./webxr-ar-module/enum/XREnvironmentBlendMode-94d4f26c9c4c.zig");
const Definition1442 = @import("./webxr/enum/XREye-08cb4ea52fe0.zig");
const Definition1443 = @import("./webxrlayers/enum/XRFisheyeModel-199695036f5f.zig");
const Definition1444 = @import("./webxr/enum/XRHandedness-bb8ca7bfe7d1.zig");
const Definition1445 = @import("./webxr-hand-input/enum/XRHandJoint-d9fe649e4ce9.zig");
const Definition1446 = @import("./webxr-hand-input/enum/XRHandTrackingFrequencyHint-b35af2d9a767.zig");
const Definition1447 = @import("./webxr-hit-test/enum/XRHitTestTrackableType-8ca761c81df0.zig");
const Definition1448 = @import("./webxr-ar-module/enum/XRInteractionMode-7f74a44fcace.zig");
const Definition1449 = @import("./webxrlayers/enum/XRLayerLayout-bb91bb3940a0.zig");
const Definition1450 = @import("./webxrlayers/enum/XRLayerQuality-24bca1cc0320.zig");
const Definition1451 = @import("./webxr-plane-detection/enum/XRPlaneOrientation-3cf9945bdb41.zig");
const Definition1452 = @import("./webxr/enum/XRReferenceSpaceType-1839de80a6d9.zig");
const Definition1453 = @import("./webxr-lighting-estimation/enum/XRReflectionFormat-2ed542ebf24b.zig");
const Definition1454 = @import("./webxr/enum/XRSessionMode-3e0517c30964.zig");
const Definition1455 = @import("./webxr/enum/XRTargetRayMode-4bb0aca79e88.zig");
const Definition1456 = @import("./webxrlayers/enum/XRTextureType-f9ec7eb6ed9f.zig");
const Definition1457 = @import("./webxr/enum/XRVisibilityState-3f6577151349.zig");
const Definition1458 = @import("./yaml-ld/enum/YamlLdErrorCode-ac1956cf81c4.zig");
const Definition1459 = @import("./html/interface-mixin/AbstractWorker-a050889a31f1.zig");
const Definition1460 = @import("./geolocation-element/interface-mixin/ActivationBlockersMixin-5386b7842c83.zig");
const Definition1461 = @import("./web-animations/interface-mixin/Animatable-23d4aaadd30f.zig");
const Definition1462 = @import("./html/interface-mixin/AnimationFrameProvider-175a1a1b4c95.zig");
const Definition1463 = @import("./wai-aria/interface-mixin/ARIAMixin-72e817a4d480.zig");
const Definition1464 = @import("./wai-aria/interface-mixin/ARIANotifyMixin-54e7bc348805.zig");
const Definition1465 = @import("./bluetooth/interface-mixin/BluetoothDeviceEventHandlers-32f011efbd30.zig");
const Definition1466 = @import("./fetch/interface-mixin/Body-73e8f2393887.zig");
const Definition1467 = @import("./html/interface-mixin/CanvasCompositing-0019624d9425.zig");
const Definition1468 = @import("./html/interface-mixin/CanvasDrawImage-c5b72b17e774.zig");
const Definition1469 = @import("./html/interface-mixin/CanvasDrawPath-cf493ce03c0c.zig");
const Definition1470 = @import("./html/interface-mixin/CanvasFillStrokeStyles-677bc21aefcc.zig");
const Definition1471 = @import("./html/interface-mixin/CanvasFilters-cba31ee671fe.zig");
const Definition1472 = @import("./html/interface-mixin/CanvasImageData-d2d117fbef92.zig");
const Definition1473 = @import("./html/interface-mixin/CanvasImageSmoothing-295227c79067.zig");
const Definition1474 = @import("./html/interface-mixin/CanvasPath-64b080c9fefb.zig");
const Definition1475 = @import("./html/interface-mixin/CanvasPathDrawingStyles-5a47db7519e8.zig");
const Definition1476 = @import("./html/interface-mixin/CanvasRect-464e4d4adae4.zig");
const Definition1477 = @import("./html/interface-mixin/CanvasSettings-e9fb0300c0bf.zig");
const Definition1478 = @import("./html/interface-mixin/CanvasShadowStyles-dc7280a4e030.zig");
const Definition1479 = @import("./html/interface-mixin/CanvasState-9e3d85a61c09.zig");
const Definition1480 = @import("./html/interface-mixin/CanvasText-68e45476b211.zig");
const Definition1481 = @import("./html/interface-mixin/CanvasTextDrawingStyles-ed52c3cba770.zig");
const Definition1482 = @import("./html/interface-mixin/CanvasTransform-3c3c74280cf5.zig");
const Definition1483 = @import("./html/interface-mixin/CanvasUserInterface-97b1c2cf5cfa.zig");
const Definition1484 = @import("./bluetooth/interface-mixin/CharacteristicEventHandlers-9956c2fc680f.zig");
const Definition1485 = @import("./dom/interface-mixin/ChildNode-51f97d7677c8.zig");
const Definition1486 = @import("./credential-management/interface-mixin/CredentialUserData-9c278f835683.zig");
const Definition1487 = @import("./writing-assistance-apis/interface-mixin/DestroyableModel-ad78ce255abe.zig");
const Definition1488 = @import("./dom/interface-mixin/DocumentOrShadowRoot-b73512673739.zig");
const Definition1489 = @import("./html/interface-mixin/ElementContentEditable-43502eee2f7a.zig");
const Definition1490 = @import("./cssom/interface-mixin/ElementCSSInlineStyle-09bf69eb65a8.zig");
const Definition1491 = @import("./css-font-loading/interface-mixin/FontFaceSource-99b2062076ee.zig");
const Definition1492 = @import("./streams/interface-mixin/GenericTransformStream-b87ba83ef95e.zig");
const Definition1493 = @import("./cssom-view/interface-mixin/GeometryUtils-0eaffbba3faa.zig");
const Definition1494 = @import("./svg/interface-mixin/GetSVGDocument-2fce583b7e97.zig");
const Definition1495 = @import("./html/interface-mixin/GlobalEventHandlers-1706177d50b3.zig");
const Definition1496 = @import("./gpc/interface-mixin/GlobalPrivacyControl-3304b6f9a139.zig");
const Definition1497 = @import("./webgpu/interface-mixin/GPUBindingCommandsMixin-ad7b35e3aee0.zig");
const Definition1498 = @import("./webgpu/interface-mixin/GPUCommandsMixin-cf69f78b14d0.zig");
const Definition1499 = @import("./webgpu/interface-mixin/GPUDebugCommandsMixin-101f377d0408.zig");
const Definition1500 = @import("./webgpu/interface-mixin/GPUObjectBase-95b35264cc58.zig");
const Definition1501 = @import("./webgpu/interface-mixin/GPUPipelineBase-14adb9bb5ec0.zig");
const Definition1502 = @import("./webgpu/interface-mixin/GPURenderCommandsMixin-b7df6a668bac.zig");
const Definition1503 = @import("./html/interface-mixin/HTMLHyperlinkElementUtils-0ec8a16ab807.zig");
const Definition1504 = @import("./html/interface-mixin/HTMLOrSVGOrMathMLElement-357c57d92b4a.zig");
const Definition1505 = @import("./html/interface-mixin/HyperlinkElementUtils-3fcbaa9b0e36.zig");
const Definition1506 = @import("./cssom/interface-mixin/LinkStyle-ebb020a38ed1.zig");
const Definition1507 = @import("./html/interface-mixin/MessageEventTarget-b0190af54775.zig");
const Definition1508 = @import("./webdriver/interface-mixin/NavigatorAutomationInformation-a73f5e61a41f.zig");
const Definition1509 = @import("./badging/interface-mixin/NavigatorBadge-39b1e0f6fa0b.zig");
const Definition1510 = @import("./html/interface-mixin/NavigatorConcurrentHardware-894750f3c51c.zig");
const Definition1511 = @import("./html/interface-mixin/NavigatorContentUtils-bb89ab2f009b.zig");
const Definition1512 = @import("./html/interface-mixin/NavigatorCookies-cec4b97282b7.zig");
const Definition1513 = @import("./cross-origin-storage/interface-mixin/NavigatorCrossOriginStorage-47f2802d5ba7.zig");
const Definition1514 = @import("./device-memory/interface-mixin/NavigatorDeviceMemory-95e1c589a5b5.zig");
const Definition1515 = @import("./webgpu/interface-mixin/NavigatorGPU-1a2762bb8fb6.zig");
const Definition1516 = @import("./html/interface-mixin/NavigatorID-c12e32c01d55.zig");
const Definition1517 = @import("./html/interface-mixin/NavigatorLanguage-1abecf8f8ef7.zig");
const Definition1518 = @import("./web-locks/interface-mixin/NavigatorLocks-232d3573b014.zig");
const Definition1519 = @import("./webnn/interface-mixin/NavigatorML-33a9f99bc5b6.zig");
const Definition1520 = @import("./netinfo/interface-mixin/NavigatorNetworkInformation-7bab2ba25d55.zig");
const Definition1521 = @import("./html/interface-mixin/NavigatorOnLine-4786f047dd93.zig");
const Definition1522 = @import("./html/interface-mixin/NavigatorPlugins-bf5181f09ecd.zig");
const Definition1523 = @import("./storage/interface-mixin/NavigatorStorage-22821a1c6076.zig");
const Definition1524 = @import("./storage-buckets/interface-mixin/NavigatorStorageBuckets-072c07bab231.zig");
const Definition1525 = @import("./ua-client-hints/interface-mixin/NavigatorUA-4c7352115544.zig");
const Definition1526 = @import("./savedata/interface-mixin/NetworkInformationSaveData-521356f82fe8.zig");
const Definition1527 = @import("./dom/interface-mixin/NonDocumentTypeChildNode-be4c32e374dd.zig");
const Definition1528 = @import("./dom/interface-mixin/NonElementParentNode-f2e6a9b548da.zig");
const Definition1529 = @import("./paint-timing/interface-mixin/PaintTimingMixin-b86e730a9142.zig");
const Definition1530 = @import("./dom/interface-mixin/ParentNode-3eb02c8e58ca.zig");
const Definition1531 = @import("./html/interface-mixin/PopoverTargetAttributes-fc4294f56457.zig");
const Definition1532 = @import("./geolocation-element/interface-mixin/PowerfulFeatureObserver-c635283af914.zig");
const Definition1533 = @import("./push-api/interface-mixin/PushManagerAttribute-914535a266a2.zig");
const Definition1534 = @import("./streams/interface-mixin/ReadableStreamGenericReader-bb012d135698.zig");
const Definition1535 = @import("./css-regions/interface-mixin/Region-0c4de8c31082.zig");
const Definition1536 = @import("./bluetooth/interface-mixin/ServiceEventHandlers-8df6220ba82f.zig");
const Definition1537 = @import("./webrtc-encoded-transform/interface-mixin/SFrameDecryptorManager-642f1eecc612.zig");
const Definition1538 = @import("./webrtc-encoded-transform/interface-mixin/SFrameEncryptorManager-f5ac844a75f3.zig");
const Definition1539 = @import("./dom/interface-mixin/Slottable-d299b9290256.zig");
const Definition1540 = @import("./svg/interface-mixin/SVGAnimatedPoints-bdd06826aff0.zig");
const Definition1541 = @import("./filter-effects/interface-mixin/SVGFilterPrimitiveStandardAttributes-217828f9b72c.zig");
const Definition1542 = @import("./svg/interface-mixin/SVGFitToViewBox-9e3ddca7c1ae.zig");
const Definition1543 = @import("./svg-paths/interface-mixin/SVGPathData-aa4404a4c7e2.zig");
const Definition1544 = @import("./svg/interface-mixin/SVGTests-8ce2ade3cfc1.zig");
const Definition1545 = @import("./svg/interface-mixin/SVGURIReference-f16631f48204.zig");
const Definition1546 = @import("./encoding/interface-mixin/TextDecoderCommon-a84e45faaeb2.zig");
const Definition1547 = @import("./encoding/interface-mixin/TextEncoderCommon-cb9d577bde1b.zig");
const Definition1548 = @import("./webgl2/interface-mixin/WebGL2RenderingContextBase-ef339bba6911.zig");
const Definition1549 = @import("./webgl2/interface-mixin/WebGL2RenderingContextOverloads-042f88ef6984.zig");
const Definition1550 = @import("./webgl1/interface-mixin/WebGLRenderingContextBase-2f69318b9aaf.zig");
const Definition1551 = @import("./webgl1/interface-mixin/WebGLRenderingContextOverloads-df841b6c0ead.zig");
const Definition1552 = @import("./html/interface-mixin/WindowEventHandlers-8cedde41f194.zig");
const Definition1553 = @import("./html/interface-mixin/WindowLocalStorage-15ef3e4e3935.zig");
const Definition1554 = @import("./html/interface-mixin/WindowOrWorkerGlobalScope-e9ff238f397a.zig");
const Definition1555 = @import("./html/interface-mixin/WindowSessionStorage-685517911a9e.zig");
const Definition1556 = @import("./dom/interface-mixin/XPathEvaluatorBase-f5872b4c91b3.zig");
const Definition1557 = @import("./webxr/interface-mixin/XRViewGeometry-57913bdcddf9.zig");
const Definition1558 = @import("./dom/interface/AbortController-9fd2016e7b21.zig");
const Definition1559 = @import("./dom/interface/AbortSignal-b8c3a91944e0.zig");
const Definition1560 = @import("./orientation-sensor/interface/AbsoluteOrientationSensor-68089b3d9a66.zig");
const Definition1561 = @import("./dom/interface/AbstractRange-cac6bf1582a6.zig");
const Definition1562 = @import("./accelerometer/interface/Accelerometer-67f38410ab69.zig");
const Definition1563 = @import("./webextensions/interface/Alarms-e47138ff5e5d.zig");
const Definition1564 = @import("./ambient-light/interface/AmbientLightSensor-736b65c0a17f.zig");
const Definition1565 = @import("./webaudio/interface/AnalyserNode-308603e20a8d.zig");
const Definition1566 = @import("./angle_instanced_arrays/interface/ANGLE_instanced_arrays-57a224bf1079.zig");
const Definition1567 = @import("./web-animations/interface/Animation-326b34a4889d.zig");
const Definition1568 = @import("./web-animations/interface/AnimationEffect-d19abab8944e.zig");
const Definition1569 = @import("./css-animations/interface/AnimationEvent-3167fac4d00d.zig");
const Definition1570 = @import("./web-animations-2/interface/AnimationNodeList-0d4c62fb228c.zig");
const Definition1571 = @import("./web-animations-2/interface/AnimationPlaybackEvent-3421a439acbd.zig");
const Definition1572 = @import("./web-animations/interface/AnimationTimeline-0c56484f6fbc.zig");
const Definition1573 = @import("./animation-triggers/interface/AnimationTrigger-241781017dfd.zig");
const Definition1574 = @import("./css-animation-worklet/interface/AnimationWorkletGlobalScope-cd38b3355547.zig");
const Definition1575 = @import("./dom/interface/Attr-27903ac12599.zig");
const Definition1576 = @import("./attribution/interface/Attribution-5996165fabbf.zig");
const Definition1577 = @import("./attribution/interface/AttributionAggregationServices-0d0a5c3496f2.zig");
const Definition1578 = @import("./webaudio/interface/AudioBuffer-3f7ef9c40269.zig");
const Definition1579 = @import("./webaudio/interface/AudioBufferSourceNode-ca8d5f5531a8.zig");
const Definition1580 = @import("./webaudio/interface/AudioContext-c53d5f01c37e.zig");
const Definition1581 = @import("./webcodecs/interface/AudioData-f2808607d38a.zig");
const Definition1582 = @import("./webcodecs/interface/AudioDecoder-96671e7a76f6.zig");
const Definition1583 = @import("./webaudio/interface/AudioDestinationNode-cd213b4ee31f.zig");
const Definition1584 = @import("./webcodecs/interface/AudioEncoder-e5dafe348f28.zig");
const Definition1585 = @import("./webaudio/interface/AudioListener-ccf51e2dcc38.zig");
const Definition1586 = @import("./webaudio/interface/AudioNode-9a1ba43e0df2.zig");
const Definition1587 = @import("./webaudio/interface/AudioParam-048b0588948f.zig");
const Definition1588 = @import("./webaudio/interface/AudioParamMap-79d71cafc985.zig");
const Definition1589 = @import("./webaudio/interface/AudioPlaybackStats-7751f03e79de.zig");
const Definition1590 = @import("./webaudio/interface/AudioProcessingEvent-9f6820d2242e.zig");
const Definition1591 = @import("./webaudio/interface/AudioScheduledSourceNode-b954ab54c2e7.zig");
const Definition1592 = @import("./audio-session/interface/AudioSession-e1d404c278dd.zig");
const Definition1593 = @import("./webaudio/interface/AudioSinkInfo-371d0b7868e9.zig");
const Definition1594 = @import("./html/interface/AudioTrack-4dc10b634c69.zig");
const Definition1595 = @import("./html/interface/AudioTrackList-2a93fa3bc4fa.zig");
const Definition1596 = @import("./webaudio/interface/AudioWorklet-2a80e71fa43d.zig");
const Definition1597 = @import("./webaudio/interface/AudioWorkletGlobalScope-2bd0feb879ee.zig");
const Definition1598 = @import("./webaudio/interface/AudioWorkletNode-3264c1ff5b3b.zig");
const Definition1599 = @import("./webaudio/interface/AudioWorkletProcessor-5d83dc833a75.zig");
const Definition1600 = @import("./webauthn/interface/AuthenticatorAssertionResponse-44f67be91632.zig");
const Definition1601 = @import("./webauthn/interface/AuthenticatorAttestationResponse-d8cb56ee3b0c.zig");
const Definition1602 = @import("./webauthn/interface/AuthenticatorResponse-949ffd720655.zig");
const Definition1603 = @import("./autofill-event/interface/AutofillEvent-2ff327859bf3.zig");
const Definition1604 = @import("./background-fetch/interface/BackgroundFetchEvent-332c1c872677.zig");
const Definition1605 = @import("./background-fetch/interface/BackgroundFetchManager-9497c65abe0b.zig");
const Definition1606 = @import("./background-fetch/interface/BackgroundFetchRecord-7ac879f3af8a.zig");
const Definition1607 = @import("./background-fetch/interface/BackgroundFetchRegistration-0ba261a3bbf3.zig");
const Definition1608 = @import("./background-fetch/interface/BackgroundFetchUpdateUIEvent-ed12630378cc.zig");
const Definition1609 = @import("./shape-detection-api/interface/BarcodeDetector-8111d457f3ec.zig");
const Definition1610 = @import("./html/interface/BarProp-b56582019e11.zig");
const Definition1611 = @import("./webaudio/interface/BaseAudioContext-a4508a0cfc95.zig");
const Definition1612 = @import("./font-metrics-api/interface/Baseline-5fb9915a0cf5.zig");
const Definition1613 = @import("./battery-status/interface/BatteryManager-c481ccfdd9a1.zig");
const Definition1614 = @import("./manifest-incubations/interface/BeforeInstallPromptEvent-04cf5586e1dc.zig");
const Definition1615 = @import("./html/interface/BeforeUnloadEvent-201dab0578d1.zig");
const Definition1616 = @import("./webaudio/interface/BiquadFilterNode-6ab120355106.zig");
const Definition1617 = @import("./fileapi/interface/Blob-5ebde4e9fc44.zig");
const Definition1618 = @import("./mediastream-recording/interface/BlobEvent-561cfe9113a3.zig");
const Definition1619 = @import("./bluetooth/interface/Bluetooth-c0f3dd90cdba.zig");
const Definition1620 = @import("./bluetooth/interface/BluetoothAdvertisingEvent-3117be57bf7e.zig");
const Definition1621 = @import("./bluetooth/interface/BluetoothCharacteristicProperties-f50cd3ac110c.zig");
const Definition1622 = @import("./bluetooth-scanning/interface/BluetoothDataFilter-5677fdef09c0.zig");
const Definition1623 = @import("./bluetooth/interface/BluetoothDevice-a12bc07e9719.zig");
const Definition1624 = @import("./bluetooth-scanning/interface/BluetoothLEScan-05950839bb9f.zig");
const Definition1625 = @import("./bluetooth-scanning/interface/BluetoothLEScanFilter-89590776abea.zig");
const Definition1626 = @import("./bluetooth-scanning/interface/BluetoothLEScanPermissionResult-10138a4a6081.zig");
const Definition1627 = @import("./bluetooth-scanning/interface/BluetoothManufacturerDataFilter-4ba9bbefb436.zig");
const Definition1628 = @import("./bluetooth/interface/BluetoothManufacturerDataMap-efe020450ed5.zig");
const Definition1629 = @import("./bluetooth/interface/BluetoothPermissionResult-3966597b5e73.zig");
const Definition1630 = @import("./bluetooth/interface/BluetoothRemoteGATTCharacteristic-cb11041f69af.zig");
const Definition1631 = @import("./bluetooth/interface/BluetoothRemoteGATTDescriptor-2daffa54bfc0.zig");
const Definition1632 = @import("./bluetooth/interface/BluetoothRemoteGATTServer-58910bdd0fa4.zig");
const Definition1633 = @import("./bluetooth/interface/BluetoothRemoteGATTService-65b1da2346da.zig");
const Definition1634 = @import("./bluetooth-scanning/interface/BluetoothServiceDataFilter-678a69f03615.zig");
const Definition1635 = @import("./bluetooth/interface/BluetoothServiceDataMap-86985d9ada85.zig");
const Definition1636 = @import("./bluetooth/interface/BluetoothUUID-415f3be62522.zig");
const Definition1637 = @import("./css-layout-api/interface/BreakToken-d56dda9ed550.zig");
const Definition1638 = @import("./html/interface/BroadcastChannel-d1ef71619f8b.zig");
const Definition1639 = @import("./webextensions-browser-global/interface/Browser-d2f5a7bb9276.zig");
const Definition1640 = @import("./mediacapture-region/interface/BrowserCaptureMediaStreamTrack-668fbee331b4.zig");
const Definition1641 = @import("./media-source/interface/BufferedChangeEvent-594a030eb81b.zig");
const Definition1642 = @import("./streams/interface/ByteLengthQueuingStrategy-d8b39d66edd5.zig");
const Definition1643 = @import("./service-workers/interface/Cache-0537fed846c0.zig");
const Definition1644 = @import("./service-workers/interface/CacheStorage-7bd26135f6b0.zig");
const Definition1645 = @import("./web-based-payment-handler/interface/CanMakePaymentEvent-0f26a4a8e9c0.zig");
const Definition1646 = @import("./mediacapture-fromelement/interface/CanvasCaptureMediaStreamTrack-c86401ee012c.zig");
const Definition1647 = @import("./html/interface/CanvasGradient-6ed2d47810d6.zig");
const Definition1648 = @import("./html/interface/CanvasPattern-e9a5fde8381c.zig");
const Definition1649 = @import("./html/interface/CanvasRenderingContext2D-d24cc3e4808c.zig");
const Definition1650 = @import("./mediacapture-handle-actions/interface/CaptureActionEvent-28086ec21388.zig");
const Definition1651 = @import("./screen-capture/interface/CaptureController-38c6db7fcd55.zig");
const Definition1652 = @import("./captured-mouse-events/interface/CapturedMouseEvent-45caa3f4f86f.zig");
const Definition1653 = @import("./cssom-view/interface/CaretPosition-03e246fa822a.zig");
const Definition1654 = @import("./dom/interface/CDATASection-1d708db5ca1c.zig");
const Definition1655 = @import("./webaudio/interface/ChannelMergerNode-088c234ddbfc.zig");
const Definition1656 = @import("./webaudio/interface/ChannelSplitterNode-693ba9e3ea83.zig");
const Definition1657 = @import("./mediasession/interface/ChapterInformation-2fcf9662c6ee.zig");
const Definition1658 = @import("./edit-context/interface/CharacterBoundsUpdateEvent-a590620e6118.zig");
const Definition1659 = @import("./dom/interface/CharacterData-3f863348f847.zig");
const Definition1660 = @import("./css-layout-api/interface/ChildBreakToken-1b2745289fcb.zig");
const Definition1661 = @import("./service-workers/interface/Client-b0214ab7fd54.zig");
const Definition1662 = @import("./service-workers/interface/Clients-7179c88c5fda.zig");
const Definition1663 = @import("./clipboard-apis/interface/Clipboard-64161f148c0c.zig");
const Definition1664 = @import("./clipboard-apis/interface/ClipboardChangeEvent-c6835eb7d0dd.zig");
const Definition1665 = @import("./clipboard-apis/interface/ClipboardEvent-21e9330ac0aa.zig");
const Definition1666 = @import("./clipboard-apis/interface/ClipboardItem-c8b194a61ca2.zig");
const Definition1667 = @import("./websockets/interface/CloseEvent-71ab4548a608.zig");
const Definition1668 = @import("./html/interface/CloseWatcher-785e6c99bc81.zig");
const Definition1669 = @import("./html/interface/CommandEvent-8298cac13c28.zig");
const Definition1670 = @import("./dom/interface/Comment-3210aa9480eb.zig");
const Definition1671 = @import("./uievents/interface/CompositionEvent-0ae62332fa3a.zig");
const Definition1672 = @import("./compression/interface/CompressionStream-1938203f9a81.zig");
const Definition1673 = @import("./webaudio/interface/ConstantSourceNode-52423000177b.zig");
const Definition1674 = @import("./contact-picker/interface/ContactAddress-bdd0e94a84f7.zig");
const Definition1675 = @import("./contact-picker/interface/ContactsManager-5b1500492d11.zig");
const Definition1676 = @import("./css-conditional-5/interface/ContainerQueryList-444020118ac8.zig");
const Definition1677 = @import("./content-index/interface/ContentIndex-1b5fda272b32.zig");
const Definition1678 = @import("./content-index/interface/ContentIndexEvent-3c39b46596a7.zig");
const Definition1679 = @import("./css-contain/interface/ContentVisibilityAutoStateChangeEvent-2a75ba411a4c.zig");
const Definition1680 = @import("./webaudio/interface/ConvolverNode-d2e5bcb995df.zig");
const Definition1681 = @import("./cookiestore/interface/CookieChangeEvent-b6e315e5a081.zig");
const Definition1682 = @import("./cookiestore/interface/CookieStore-7141aec57335.zig");
const Definition1683 = @import("./cookiestore/interface/CookieStoreManager-de95737c97f9.zig");
const Definition1684 = @import("./dom-style/interface/Counter-0856cb3cd42e.zig");
const Definition1685 = @import("./streams/interface/CountQueuingStrategy-25c035942c7a.zig");
const Definition1686 = @import("./crash-reporting/interface/CrashReportContext-98b7800bedcc.zig");
const Definition1687 = @import("./writing-assistance-apis/interface/CreateMonitor-25459acc03cd.zig");
const Definition1688 = @import("./credential-management/interface/Credential-f3c32158fd44.zig");
const Definition1689 = @import("./credential-management/interface/CredentialsContainer-2a63e4761fe6.zig");
const Definition1690 = @import("./mediacapture-region/interface/CropTarget-4b9f8a0c249f.zig");
const Definition1691 = @import("./cross-origin-storage/interface/CrossOriginStorageManager-aad482d5340d.zig");
const Definition1692 = @import("./webcrypto/interface/Crypto-c15c933fab79.zig");
const Definition1693 = @import("./webcrypto/interface/CryptoKey-9cf2b226ae41.zig");
const Definition1694 = @import("./dom-style/interface/CSS2Properties-86ad99bee9d4.zig");
const Definition1695 = @import("./css-animations-2/interface/CSSAnimation-f0a7f87f328a.zig");
const Definition1696 = @import("./css-mixins/interface/CSSApplyBlockRule-67c98cd11e6a.zig");
const Definition1697 = @import("./css-mixins/interface/CSSApplyStatementRule-d33f0ef2b35e.zig");
const Definition1698 = @import("./dom-style/interface/CSSCharsetRule-71e9181bcad9.zig");
const Definition1699 = @import("./css-typed-om/interface/CSSColor-b326b455440c.zig");
const Definition1700 = @import("./css-color-5/interface/CSSColorProfileRule-9c75cb6bfabe.zig");
const Definition1701 = @import("./css-typed-om/interface/CSSColorValue-3f75be470276.zig");
const Definition1702 = @import("./css-conditional/interface/CSSConditionRule-b3256f940fbc.zig");
const Definition1703 = @import("./css-conditional-5/interface/CSSContainerRule-6795dafa303c.zig");
const Definition1704 = @import("./css-mixins/interface/CSSContentsBlockRule-fa03a7ceb8b5.zig");
const Definition1705 = @import("./css-mixins/interface/CSSContentsStatementRule-d785aabc4a71.zig");
const Definition1706 = @import("./css-counter-styles/interface/CSSCounterStyleRule-2670c6b90264.zig");
const Definition1707 = @import("./mediaqueries-5/interface/CSSCustomMediaRule-bf5b935373ee.zig");
const Definition1708 = @import("./css-fonts-5/interface/CSSFontFaceDescriptors-e912e13e07e6.zig");
const Definition1709 = @import("./dom-style/interface/CSSFontFaceRule-cc8cbbde74e8.zig");
const Definition1710 = @import("./css-fonts/interface/CSSFontFeatureValuesMap-d15c33063e13.zig");
const Definition1711 = @import("./css-fonts/interface/CSSFontFeatureValuesRule-fe356e90feb0.zig");
const Definition1712 = @import("./css-fonts/interface/CSSFontPaletteValuesRule-8d8d3ad1d8d5.zig");
const Definition1713 = @import("./css-mixins/interface/CSSFunctionDeclarations-79b864eec5a6.zig");
const Definition1714 = @import("./css-mixins/interface/CSSFunctionDescriptors-3d77432c3870.zig");
const Definition1715 = @import("./css-mixins/interface/CSSFunctionRule-2bb258188474.zig");
const Definition1716 = @import("./cssom/interface/CSSGroupingRule-ce8d462bd5bf.zig");
const Definition1717 = @import("./css-typed-om/interface/CSSHSL-b5e4faec3d35.zig");
const Definition1718 = @import("./css-typed-om/interface/CSSHWB-88bacce63f74.zig");
const Definition1719 = @import("./css-typed-om/interface/CSSImageValue-be85367a940f.zig");
const Definition1720 = @import("./dom-style/interface/CSSImportRule-62d90d9216e4.zig");
const Definition1721 = @import("./css-animations/interface/CSSKeyframeRule-99f354b58919.zig");
const Definition1722 = @import("./css-animations/interface/CSSKeyframesRule-868066676eac.zig");
const Definition1723 = @import("./css-typed-om/interface/CSSKeywordValue-acd02b92dbb9.zig");
const Definition1724 = @import("./css-typed-om/interface/CSSLab-92e9ae822e21.zig");
const Definition1725 = @import("./css-cascade/interface/CSSLayerBlockRule-44b779768aa0.zig");
const Definition1726 = @import("./css-cascade/interface/CSSLayerStatementRule-571db4125141.zig");
const Definition1727 = @import("./css-typed-om/interface/CSSLCH-561722387d9a.zig");
const Definition1728 = @import("./cssom/interface/CSSMarginRule-ce41156b033b.zig");
const Definition1729 = @import("./css-typed-om/interface/CSSMathClamp-61b207662385.zig");
const Definition1730 = @import("./css-typed-om/interface/CSSMathInvert-23b2166d1e40.zig");
const Definition1731 = @import("./css-typed-om/interface/CSSMathMax-7fb4b0e0ff66.zig");
const Definition1732 = @import("./css-typed-om/interface/CSSMathMin-1d6519d0d44e.zig");
const Definition1733 = @import("./css-typed-om/interface/CSSMathNegate-c4ce36803942.zig");
const Definition1734 = @import("./css-typed-om/interface/CSSMathProduct-49a872b287c5.zig");
const Definition1735 = @import("./css-typed-om/interface/CSSMathSum-1c0cfd5621a3.zig");
const Definition1736 = @import("./css-typed-om/interface/CSSMathValue-96cff8e94d93.zig");
const Definition1737 = @import("./css-typed-om/interface/CSSMatrixComponent-12b03cb0636e.zig");
const Definition1738 = @import("./dom-style/interface/CSSMediaRule-1f3f2d9df2a8.zig");
const Definition1739 = @import("./css-mixins/interface/CSSMixinRule-0ed0d8a2e717.zig");
const Definition1740 = @import("./cssom/interface/CSSNamespaceRule-e7f016e95c37.zig");
const Definition1741 = @import("./css-nesting/interface/CSSNestedDeclarations-6316c536310f.zig");
const Definition1742 = @import("./css-typed-om/interface/CSSNumericArray-9f734156c694.zig");
const Definition1743 = @import("./css-typed-om/interface/CSSNumericValue-e1d21335d3e7.zig");
const Definition1744 = @import("./css-typed-om/interface/CSSOKLab-c5ed86afb3e6.zig");
const Definition1745 = @import("./css-typed-om/interface/CSSOKLCH-6d61b0401307.zig");
const Definition1746 = @import("./cssom/interface/CSSPageDescriptors-f6e2288fa6d9.zig");
const Definition1747 = @import("./dom-style/interface/CSSPageRule-68389e8e2f37.zig");
const Definition1748 = @import("./css-parser-api/interface/CSSParserAtRule-156454189c07.zig");
const Definition1749 = @import("./css-parser-api/interface/CSSParserBlock-baa95a5dd2a8.zig");
const Definition1750 = @import("./css-parser-api/interface/CSSParserDeclaration-c927786376c8.zig");
const Definition1751 = @import("./css-parser-api/interface/CSSParserFunction-dc551843bfb6.zig");
const Definition1752 = @import("./css-parser-api/interface/CSSParserQualifiedRule-2446c5136a67.zig");
const Definition1753 = @import("./css-parser-api/interface/CSSParserRule-3172a58c871f.zig");
const Definition1754 = @import("./css-parser-api/interface/CSSParserValue-7c7b8a2588ea.zig");
const Definition1755 = @import("./css-typed-om/interface/CSSPerspective-4b3c0d9c09e8.zig");
const Definition1756 = @import("./css-anchor-position/interface/CSSPositionTryDescriptors-eb54eee2f142.zig");
const Definition1757 = @import("./css-anchor-position/interface/CSSPositionTryRule-7708e310d6c3.zig");
const Definition1758 = @import("./dom-style/interface/CSSPrimitiveValue-103df5cc752e.zig");
const Definition1759 = @import("./css-properties-values-api/interface/CSSPropertyRule-4a497e4183a2.zig");
const Definition1760 = @import("./css-pseudo/interface/CSSPseudoElement-fed58460552b.zig");
const Definition1761 = @import("./css-typed-om/interface/CSSRGB-b235681375bf.zig");
const Definition1762 = @import("./css-typed-om/interface/CSSRotate-aceac5f905e2.zig");
const Definition1763 = @import("./dom-style/interface/CSSRule-e89a0b185ef8.zig");
const Definition1764 = @import("./dom-style/interface/CSSRuleList-b3c6d7581a85.zig");
const Definition1765 = @import("./css-typed-om/interface/CSSScale-ba15986e4989.zig");
const Definition1766 = @import("./css-cascade-6/interface/CSSScopeRule-16a5e9b92931.zig");
const Definition1767 = @import("./css-typed-om/interface/CSSSkew-0700eaa45fbe.zig");
const Definition1768 = @import("./css-typed-om/interface/CSSSkewX-3d31d99305b8.zig");
const Definition1769 = @import("./css-typed-om/interface/CSSSkewY-8ba90d83eb57.zig");
const Definition1770 = @import("./css-transitions-2/interface/CSSStartingStyleRule-97a552b19609.zig");
const Definition1771 = @import("./dom-style/interface/CSSStyleDeclaration-048013885724.zig");
const Definition1772 = @import("./cssom/interface/CSSStyleProperties-138e54a51dc0.zig");
const Definition1773 = @import("./dom-style/interface/CSSStyleRule-c097be02db0b.zig");
const Definition1774 = @import("./dom-style/interface/CSSStyleSheet-30321b5265c3.zig");
const Definition1775 = @import("./css-typed-om/interface/CSSStyleValue-bb7fd2419dfe.zig");
const Definition1776 = @import("./css-conditional-5/interface/CSSSupportsConditionRule-828fc59de5c2.zig");
const Definition1777 = @import("./css-conditional/interface/CSSSupportsRule-ff78c9eae88a.zig");
const Definition1778 = @import("./css-typed-om/interface/CSSTransformComponent-1d2666c916bd.zig");
const Definition1779 = @import("./css-typed-om/interface/CSSTransformValue-5bce31a8c97c.zig");
const Definition1780 = @import("./css-transitions-2/interface/CSSTransition-45c8d39390de.zig");
const Definition1781 = @import("./css-typed-om/interface/CSSTranslate-8184de43a355.zig");
const Definition1782 = @import("./css-typed-om/interface/CSSUnitValue-0f6c222e275b.zig");
const Definition1783 = @import("./dom-style/interface/CSSUnknownRule-13dc84cd3b66.zig");
const Definition1784 = @import("./css-typed-om/interface/CSSUnparsedValue-369ae30d66f5.zig");
const Definition1785 = @import("./dom-style/interface/CSSValue-a0a20901c5f9.zig");
const Definition1786 = @import("./dom-style/interface/CSSValueList-f4390da8d682.zig");
const Definition1787 = @import("./css-typed-om/interface/CSSVariableReferenceValue-5f8902b08fea.zig");
const Definition1788 = @import("./css-view-transitions/interface/CSSViewTransitionRule-7d7c33dd389b.zig");
const Definition1789 = @import("./html/interface/CustomElementRegistry-221f69c7a920.zig");
const Definition1790 = @import("./dom/interface/CustomEvent-22335b7b3c62.zig");
const Definition1791 = @import("./html/interface/CustomStateSet-277a94dcfeb3.zig");
const Definition1792 = @import("./datacue/interface/DataCue-019347a0a83e.zig");
const Definition1793 = @import("./html/interface/DataTransfer-e434b4b882bb.zig");
const Definition1794 = @import("./html/interface/DataTransferItem-56a893bf5ae4.zig");
const Definition1795 = @import("./html/interface/DataTransferItemList-3ba0d44ca473.zig");
const Definition1796 = @import("./compression/interface/DecompressionStream-069f609a14fc.zig");
const Definition1797 = @import("./html/interface/DedicatedWorkerGlobalScope-eaa1f7a6f148.zig");
const Definition1798 = @import("./webaudio/interface/DelayNode-2ecc917b9e14.zig");
const Definition1799 = @import("./ink-enhancement/interface/DelegatedInkTrailPresenter-3e86d0dbf118.zig");
const Definition1800 = @import("./deprecation-reporting/interface/DeprecationReportBody-9fad809a56f6.zig");
const Definition1801 = @import("./mediacapture-streams/interface/DeviceChangeEvent-3272e76e00b4.zig");
const Definition1802 = @import("./orientation-event/interface/DeviceMotionEvent-cfd8895a170f.zig");
const Definition1803 = @import("./orientation-event/interface/DeviceMotionEventAcceleration-a33fa2a74c28.zig");
const Definition1804 = @import("./orientation-event/interface/DeviceMotionEventRotationRate-0f3da68d8241.zig");
const Definition1805 = @import("./orientation-event/interface/DeviceOrientationEvent-8c5fbb7f5e37.zig");
const Definition1806 = @import("./device-posture/interface/DevicePosture-493a87589b36.zig");
const Definition1807 = @import("./digital-credentials/interface/DigitalCredential-37951072d22e.zig");
const Definition1808 = @import("./digital-goods/interface/DigitalGoodsService-416d25e18def.zig");
const Definition1809 = @import("./dom/interface/Document-5f025491df9c.zig");
const Definition1810 = @import("./dom-style/interface/DocumentCSS-57c455dfe67a.zig");
const Definition1811 = @import("./dom/interface/DocumentFragment-b7e92f593cad.zig");
const Definition1812 = @import("./document-picture-in-picture/interface/DocumentPictureInPicture-e5c662cb67a6.zig");
const Definition1813 = @import("./document-picture-in-picture/interface/DocumentPictureInPictureEvent-f7e48b55176a.zig");
const Definition1814 = @import("./dom-style/interface/DocumentStyle-6d232fd17031.zig");
const Definition1815 = @import("./web-animations/interface/DocumentTimeline-9a294e822542.zig");
const Definition1816 = @import("./dom/interface/DocumentType-f3e98635a586.zig");
const Definition1817 = @import("./webidl/interface/DOMException-c9e1dc44cb42.zig");
const Definition1818 = @import("./dom/interface/DOMImplementation-783b503252bd.zig");
const Definition1819 = @import("./dom-style/interface/DOMImplementationCSS-532622971a2a.zig");
const Definition1820 = @import("./geometry/interface/DOMMatrix-8eb16a0c0029.zig");
const Definition1821 = @import("./geometry/interface/DOMMatrixReadOnly-9062881f110f.zig");
const Definition1822 = @import("./html/interface/DOMParser-91798327cb0e.zig");
const Definition1823 = @import("./geometry/interface/DOMPoint-7416ed259f70.zig");
const Definition1824 = @import("./geometry/interface/DOMPointReadOnly-f5945ec90977.zig");
const Definition1825 = @import("./geometry/interface/DOMQuad-2e2e8fa78e71.zig");
const Definition1826 = @import("./geometry/interface/DOMRect-7f991ecc3c72.zig");
const Definition1827 = @import("./geometry/interface/DOMRectList-037d6a860348.zig");
const Definition1828 = @import("./geometry/interface/DOMRectReadOnly-917778d6f683.zig");
const Definition1829 = @import("./html/interface/DOMStringList-dca97fbedc4f.zig");
const Definition1830 = @import("./html/interface/DOMStringMap-ed9722c4d1d8.zig");
const Definition1831 = @import("./dom/interface/DOMTokenList-bc7bd8441954.zig");
const Definition1832 = @import("./html/interface/DragEvent-a606e877900c.zig");
const Definition1833 = @import("./webaudio/interface/DynamicsCompressorNode-f77e9a4c9ee6.zig");
const Definition1834 = @import("./edit-context/interface/EditContext-865122254c91.zig");
const Definition1835 = @import("./dom/interface/Element-a8730409a4c7.zig");
const Definition1836 = @import("./dom-style/interface/ElementCSSInlineStyle-3311441ac376.zig");
const Definition1837 = @import("./html/interface/ElementInternals-8d1c37caf5cf.zig");
const Definition1838 = @import("./webcodecs/interface/EncodedAudioChunk-aa571e2e46b9.zig");
const Definition1839 = @import("./webcodecs/interface/EncodedVideoChunk-72670fe7ae67.zig");
const Definition1840 = @import("./epub-rs/interface/EpubReadingSystem-5f657a46d77c.zig");
const Definition1841 = @import("./html/interface/ErrorEvent-ed078add5faa.zig");
const Definition1842 = @import("./dom/interface/Event-474728a63e60.zig");
const Definition1843 = @import("./event-timing/interface/EventCounts-2daab1adf952.zig");
const Definition1844 = @import("./html/interface/EventSource-f2c7b929598f.zig");
const Definition1845 = @import("./dom/interface/EventTarget-e4fba01d9144.zig");
const Definition1846 = @import("./wasm-js-api/interface/Exception-36fbfc7fcdca.zig");
const Definition1847 = @import("./ext_blend_minmax/interface/EXT_blend_minmax-f68d4daa94e4.zig");
const Definition1848 = @import("./ext_clip_control/interface/EXT_clip_control-92b904c62344.zig");
const Definition1849 = @import("./ext_color_buffer_float/interface/EXT_color_buffer_float-940b194c9088.zig");
const Definition1850 = @import("./ext_color_buffer_half_float/interface/EXT_color_buffer_half_float-5c1c000b85ea.zig");
const Definition1851 = @import("./ext_conservative_depth/interface/EXT_conservative_depth-bb7f73c04500.zig");
const Definition1852 = @import("./ext_depth_clamp/interface/EXT_depth_clamp-61469e692941.zig");
const Definition1853 = @import("./ext_disjoint_timer_query/interface/EXT_disjoint_timer_query-73f92529d4e6.zig");
const Definition1854 = @import("./ext_disjoint_timer_query_webgl2/interface/EXT_disjoint_timer_query_webgl2-ef1fa438645b.zig");
const Definition1855 = @import("./ext_float_blend/interface/EXT_float_blend-9ca30c138b16.zig");
const Definition1856 = @import("./ext_frag_depth/interface/EXT_frag_depth-9133d3442c24.zig");
const Definition1857 = @import("./ext_polygon_offset_clamp/interface/EXT_polygon_offset_clamp-2aed2c29255f.zig");
const Definition1858 = @import("./ext_render_snorm/interface/EXT_render_snorm-b0d62ec18241.zig");
const Definition1859 = @import("./ext_shader_texture_lod/interface/EXT_shader_texture_lod-e443af5be6c2.zig");
const Definition1860 = @import("./ext_srgb/interface/EXT_sRGB-797561b2bce2.zig");
const Definition1861 = @import("./ext_texture_compression_bptc/interface/EXT_texture_compression_bptc-b61a236352de.zig");
const Definition1862 = @import("./ext_texture_compression_rgtc/interface/EXT_texture_compression_rgtc-e8ab77b09ae3.zig");
const Definition1863 = @import("./ext_texture_filter_anisotropic/interface/EXT_texture_filter_anisotropic-6c296476c253.zig");
const Definition1864 = @import("./ext_texture_mirror_clamp_to_edge/interface/EXT_texture_mirror_clamp_to_edge-7bcc40704069.zig");
const Definition1865 = @import("./ext_texture_norm16/interface/EXT_texture_norm16-6066fa531ffc.zig");
const Definition1866 = @import("./cookiestore/interface/ExtendableCookieChangeEvent-450cdfadf62d.zig");
const Definition1867 = @import("./service-workers/interface/ExtendableEvent-85a9eae2b03c.zig");
const Definition1868 = @import("./service-workers/interface/ExtendableMessageEvent-d9cacadbc83b.zig");
const Definition1869 = @import("./html/interface/External-a9e967323729.zig");
const Definition1870 = @import("./eyedropper-api/interface/EyeDropper-7c95a6d8c826.zig");
const Definition1871 = @import("./shape-detection-api/interface/FaceDetector-30685892f7be.zig");
const Definition1872 = @import("./credential-management/interface/FederatedCredential-fc870576f9c2.zig");
const Definition1873 = @import("./fenced-frame/interface/Fence-c9fb7b05a037.zig");
const Definition1874 = @import("./fenced-frame/interface/FencedFrameConfig-4f35aeb7d5d2.zig");
const Definition1875 = @import("./service-workers/interface/FetchEvent-ae2b42888dd5.zig");
const Definition1876 = @import("./fetch/interface/FetchLaterResult-a077d4509e11.zig");
const Definition1877 = @import("./fileapi/interface/File-ddbff846459b.zig");
const Definition1878 = @import("./fileapi/interface/FileList-402050b04515.zig");
const Definition1879 = @import("./fileapi/interface/FileReader-6f156dda5f6f.zig");
const Definition1880 = @import("./fileapi/interface/FileReaderSync-e286339e5bbb.zig");
const Definition1881 = @import("./entries-api/interface/FileSystem-612a2c7e8218.zig");
const Definition1882 = @import("./entries-api/interface/FileSystemDirectoryEntry-d98c067aab5d.zig");
const Definition1883 = @import("./fs/interface/FileSystemDirectoryHandle-90130ef5bd31.zig");
const Definition1884 = @import("./entries-api/interface/FileSystemDirectoryReader-fe75e5c7d6e3.zig");
const Definition1885 = @import("./entries-api/interface/FileSystemEntry-a22c3f37e5eb.zig");
const Definition1886 = @import("./entries-api/interface/FileSystemFileEntry-fc12cca24759.zig");
const Definition1887 = @import("./fs/interface/FileSystemFileHandle-0e4640032897.zig");
const Definition1888 = @import("./fs/interface/FileSystemHandle-a3fc6de02b3e.zig");
const Definition1889 = @import("./fs/interface/FileSystemSyncAccessHandle-45c30af1f9f1.zig");
const Definition1890 = @import("./fs/interface/FileSystemWritableFileStream-224b6f4fb224.zig");
const Definition1891 = @import("./uievents/interface/FocusEvent-5add007addc1.zig");
const Definition1892 = @import("./font-metrics-api/interface/Font-698d755435f0.zig");
const Definition1893 = @import("./local-font-access/interface/FontData-6d5580ca23a6.zig");
const Definition1894 = @import("./css-font-loading/interface/FontFace-bd43634442b7.zig");
const Definition1895 = @import("./css-font-loading/interface/FontFaceFeatures-5150b5b45697.zig");
const Definition1896 = @import("./css-font-loading/interface/FontFacePalette-248566f8219c.zig");
const Definition1897 = @import("./css-font-loading/interface/FontFacePalettes-6accaa8c650c.zig");
const Definition1898 = @import("./css-font-loading/interface/FontFaceSet-0ac00428eabd.zig");
const Definition1899 = @import("./css-font-loading/interface/FontFaceSetLoadEvent-859b7a888d77.zig");
const Definition1900 = @import("./css-font-loading/interface/FontFaceVariationAxis-076f938b57ba.zig");
const Definition1901 = @import("./css-font-loading/interface/FontFaceVariations-7d5a3cd7d325.zig");
const Definition1902 = @import("./font-metrics-api/interface/FontMetrics-6864288fdf3d.zig");
const Definition1903 = @import("./xhr/interface/FormData-6e1e38ae0162.zig");
const Definition1904 = @import("./html/interface/FormDataEvent-180f196c96f7.zig");
const Definition1905 = @import("./scroll-to-text-fragment/interface/FragmentDirective-7480a2e06eb3.zig");
const Definition1906 = @import("./css-layout-api/interface/FragmentResult-4d8dceccd181.zig");
const Definition1907 = @import("./webaudio/interface/GainNode-7520b11c0da8.zig");
const Definition1908 = @import("./gamepad/interface/Gamepad-4dc1f6e7c4de.zig");
const Definition1909 = @import("./gamepad/interface/GamepadButton-f57c77dce43e.zig");
const Definition1910 = @import("./gamepad/interface/GamepadEvent-5d2b0ed8baa7.zig");
const Definition1911 = @import("./gamepad/interface/GamepadHapticActuator-26c8f4a6c16b.zig");
const Definition1912 = @import("./geolocation/interface/Geolocation-d275ed83828c.zig");
const Definition1913 = @import("./geolocation/interface/GeolocationCoordinates-dd0cad9f8ba9.zig");
const Definition1914 = @import("./geolocation/interface/GeolocationPosition-c6875c98354e.zig");
const Definition1915 = @import("./geolocation/interface/GeolocationPositionError-7d549f3dc0bc.zig");
const Definition1916 = @import("./wasm-js-api/interface/Global-7fdb4c458560.zig");
const Definition1917 = @import("./webgpu/interface/GPU-59c4fcabc9e4.zig");
const Definition1918 = @import("./webgpu/interface/GPUAdapter-b0f4bc57406e.zig");
const Definition1919 = @import("./webgpu/interface/GPUAdapterInfo-3dec247c64bd.zig");
const Definition1920 = @import("./webgpu/interface/GPUBindGroup-bb48bb6de0c0.zig");
const Definition1921 = @import("./webgpu/interface/GPUBindGroupLayout-b437b5844cf2.zig");
const Definition1922 = @import("./webgpu/interface/GPUBuffer-196ec98ddb0e.zig");
const Definition1923 = @import("./webgpu/interface/GPUCanvasContext-57b0c0eeba66.zig");
const Definition1924 = @import("./webgpu/interface/GPUCommandBuffer-0e383e951e84.zig");
const Definition1925 = @import("./webgpu/interface/GPUCommandEncoder-9bf91601034a.zig");
const Definition1926 = @import("./webgpu/interface/GPUCompilationInfo-8dd65f300880.zig");
const Definition1927 = @import("./webgpu/interface/GPUCompilationMessage-c69b68eb28a1.zig");
const Definition1928 = @import("./webgpu/interface/GPUComputePassEncoder-c4ede344e2e1.zig");
const Definition1929 = @import("./webgpu/interface/GPUComputePipeline-fcc139dfd9bf.zig");
const Definition1930 = @import("./webgpu/interface/GPUDevice-8d8ddc06cd90.zig");
const Definition1931 = @import("./webgpu/interface/GPUDeviceLostInfo-fa49a2034681.zig");
const Definition1932 = @import("./webgpu/interface/GPUError-a8751670ab7a.zig");
const Definition1933 = @import("./webgpu/interface/GPUExternalTexture-fe9d887eb224.zig");
const Definition1934 = @import("./webgpu/interface/GPUInternalError-c02729c953a8.zig");
const Definition1935 = @import("./webgpu/interface/GPUOutOfMemoryError-e0a31d2f0dec.zig");
const Definition1936 = @import("./webgpu/interface/GPUPipelineError-f2a228932214.zig");
const Definition1937 = @import("./webgpu/interface/GPUPipelineLayout-b1a645b127c3.zig");
const Definition1938 = @import("./webgpu/interface/GPUQuerySet-531ead6d0b75.zig");
const Definition1939 = @import("./webgpu/interface/GPUQueue-7f300e23c66b.zig");
const Definition1940 = @import("./webgpu/interface/GPURenderBundle-c2ff326e0625.zig");
const Definition1941 = @import("./webgpu/interface/GPURenderBundleEncoder-bcd80c4767d2.zig");
const Definition1942 = @import("./webgpu/interface/GPURenderPassEncoder-c242650b754b.zig");
const Definition1943 = @import("./webgpu/interface/GPURenderPipeline-02d12da75071.zig");
const Definition1944 = @import("./webgpu/interface/GPUSampler-1370ae64ac3e.zig");
const Definition1945 = @import("./webgpu/interface/GPUShaderModule-367acc693352.zig");
const Definition1946 = @import("./webgpu/interface/GPUSupportedFeatures-4fb83e498829.zig");
const Definition1947 = @import("./webgpu/interface/GPUSupportedLimits-fe3ae73c7d6d.zig");
const Definition1948 = @import("./webgpu/interface/GPUTexture-c56b0985fd67.zig");
const Definition1949 = @import("./webgpu/interface/GPUTextureView-f15d99d6917d.zig");
const Definition1950 = @import("./webgpu/interface/GPUUncapturedErrorEvent-2adcb2945898.zig");
const Definition1951 = @import("./webgpu/interface/GPUValidationError-8ef4be64d1d5.zig");
const Definition1952 = @import("./accelerometer/interface/GravitySensor-85fde0ed0b7d.zig");
const Definition1953 = @import("./web-animations-2/interface/GroupEffect-d68c26153b92.zig");
const Definition1954 = @import("./gyroscope/interface/Gyroscope-43972136d16f.zig");
const Definition1955 = @import("./handwriting-recognition/interface/HandwritingDrawing-761a25f3b2dc.zig");
const Definition1956 = @import("./handwriting-recognition/interface/HandwritingRecognizer-a38fe23784ab.zig");
const Definition1957 = @import("./handwriting-recognition/interface/HandwritingStroke-ff18f4b1b24d.zig");
const Definition1958 = @import("./html/interface/HashChangeEvent-92520503ffe6.zig");
const Definition1959 = @import("./fetch/interface/Headers-11e4baa64553.zig");
const Definition1960 = @import("./hid/interface/HID-f541f053a818.zig");
const Definition1961 = @import("./hid/interface/HIDConnectionEvent-3e39450aeea3.zig");
const Definition1962 = @import("./hid/interface/HIDDevice-69313d453c32.zig");
const Definition1963 = @import("./hid/interface/HIDInputReportEvent-a51339c8af3d.zig");
const Definition1964 = @import("./css-highlight-api/interface/Highlight-98aa869c483f.zig");
const Definition1965 = @import("./css-highlight-api/interface/HighlightRegistry-24113196b010.zig");
const Definition1966 = @import("./html/interface/History-4e684072a9fe.zig");
const Definition1967 = @import("./html/interface/HTMLAllCollection-f82bad50b42d.zig");
const Definition1968 = @import("./html/interface/HTMLAnchorElement-cc87e4c6b01b.zig");
const Definition1969 = @import("./html/interface/HTMLAreaElement-7c17af7560b3.zig");
const Definition1970 = @import("./html/interface/HTMLAudioElement-98fbc8b24f75.zig");
const Definition1971 = @import("./html/interface/HTMLBaseElement-2e09d2a37d2f.zig");
const Definition1972 = @import("./html/interface/HTMLBodyElement-b5649ac4b948.zig");
const Definition1973 = @import("./html/interface/HTMLBRElement-f9e3ab5d55c1.zig");
const Definition1974 = @import("./html/interface/HTMLButtonElement-cfcf4b65f5dd.zig");
const Definition1975 = @import("./mediacapture-extensions/interface/HTMLCameraElement-24ff624085ce.zig");
const Definition1976 = @import("./html/interface/HTMLCanvasElement-45a505ab2181.zig");
const Definition1977 = @import("./dom/interface/HTMLCollection-68ca41905673.zig");
const Definition1978 = @import("./html/interface/HTMLDataElement-4a88b7d1f89c.zig");
const Definition1979 = @import("./html/interface/HTMLDataListElement-109d7bdcc3eb.zig");
const Definition1980 = @import("./html/interface/HTMLDetailsElement-ea0ccf075a2a.zig");
const Definition1981 = @import("./html/interface/HTMLDialogElement-effea473df48.zig");
const Definition1982 = @import("./html/interface/HTMLDirectoryElement-199e836afc3d.zig");
const Definition1983 = @import("./html/interface/HTMLDivElement-a861065d6ff3.zig");
const Definition1984 = @import("./html/interface/HTMLDListElement-a0b2dfc95f18.zig");
const Definition1985 = @import("./html/interface/HTMLElement-695d39b50f1f.zig");
const Definition1986 = @import("./html/interface/HTMLEmbedElement-367f36d27318.zig");
const Definition1987 = @import("./fenced-frame/interface/HTMLFencedFrameElement-3bf45697213f.zig");
const Definition1988 = @import("./html/interface/HTMLFieldSetElement-5941bb941b9a.zig");
const Definition1989 = @import("./html/interface/HTMLFontElement-ccd44ef1fd8e.zig");
const Definition1990 = @import("./html/interface/HTMLFormControlsCollection-4299278999de.zig");
const Definition1991 = @import("./html/interface/HTMLFormElement-bbcebd07626f.zig");
const Definition1992 = @import("./html/interface/HTMLFrameElement-9b0eeacd8d81.zig");
const Definition1993 = @import("./html/interface/HTMLFrameSetElement-0a7b370c994e.zig");
const Definition1994 = @import("./geolocation-element/interface/HTMLGeolocationElement-6dd3f21bb42b.zig");
const Definition1995 = @import("./html/interface/HTMLHeadElement-7c0129e40843.zig");
const Definition1996 = @import("./html/interface/HTMLHeadingElement-3ae36cda4071.zig");
const Definition1997 = @import("./html/interface/HTMLHRElement-b4942e29f857.zig");
const Definition1998 = @import("./html/interface/HTMLHtmlElement-362815076510.zig");
const Definition1999 = @import("./html/interface/HTMLIFrameElement-d81c3026b5ab.zig");
const Definition2000 = @import("./html/interface/HTMLImageElement-ab981af4f941.zig");
const Definition2001 = @import("./html/interface/HTMLInputElement-74ff49072987.zig");
const Definition2002 = @import("./install-element/interface/HTMLInstallElement-0e8efadf0808.zig");
const Definition2003 = @import("./html/interface/HTMLLabelElement-68c1c6b46509.zig");
const Definition2004 = @import("./html/interface/HTMLLegendElement-c4aaf5e85d19.zig");
const Definition2005 = @import("./html/interface/HTMLLIElement-f8ba9fe7b0ae.zig");
const Definition2006 = @import("./html/interface/HTMLLinkElement-339d24f49623.zig");
const Definition2007 = @import("./html/interface/HTMLMapElement-4e38f78d4a0c.zig");
const Definition2008 = @import("./html/interface/HTMLMarqueeElement-df931c53e42a.zig");
const Definition2009 = @import("./html/interface/HTMLMediaElement-aa46b9bce9ca.zig");
const Definition2010 = @import("./html/interface/HTMLMenuElement-85adccf79707.zig");
const Definition2011 = @import("./html/interface/HTMLMetaElement-1d80cbd7832f.zig");
const Definition2012 = @import("./html/interface/HTMLMeterElement-54ad81265946.zig");
const Definition2013 = @import("./mediacapture-extensions/interface/HTMLMicrophoneElement-e7ee7c543fcb.zig");
const Definition2014 = @import("./model-element/interface/HTMLModelElement-67bdf8de2bc0.zig");
const Definition2015 = @import("./html/interface/HTMLModElement-cd362c007c68.zig");
const Definition2016 = @import("./html/interface/HTMLObjectElement-9cd32c0ae607.zig");
const Definition2017 = @import("./html/interface/HTMLOListElement-4406a5c7007c.zig");
const Definition2018 = @import("./html/interface/HTMLOptGroupElement-94efa3aecbc4.zig");
const Definition2019 = @import("./html/interface/HTMLOptionElement-9e428cb7394c.zig");
const Definition2020 = @import("./html/interface/HTMLOptionsCollection-09c64641441c.zig");
const Definition2021 = @import("./html/interface/HTMLOutputElement-7ba15a6bc969.zig");
const Definition2022 = @import("./html/interface/HTMLParagraphElement-1a1401228318.zig");
const Definition2023 = @import("./html/interface/HTMLParamElement-0f5a8b6edd8f.zig");
const Definition2024 = @import("./html/interface/HTMLPictureElement-28d9b97aecfc.zig");
const Definition2025 = @import("./portals/interface/HTMLPortalElement-b743895fd519.zig");
const Definition2026 = @import("./html/interface/HTMLPreElement-d4bfb5807cf6.zig");
const Definition2027 = @import("./html/interface/HTMLProgressElement-f9ac4fa697d8.zig");
const Definition2028 = @import("./html/interface/HTMLQuoteElement-b6265e3ad3d7.zig");
const Definition2029 = @import("./html/interface/HTMLScriptElement-c7deb057446c.zig");
const Definition2030 = @import("./html/interface/HTMLSelectedContentElement-750ec241b8f6.zig");
const Definition2031 = @import("./html/interface/HTMLSelectElement-1a61e2aeb25a.zig");
const Definition2032 = @import("./html/interface/HTMLSlotElement-bbc025f31b60.zig");
const Definition2033 = @import("./html/interface/HTMLSourceElement-b3ad8c9b24ca.zig");
const Definition2034 = @import("./html/interface/HTMLSpanElement-e99b1a204abb.zig");
const Definition2035 = @import("./html/interface/HTMLStyleElement-aed5bc80f3b6.zig");
const Definition2036 = @import("./html/interface/HTMLTableCaptionElement-4b71583310d5.zig");
const Definition2037 = @import("./html/interface/HTMLTableCellElement-4190710f6fea.zig");
const Definition2038 = @import("./html/interface/HTMLTableColElement-e6fe661395be.zig");
const Definition2039 = @import("./html/interface/HTMLTableElement-f1e62850ee1a.zig");
const Definition2040 = @import("./html/interface/HTMLTableRowElement-5030e4be4c97.zig");
const Definition2041 = @import("./html/interface/HTMLTableSectionElement-eed4ec2e0e17.zig");
const Definition2042 = @import("./html/interface/HTMLTemplateElement-d49a3597c2f9.zig");
const Definition2043 = @import("./html/interface/HTMLTextAreaElement-78159a66b221.zig");
const Definition2044 = @import("./html/interface/HTMLTimeElement-fb6eb98cfdf4.zig");
const Definition2045 = @import("./html/interface/HTMLTitleElement-bba1d7f0c2f7.zig");
const Definition2046 = @import("./html/interface/HTMLTrackElement-549e7776f125.zig");
const Definition2047 = @import("./html/interface/HTMLUListElement-4adaf1a013b5.zig");
const Definition2048 = @import("./html/interface/HTMLUnknownElement-75062f1d8c99.zig");
const Definition2049 = @import("./mediacapture-extensions/interface/HTMLUserMediaElement-6ec5eed76311.zig");
const Definition2050 = @import("./html/interface/HTMLVideoElement-730751426d46.zig");
const Definition2051 = @import("./indexeddb/interface/IDBCursor-1eb868f63759.zig");
const Definition2052 = @import("./indexeddb/interface/IDBCursorWithValue-37733091cc0b.zig");
const Definition2053 = @import("./indexeddb/interface/IDBDatabase-796ae0368a7d.zig");
const Definition2054 = @import("./indexeddb/interface/IDBFactory-634997f7dab6.zig");
const Definition2055 = @import("./indexeddb/interface/IDBIndex-de395121fdc4.zig");
const Definition2056 = @import("./indexeddb/interface/IDBKeyRange-e604dbe8bca7.zig");
const Definition2057 = @import("./indexeddb/interface/IDBObjectStore-3b6caf46e4dc.zig");
const Definition2058 = @import("./indexeddb/interface/IDBOpenDBRequest-2f640c73cd17.zig");
const Definition2059 = @import("./indexeddb/interface/IDBRecord-a5b93fcad3f5.zig");
const Definition2060 = @import("./indexeddb/interface/IDBRequest-1e569060e4d9.zig");
const Definition2061 = @import("./indexeddb/interface/IDBTransaction-d984847e103c.zig");
const Definition2062 = @import("./indexeddb/interface/IDBVersionChangeEvent-55d4ba34eecf.zig");
const Definition2063 = @import("./fedcm/interface/IdentityCredential-bd3fcf5077a1.zig");
const Definition2064 = @import("./fedcm/interface/IdentityCredentialError-88a26bb0e3d3.zig");
const Definition2065 = @import("./fedcm/interface/IdentityProvider-9d65d8ea94b8.zig");
const Definition2066 = @import("./requestidlecallback/interface/IdleDeadline-30443bb70506.zig");
const Definition2067 = @import("./idle-detection/interface/IdleDetector-3df37141424a.zig");
const Definition2068 = @import("./webaudio/interface/IIRFilterNode-03d4c9551460.zig");
const Definition2069 = @import("./html/interface/ImageBitmap-40542562d92c.zig");
const Definition2070 = @import("./html/interface/ImageBitmapRenderingContext-f4abf9f75262.zig");
const Definition2071 = @import("./image-capture/interface/ImageCapture-c0652000ca13.zig");
const Definition2072 = @import("./html/interface/ImageData-25fbed38e5f3.zig");
const Definition2073 = @import("./webcodecs/interface/ImageDecoder-e2b7d29d730f.zig");
const Definition2074 = @import("./webcodecs/interface/ImageTrack-5ba950da4bbc.zig");
const Definition2075 = @import("./webcodecs/interface/ImageTrackList-889e481fcb51.zig");
const Definition2076 = @import("./ink-enhancement/interface/Ink-af5ffdff5876.zig");
const Definition2077 = @import("./input-device-capabilities/interface/InputDeviceCapabilities-cba726ba5466.zig");
const Definition2078 = @import("./mediacapture-streams/interface/InputDeviceInfo-f34ee7ada8b5.zig");
const Definition2079 = @import("./uievents/interface/InputEvent-bcfa061f717c.zig");
const Definition2080 = @import("./service-workers/interface/InstallEvent-2ea0570bd967.zig");
const Definition2081 = @import("./install-element/interface/InstallResultEvent-0dbfb129713d.zig");
const Definition2082 = @import("./wasm-js-api/interface/Instance-843f23a75618.zig");
const Definition2083 = @import("./soft-navigations/interface/InteractionContentfulPaint-b4e889f712c4.zig");
const Definition2084 = @import("./intersection-observer/interface/IntersectionObserver-c89e93ca52d7.zig");
const Definition2085 = @import("./intersection-observer/interface/IntersectionObserverEntry-92e03610ad67.zig");
const Definition2086 = @import("./intervention-reporting/interface/InterventionReportBody-d8fed1c27e4e.zig");
const Definition2087 = @import("./css-layout-api/interface/IntrinsicSizes-b01fc2ff960b.zig");
const Definition2088 = @import("./json-ld-api/interface/JsonLd-a86dff3c14cd.zig");
const Definition2089 = @import("./json-ld-api/interface/JsonLdProcessor-d13140b34f1e.zig");
const Definition2090 = @import("./keyboard-lock/interface/Keyboard-1f4319f80449.zig");
const Definition2091 = @import("./uievents/interface/KeyboardEvent-90092089a57d.zig");
const Definition2092 = @import("./keyboard-map/interface/KeyboardLayoutMap-aacf2da39976.zig");
const Definition2093 = @import("./web-animations/interface/KeyframeEffect-3b57d9eeb1f2.zig");
const Definition2094 = @import("./webrtc-encoded-transform/interface/KeyFrameRequestEvent-36f471740fe4.zig");
const Definition2095 = @import("./khr_parallel_shader_compile/interface/KHR_parallel_shader_compile-a9afe3d07916.zig");
const Definition2096 = @import("./translation-api/interface/LanguageDetector-5065f833360a.zig");
const Definition2097 = @import("./prompt-api/interface/LanguageModel-82722e0feead.zig");
const Definition2098 = @import("./prompt-api/interface/LanguageModelParams-04a357d7cc41.zig");
const Definition2099 = @import("./prompt-api/interface/LanguageModelToolCall-9f1bc0bbd6da.zig");
const Definition2100 = @import("./prompt-api/interface/LanguageModelToolError-909f8787d0c3.zig");
const Definition2101 = @import("./prompt-api/interface/LanguageModelToolSuccess-1dab591e5a2f.zig");
const Definition2102 = @import("./largest-contentful-paint/interface/LargestContentfulPaint-f472cac4a462.zig");
const Definition2103 = @import("./web-app-launch/interface/LaunchParams-3ef033bc6e83.zig");
const Definition2104 = @import("./web-app-launch/interface/LaunchQueue-4389cc5ea3bf.zig");
const Definition2105 = @import("./css-layout-api/interface/LayoutChild-4a313cfcc8bd.zig");
const Definition2106 = @import("./css-layout-api/interface/LayoutConstraints-050c181e3236.zig");
const Definition2107 = @import("./css-layout-api/interface/LayoutEdges-1305c168faf5.zig");
const Definition2108 = @import("./css-layout-api/interface/LayoutFragment-84c77d55a9c2.zig");
const Definition2109 = @import("./layout-instability/interface/LayoutShift-c5677c90d601.zig");
const Definition2110 = @import("./layout-instability/interface/LayoutShiftAttribution-595dc8a6ac72.zig");
const Definition2111 = @import("./css-layout-api/interface/LayoutWorkletGlobalScope-8ca8e8aa2d87.zig");
const Definition2112 = @import("./accelerometer/interface/LinearAccelerationSensor-72e89ddba61a.zig");
const Definition2113 = @import("./dom-style/interface/LinkStyle-eb68c9aadb9a.zig");
const Definition2114 = @import("./html/interface/Location-4936dc6918f1.zig");
const Definition2115 = @import("./web-locks/interface/Lock-77589933a435.zig");
const Definition2116 = @import("./web-locks/interface/LockManager-ee8874d56cf8.zig");
const Definition2117 = @import("./magnetometer/interface/Magnetometer-87f397b28714.zig");
const Definition2118 = @import("./media-source/interface/ManagedMediaSource-97cb11a00d29.zig");
const Definition2119 = @import("./media-source/interface/ManagedSourceBuffer-a96f72f3fe37.zig");
const Definition2120 = @import("./mathml-core/interface/MathMLAnchorElement-210e5332e216.zig");
const Definition2121 = @import("./mathml-core/interface/MathMLElement-b13286c4a70e.zig");
const Definition2122 = @import("./media-capabilities/interface/MediaCapabilities-feea2b5e35c8.zig");
const Definition2123 = @import("./mediacapture-streams/interface/MediaDeviceInfo-6727f637732a.zig");
const Definition2124 = @import("./mediacapture-streams/interface/MediaDevices-885f1d7d6545.zig");
const Definition2125 = @import("./webaudio/interface/MediaElementAudioSourceNode-7a5dfcf06f6b.zig");
const Definition2126 = @import("./encrypted-media/interface/MediaEncryptedEvent-da4c1a686e2f.zig");
const Definition2127 = @import("./html/interface/MediaError-4475983f2362.zig");
const Definition2128 = @import("./encrypted-media/interface/MediaKeyMessageEvent-7c51464d96f9.zig");
const Definition2129 = @import("./encrypted-media/interface/MediaKeys-0e0c5540c33b.zig");
const Definition2130 = @import("./encrypted-media/interface/MediaKeySession-7f304cd33685.zig");
const Definition2131 = @import("./encrypted-media/interface/MediaKeyStatusMap-cf78ccf653ec.zig");
const Definition2132 = @import("./encrypted-media/interface/MediaKeySystemAccess-8ec86ab4e8ee.zig");
const Definition2133 = @import("./dom-style/interface/MediaList-4d2c31f3dccd.zig");
const Definition2134 = @import("./mediasession/interface/MediaMetadata-509867daf46e.zig");
const Definition2135 = @import("./cssom-view/interface/MediaQueryList-14b8c04ae0e1.zig");
const Definition2136 = @import("./cssom-view/interface/MediaQueryListEvent-6bd32131b592.zig");
const Definition2137 = @import("./mediastream-recording/interface/MediaRecorder-c09b7e308b27.zig");
const Definition2138 = @import("./mediasession/interface/MediaSession-428a57fe619f.zig");
const Definition2139 = @import("./media-source/interface/MediaSource-5a55410c2103.zig");
const Definition2140 = @import("./media-source/interface/MediaSourceHandle-5ffc801d0373.zig");
const Definition2141 = @import("./mediacapture-streams/interface/MediaStream-fc4debf1fe2a.zig");
const Definition2142 = @import("./webaudio/interface/MediaStreamAudioDestinationNode-8b50fa757686.zig");
const Definition2143 = @import("./webaudio/interface/MediaStreamAudioSourceNode-a11209d95768.zig");
const Definition2144 = @import("./mediacapture-streams/interface/MediaStreamTrack-47610dda2d66.zig");
const Definition2145 = @import("./webaudio/interface/MediaStreamTrackAudioSourceNode-7d33c2d3eb45.zig");
const Definition2146 = @import("./mediacapture-extensions/interface/MediaStreamTrackAudioStats-43543070ed14.zig");
const Definition2147 = @import("./mediacapture-streams/interface/MediaStreamTrackEvent-60326c9179e8.zig");
const Definition2148 = @import("./mediacapture-transform/interface/MediaStreamTrackHandle-0c8e8a9ed78d.zig");
const Definition2149 = @import("./mediacapture-transform/interface/MediaStreamTrackProcessor-1e9bcc0138f8.zig");
const Definition2150 = @import("./mediacapture-extensions/interface/MediaStreamTrackVideoStats-a408e7fa8f4b.zig");
const Definition2151 = @import("./wasm-js-api/interface/Memory-db3e262c71ba.zig");
const Definition2152 = @import("./html/interface/MessageChannel-3c9f8619cc81.zig");
const Definition2153 = @import("./html/interface/MessageEvent-8fbd222a54d7.zig");
const Definition2154 = @import("./html/interface/MessagePort-ff16003ef82e.zig");
const Definition2155 = @import("./webmidi/interface/MIDIAccess-0afa4c6caef9.zig");
const Definition2156 = @import("./webmidi/interface/MIDIConnectionEvent-c1cb39880f9f.zig");
const Definition2157 = @import("./webmidi/interface/MIDIInput-c003eec09025.zig");
const Definition2158 = @import("./webmidi/interface/MIDIInputMap-134a6974dcab.zig");
const Definition2159 = @import("./webmidi/interface/MIDIMessageEvent-a323b9ab4d45.zig");
const Definition2160 = @import("./webmidi/interface/MIDIOutput-315a76f7605b.zig");
const Definition2161 = @import("./webmidi/interface/MIDIOutputMap-6a86d1a2f779.zig");
const Definition2162 = @import("./webmidi/interface/MIDIPort-c27894bb36da.zig");
const Definition2163 = @import("./html/interface/MimeType-6cc6cb33ca3b.zig");
const Definition2164 = @import("./html/interface/MimeTypeArray-7fb2cb221bfb.zig");
const Definition2165 = @import("./webnn/interface/ML-e093d5667793.zig");
const Definition2166 = @import("./webnn/interface/MLContext-03c89ac3d0cd.zig");
const Definition2167 = @import("./webnn/interface/MLGraph-f5482e878bfe.zig");
const Definition2168 = @import("./webnn/interface/MLGraphBuilder-5f2b20b84d4b.zig");
const Definition2169 = @import("./webnn/interface/MLOperand-be4e2489780d.zig");
const Definition2170 = @import("./webnn/interface/MLTensor-76ed4fd03a8a.zig");
const Definition2171 = @import("./webmcp/interface/ModelContext-7eb6a948e082.zig");
const Definition2172 = @import("./wasm-js-api/interface/Module-e1e8dc207d16.zig");
const Definition2173 = @import("./pointerevents/interface/MouseEvent-3791bf2454dd.zig");
const Definition2174 = @import("./direct-sockets/interface/MulticastController-09c40282dbd4.zig");
const Definition2175 = @import("./dom/interface/MutationObserver-317cb4d3c5d6.zig");
const Definition2176 = @import("./dom/interface/MutationRecord-79be082034b0.zig");
const Definition2177 = @import("./css-regions/interface/NamedFlow-02b439805d9c.zig");
const Definition2178 = @import("./css-regions/interface/NamedFlowMap-6c3ca46af9fc.zig");
const Definition2179 = @import("./dom/interface/NamedNodeMap-d137c2ee965e.zig");
const Definition2180 = @import("./html/interface/NavigateEvent-8305045e1d73.zig");
const Definition2181 = @import("./html/interface/Navigation-3e3fbed01b34.zig");
const Definition2182 = @import("./html/interface/NavigationActivation-9533d52e530c.zig");
const Definition2183 = @import("./html/interface/NavigationCurrentEntryChangeEvent-919bd5afc9f8.zig");
const Definition2184 = @import("./html/interface/NavigationDestination-280e9bf11266.zig");
const Definition2185 = @import("./css-nav/interface/NavigationEvent-790461e996a5.zig");
const Definition2186 = @import("./html/interface/NavigationHistoryEntry-2f5b5d923a1f.zig");
const Definition2187 = @import("./html/interface/NavigationPrecommitController-44617f395167.zig");
const Definition2188 = @import("./service-workers/interface/NavigationPreloadManager-6a54a15416e1.zig");
const Definition2189 = @import("./html/interface/NavigationTransition-749f72a1a637.zig");
const Definition2190 = @import("./html/interface/Navigator-db9b260fecb3.zig");
const Definition2191 = @import("./login-status/interface/NavigatorLogin-166f68923a20.zig");
const Definition2192 = @import("./device-attributes/interface/NavigatorManagedData-994cd90e750c.zig");
const Definition2193 = @import("./ua-client-hints/interface/NavigatorUAData-267c96c6e72f.zig");
const Definition2194 = @import("./web-nfc/interface/NDEFMessage-9dd406947dbb.zig");
const Definition2195 = @import("./web-nfc/interface/NDEFReader-09c98fe50fb4.zig");
const Definition2196 = @import("./web-nfc/interface/NDEFReadingEvent-bc6f60540511.zig");
const Definition2197 = @import("./web-nfc/interface/NDEFRecord-e51a6cabb04d.zig");
const Definition2198 = @import("./netinfo/interface/NetworkInformation-fde8c8ba8608.zig");
const Definition2199 = @import("./dom/interface/Node-29d56f3ccb27.zig");
const Definition2200 = @import("./dom/interface/NodeIterator-777aee0822d2.zig");
const Definition2201 = @import("./dom/interface/NodeList-cb1b7faeaab1.zig");
const Definition2202 = @import("./dom/interface/NodeRange-804d934551e9.zig");
const Definition2203 = @import("./notifications/interface/Notification-286bf06ef0fb.zig");
const Definition2204 = @import("./notifications/interface/NotificationEvent-71ac191fe868.zig");
const Definition2205 = @import("./html/interface/NotRestoredReasonDetails-db06146b931c.zig");
const Definition2206 = @import("./html/interface/NotRestoredReasons-4286b2c5ccc0.zig");
const Definition2207 = @import("./nv_shader_noperspective_interpolation/interface/NV_shader_noperspective_interpolation-dcf518d51293.zig");
const Definition2208 = @import("./observable/interface/Observable-b5c0aa1b4c97.zig");
const Definition2209 = @import("./oes_draw_buffers_indexed/interface/OES_draw_buffers_indexed-ab8049f82919.zig");
const Definition2210 = @import("./oes_element_index_uint/interface/OES_element_index_uint-35e00a240940.zig");
const Definition2211 = @import("./oes_fbo_render_mipmap/interface/OES_fbo_render_mipmap-c43a4f503d1e.zig");
const Definition2212 = @import("./oes_sample_variables/interface/OES_sample_variables-5e7bdb14a972.zig");
const Definition2213 = @import("./oes_shader_multisample_interpolation/interface/OES_shader_multisample_interpolation-17b75aa8b9ae.zig");
const Definition2214 = @import("./oes_standard_derivatives/interface/OES_standard_derivatives-8c26e89f6544.zig");
const Definition2215 = @import("./oes_texture_float/interface/OES_texture_float-9b9b9b6dd426.zig");
const Definition2216 = @import("./oes_texture_float_linear/interface/OES_texture_float_linear-9017a922b25b.zig");
const Definition2217 = @import("./oes_texture_half_float/interface/OES_texture_half_float-5e54a0d6453c.zig");
const Definition2218 = @import("./oes_texture_half_float_linear/interface/OES_texture_half_float_linear-da19f0a8efac.zig");
const Definition2219 = @import("./oes_vertex_array_object/interface/OES_vertex_array_object-7c0119c8ee2b.zig");
const Definition2220 = @import("./webaudio/interface/OfflineAudioCompletionEvent-513551b1fe30.zig");
const Definition2221 = @import("./webaudio/interface/OfflineAudioContext-036bf8528cf6.zig");
const Definition2222 = @import("./html/interface/OffscreenCanvas-88a071d2110d.zig");
const Definition2223 = @import("./html/interface/OffscreenCanvasRenderingContext2D-f50f88b66bb9.zig");
const Definition2224 = @import("./webextensions/interface/OnAlarmEvent-1e0a302fca16.zig");
const Definition2225 = @import("./orientation-sensor/interface/OrientationSensor-82192678b327.zig");
const Definition2226 = @import("./html/interface/Origin-24a6bf82bfae.zig");
const Definition2227 = @import("./webaudio/interface/OscillatorNode-5592efcaca8a.zig");
const Definition2228 = @import("./web-otp/interface/OTPCredential-1baa5fbf778e.zig");
const Definition2229 = @import("./mediacapture-streams/interface/OverconstrainedError-01044f9779cc.zig");
const Definition2230 = @import("./css-overscroll/interface/OverscrollEvent-e9d79a48263c.zig");
const Definition2231 = @import("./ovr_multiview2/interface/OVR_multiview2-9bf033832da0.zig");
const Definition2232 = @import("./html/interface/PageRevealEvent-11ef59e59b5d.zig");
const Definition2233 = @import("./html/interface/PageSwapEvent-7fcb4d1586ab.zig");
const Definition2234 = @import("./html/interface/PageTransitionEvent-2f95b8502d5f.zig");
const Definition2235 = @import("./css-paint-api/interface/PaintRenderingContext2D-06640a6dca6b.zig");
const Definition2236 = @import("./css-paint-api/interface/PaintSize-978e81c8db96.zig");
const Definition2237 = @import("./css-paint-api/interface/PaintWorkletGlobalScope-32f84c5cde3d.zig");
const Definition2238 = @import("./webaudio/interface/PannerNode-749ef8d95473.zig");
const Definition2239 = @import("./credential-management/interface/PasswordCredential-f97039dcf63d.zig");
const Definition2240 = @import("./html/interface/Path2D-c1c991a8e63e.zig");
const Definition2241 = @import("./web-based-payment-handler/interface/PaymentManager-527a24cf4403.zig");
const Definition2242 = @import("./payment-request/interface/PaymentMethodChangeEvent-4fae92f39a1d.zig");
const Definition2243 = @import("./payment-request/interface/PaymentRequest-48b20a2be894.zig");
const Definition2244 = @import("./web-based-payment-handler/interface/PaymentRequestEvent-b1db21d2797f.zig");
const Definition2245 = @import("./payment-request/interface/PaymentRequestUpdateEvent-d5985fafa981.zig");
const Definition2246 = @import("./payment-request/interface/PaymentResponse-d285692d1675.zig");
const Definition2247 = @import("./hr-time/interface/Performance-2cb01b731f1e.zig");
const Definition2248 = @import("./container-timing/interface/PerformanceContainerTiming-8b7caa9bc92b.zig");
const Definition2249 = @import("./element-timing/interface/PerformanceElementTiming-91d08c5e2b80.zig");
const Definition2250 = @import("./performance-timeline/interface/PerformanceEntry-e88d343aafbe.zig");
const Definition2251 = @import("./event-timing/interface/PerformanceEventTiming-59d79758a87f.zig");
const Definition2252 = @import("./long-animation-frames/interface/PerformanceLongAnimationFrameTiming-5d956bc2b23b.zig");
const Definition2253 = @import("./longtasks/interface/PerformanceLongTaskTiming-fcb41f58d608.zig");
const Definition2254 = @import("./user-timing/interface/PerformanceMark-c731f614372e.zig");
const Definition2255 = @import("./user-timing/interface/PerformanceMeasure-d385d86c8a6c.zig");
const Definition2256 = @import("./navigation-timing/interface/PerformanceNavigation-686711e5e9a7.zig");
const Definition2257 = @import("./navigation-timing/interface/PerformanceNavigationTiming-0c5a1c88b9a0.zig");
const Definition2258 = @import("./performance-timeline/interface/PerformanceObserver-ffa32513540b.zig");
const Definition2259 = @import("./performance-timeline/interface/PerformanceObserverEntryList-93fb95c9466c.zig");
const Definition2260 = @import("./paint-timing/interface/PerformancePaintTiming-cb251db430f1.zig");
const Definition2261 = @import("./resource-timing/interface/PerformanceResourceTiming-79ce532f59e2.zig");
const Definition2262 = @import("./long-animation-frames/interface/PerformanceScriptTiming-00d63badc1df.zig");
const Definition2263 = @import("./server-timing/interface/PerformanceServerTiming-cbc3958c7ab6.zig");
const Definition2264 = @import("./soft-navigations/interface/PerformanceSoftNavigation-452ce5c54071.zig");
const Definition2265 = @import("./navigation-timing/interface/PerformanceTiming-e187769fe1fd.zig");
const Definition2266 = @import("./navigation-timing/interface/PerformanceTimingConfidence-03eb1dc9d2e0.zig");
const Definition2267 = @import("./periodic-background-sync/interface/PeriodicSyncEvent-352b5c0112f9.zig");
const Definition2268 = @import("./periodic-background-sync/interface/PeriodicSyncManager-da18ac91c3dc.zig");
const Definition2269 = @import("./webaudio/interface/PeriodicWave-a2b013890237.zig");
const Definition2270 = @import("./permissions/interface/Permissions-d036e57f1719.zig");
const Definition2271 = @import("./permissions-policy/interface/PermissionsPolicy-5ae34f854c0a.zig");
const Definition2272 = @import("./permissions-policy/interface/PermissionsPolicyViolationReportBody-a91c8e03d594.zig");
const Definition2273 = @import("./permissions/interface/PermissionStatus-8b63fd6f3222.zig");
const Definition2274 = @import("./picture-in-picture/interface/PictureInPictureEvent-f09d0fba6744.zig");
const Definition2275 = @import("./picture-in-picture/interface/PictureInPictureWindow-3db099c912c7.zig");
const Definition2276 = @import("./html/interface/Plugin-082dd96863be.zig");
const Definition2277 = @import("./html/interface/PluginArray-fc787491457a.zig");
const Definition2278 = @import("./pointerevents/interface/PointerEvent-0650f40d4540.zig");
const Definition2279 = @import("./pointer-animations/interface/PointerTimeline-7f27ac2e77b0.zig");
const Definition2280 = @import("./html/interface/PopStateEvent-ee9ebea062b9.zig");
const Definition2281 = @import("./portals/interface/PortalActivateEvent-175bb859b597.zig");
const Definition2282 = @import("./portals/interface/PortalHost-4751e241a0ab.zig");
const Definition2283 = @import("./mediaqueries-5/interface/PreferenceManager-39786bbd8ae0.zig");
const Definition2284 = @import("./mediaqueries-5/interface/PreferenceObject-e3f6ad939c45.zig");
const Definition2285 = @import("./presentation-api/interface/Presentation-9709953cd63b.zig");
const Definition2286 = @import("./presentation-api/interface/PresentationAvailability-c64d9cfd8319.zig");
const Definition2287 = @import("./presentation-api/interface/PresentationConnection-7f714894052c.zig");
const Definition2288 = @import("./presentation-api/interface/PresentationConnectionAvailableEvent-5cadbe184987.zig");
const Definition2289 = @import("./presentation-api/interface/PresentationConnectionCloseEvent-10d687726219.zig");
const Definition2290 = @import("./presentation-api/interface/PresentationConnectionList-0fc33e79f1e7.zig");
const Definition2291 = @import("./presentation-api/interface/PresentationReceiver-ab857972c164.zig");
const Definition2292 = @import("./presentation-api/interface/PresentationRequest-2dcdaa721197.zig");
const Definition2293 = @import("./compute-pressure/interface/PressureObserver-cbba849ce629.zig");
const Definition2294 = @import("./compute-pressure/interface/PressureRecord-501c47be6505.zig");
const Definition2295 = @import("./dom/interface/ProcessingInstruction-e8eff5e9300d.zig");
const Definition2296 = @import("./js-self-profiling/interface/Profiler-66535e4aaa01.zig");
const Definition2297 = @import("./xhr/interface/ProgressEvent-d0b220d6dcd6.zig");
const Definition2298 = @import("./html/interface/PromiseRejectionEvent-1a48ec57a8d5.zig");
const Definition2299 = @import("./proofreader-api/interface/Proofreader-197de00fdd4c.zig");
const Definition2300 = @import("./proximity/interface/ProximitySensor-d6affce47770.zig");
const Definition2301 = @import("./webauthn/interface/PublicKeyCredential-d880dcf118fd.zig");
const Definition2302 = @import("./push-api/interface/PushEvent-cd7061272124.zig");
const Definition2303 = @import("./push-api/interface/PushManager-dff6486c1b52.zig");
const Definition2304 = @import("./push-api/interface/PushMessageData-4140e87d5d69.zig");
const Definition2305 = @import("./push-api/interface/PushSubscription-bca599e83be3.zig");
const Definition2306 = @import("./push-api/interface/PushSubscriptionChangeEvent-869ddd0822e6.zig");
const Definition2307 = @import("./push-api/interface/PushSubscriptionOptions-eee0f1fbd61c.zig");
const Definition2308 = @import("./webidl/interface/QuotaExceededError-3a01de3e02f8.zig");
const Definition2309 = @import("./html/interface/RadioNodeList-e3910257e483.zig");
const Definition2310 = @import("./dom/interface/Range-c8c72aa80795.zig");
const Definition2311 = @import("./json-ld-api/interface/RdfDataset-9164cff63c34.zig");
const Definition2312 = @import("./json-ld-api/interface/RdfGraph-b594b7906fdf.zig");
const Definition2313 = @import("./json-ld-api/interface/RdfLiteral-10752df1e1ac.zig");
const Definition2314 = @import("./json-ld-api/interface/RdfTriple-ad0b5c46de5e.zig");
const Definition2315 = @import("./streams/interface/ReadableByteStreamController-df6c5706e7a8.zig");
const Definition2316 = @import("./streams/interface/ReadableStream-cec38354e615.zig");
const Definition2317 = @import("./streams/interface/ReadableStreamBYOBReader-cec5d0a2eb7d.zig");
const Definition2318 = @import("./streams/interface/ReadableStreamBYOBRequest-b5b9f1c7dc34.zig");
const Definition2319 = @import("./streams/interface/ReadableStreamDefaultController-59c74dda3f55.zig");
const Definition2320 = @import("./streams/interface/ReadableStreamDefaultReader-3fbec41a41d1.zig");
const Definition2321 = @import("./dom-style/interface/Rect-057bdc94e708.zig");
const Definition2322 = @import("./orientation-sensor/interface/RelativeOrientationSensor-54467e323c50.zig");
const Definition2323 = @import("./json-ld-api/interface/RemoteDocument-4598fe7ee917.zig");
const Definition2324 = @import("./remote-playback/interface/RemotePlayback-8f07d0cc3e4a.zig");
const Definition2325 = @import("./reporting/interface/ReportingObserver-4b85de6ce1b0.zig");
const Definition2326 = @import("./fetch/interface/Request-729eea57f5d0.zig");
const Definition2327 = @import("./resize-observer/interface/ResizeObserver-0a854cafaa51.zig");
const Definition2328 = @import("./resize-observer/interface/ResizeObserverEntry-5527a3cf6e1f.zig");
const Definition2329 = @import("./resize-observer/interface/ResizeObserverSize-7cc96cfaae5c.zig");
const Definition2330 = @import("./fetch/interface/Response-53c9d1725b6c.zig");
const Definition2331 = @import("./element-capture/interface/RestrictionTarget-9e549c8eb02f.zig");
const Definition2332 = @import("./writing-assistance-apis/interface/Rewriter-0f6a01df065b.zig");
const Definition2333 = @import("./dom-style/interface/RGBColor-5002213be1f4.zig");
const Definition2334 = @import("./webrtc/interface/RTCCertificate-b59c4827a497.zig");
const Definition2335 = @import("./webrtc/interface/RTCDataChannel-dcf825eec7cc.zig");
const Definition2336 = @import("./webrtc/interface/RTCDataChannelEvent-29b85d1b2882.zig");
const Definition2337 = @import("./webrtc/interface/RTCDtlsTransport-b41a891c63a0.zig");
const Definition2338 = @import("./webrtc/interface/RTCDTMFSender-7f33ffc1440f.zig");
const Definition2339 = @import("./webrtc/interface/RTCDTMFToneChangeEvent-d5661b26eb84.zig");
const Definition2340 = @import("./webrtc-encoded-transform/interface/RTCEncodedAudioFrame-c6deea6d58fa.zig");
const Definition2341 = @import("./webrtc-encoded-transform/interface/RTCEncodedVideoFrame-1722e9d03d1c.zig");
const Definition2342 = @import("./webrtc/interface/RTCError-404fe519447f.zig");
const Definition2343 = @import("./webrtc/interface/RTCErrorEvent-9a7b3f587c04.zig");
const Definition2344 = @import("./webrtc/interface/RTCIceCandidate-c3262677104b.zig");
const Definition2345 = @import("./webrtc/interface/RTCIceCandidatePair-16db745ababc.zig");
const Definition2346 = @import("./webrtc-extensions/interface/RTCIceCandidatePairEvent-33ebedd9bcb9.zig");
const Definition2347 = @import("./webrtc/interface/RTCIceTransport-9affae1f7114.zig");
const Definition2348 = @import("./webrtc-identity/interface/RTCIdentityAssertion-bc2ad3ac8742.zig");
const Definition2349 = @import("./webrtc-identity/interface/RTCIdentityProviderGlobalScope-2bdaf2a06001.zig");
const Definition2350 = @import("./webrtc-identity/interface/RTCIdentityProviderRegistrar-d2da76dece36.zig");
const Definition2351 = @import("./webrtc/interface/RTCPeerConnection-c0cb71d5e4f3.zig");
const Definition2352 = @import("./webrtc/interface/RTCPeerConnectionIceErrorEvent-c10a29ef2eb5.zig");
const Definition2353 = @import("./webrtc/interface/RTCPeerConnectionIceEvent-b412ae093a15.zig");
const Definition2354 = @import("./webrtc/interface/RTCRtpReceiver-1a3c5a4b3804.zig");
const Definition2355 = @import("./webrtc-encoded-transform/interface/RTCRtpScriptTransform-abeda44b1031.zig");
const Definition2356 = @import("./webrtc-encoded-transform/interface/RTCRtpScriptTransformer-4a2b755f22af.zig");
const Definition2357 = @import("./webrtc/interface/RTCRtpSender-64420386878c.zig");
const Definition2358 = @import("./webrtc-encoded-transform/interface/RTCRtpSFrameDecryptor-28a1eaa0973f.zig");
const Definition2359 = @import("./webrtc-encoded-transform/interface/RTCRtpSFrameEncryptor-8ca60046efff.zig");
const Definition2360 = @import("./webrtc/interface/RTCRtpTransceiver-6989cab95437.zig");
const Definition2361 = @import("./webrtc/interface/RTCSctpTransport-5dcc04466aeb.zig");
const Definition2362 = @import("./webrtc/interface/RTCSessionDescription-f0260e4dfa2a.zig");
const Definition2363 = @import("./webrtc/interface/RTCStatsReport-aed05644af17.zig");
const Definition2364 = @import("./webrtc/interface/RTCTrackEvent-ca5e6f267f72.zig");
const Definition2365 = @import("./webrtc-encoded-transform/interface/RTCTransformEvent-8730d91af50c.zig");
const Definition2366 = @import("./html/interface/Sanitizer-109831d18126.zig");
const Definition2367 = @import("./scheduling-apis/interface/Scheduler-b1823f084586.zig");
const Definition2368 = @import("./is-input-pending/interface/Scheduling-015c53fa0922.zig");
const Definition2369 = @import("./cssom-view/interface/Screen-38bba150ef0c.zig");
const Definition2370 = @import("./window-management/interface/ScreenDetailed-9b8394ba49a1.zig");
const Definition2371 = @import("./window-management/interface/ScreenDetails-ed1c37c97ac2.zig");
const Definition2372 = @import("./screen-orientation/interface/ScreenOrientation-76af85d392a6.zig");
const Definition2373 = @import("./csp-next/interface/ScriptingPolicyReportBody-93a0a66f4737.zig");
const Definition2374 = @import("./webaudio/interface/ScriptProcessorNode-28f632f3f7ef.zig");
const Definition2375 = @import("./scroll-animations/interface/ScrollTimeline-6bb2fe8ae788.zig");
const Definition2376 = @import("./csp/interface/SecurityPolicyViolationEvent-e89f84b6878f.zig");
const Definition2377 = @import("./selection-api/interface/Selection-17f8f44a50b9.zig");
const Definition2378 = @import("./generic-sensor/interface/Sensor-a855799d14a3.zig");
const Definition2379 = @import("./generic-sensor/interface/SensorErrorEvent-5a7600c8e84f.zig");
const Definition2380 = @import("./web-animations-2/interface/SequenceEffect-9995c4b14d50.zig");
const Definition2381 = @import("./serial/interface/Serial-ace8302bc884.zig");
const Definition2382 = @import("./serial/interface/SerialPort-676adcffdc06.zig");
const Definition2383 = @import("./service-workers/interface/ServiceWorker-b045f0b5dc19.zig");
const Definition2384 = @import("./service-workers/interface/ServiceWorkerContainer-dcc5e6f210b2.zig");
const Definition2385 = @import("./service-workers/interface/ServiceWorkerGlobalScope-9ca7ff900322.zig");
const Definition2386 = @import("./service-workers/interface/ServiceWorkerRegistration-85f919a8076c.zig");
const Definition2387 = @import("./webrtc-encoded-transform/interface/SFrameDecryptorStream-0549506f6af0.zig");
const Definition2388 = @import("./webrtc-encoded-transform/interface/SFrameEncryptorStream-a3d55ddae639.zig");
const Definition2389 = @import("./webrtc-encoded-transform/interface/SFrameTransformErrorEvent-ca34e270cb02.zig");
const Definition2390 = @import("./svg/interface/ShadowAnimation-aae3611cf184.zig");
const Definition2391 = @import("./dom/interface/ShadowRoot-12f2d6af3e1a.zig");
const Definition2392 = @import("./html/interface/SharedWorker-7ac08f9aca31.zig");
const Definition2393 = @import("./html/interface/SharedWorkerGlobalScope-ff48d1d89681.zig");
const Definition2394 = @import("./web-smart-card/interface/SmartCardConnection-33fda31c618b.zig");
const Definition2395 = @import("./web-smart-card/interface/SmartCardContext-4f2ff73193d2.zig");
const Definition2396 = @import("./web-smart-card/interface/SmartCardError-d151abe75e15.zig");
const Definition2397 = @import("./web-smart-card/interface/SmartCardResourceManager-3feb9041628d.zig");
const Definition2398 = @import("./css-scroll-snap-2/interface/SnapEvent-b220c1075dd3.zig");
const Definition2399 = @import("./media-source/interface/SourceBuffer-ef02655ae5f8.zig");
const Definition2400 = @import("./media-source/interface/SourceBufferList-5c026ef8e29c.zig");
const Definition2401 = @import("./speech-api/interface/SpeechGrammar-1029b105ec28.zig");
const Definition2402 = @import("./speech-api/interface/SpeechGrammarList-3ecbf8c0612d.zig");
const Definition2403 = @import("./speech-api/interface/SpeechRecognition-767db9e19f0b.zig");
const Definition2404 = @import("./speech-api/interface/SpeechRecognitionAlternative-1c1ee861bc49.zig");
const Definition2405 = @import("./speech-api/interface/SpeechRecognitionErrorEvent-cab8eb8de91c.zig");
const Definition2406 = @import("./speech-api/interface/SpeechRecognitionEvent-66223b008e14.zig");
const Definition2407 = @import("./speech-api/interface/SpeechRecognitionPhrase-a438257ceb96.zig");
const Definition2408 = @import("./speech-api/interface/SpeechRecognitionResult-bf984301202b.zig");
const Definition2409 = @import("./speech-api/interface/SpeechRecognitionResultList-475ce7ba374b.zig");
const Definition2410 = @import("./speech-api/interface/SpeechSynthesis-6fd8552a7cf4.zig");
const Definition2411 = @import("./speech-api/interface/SpeechSynthesisErrorEvent-f9d2c0f36468.zig");
const Definition2412 = @import("./speech-api/interface/SpeechSynthesisEvent-df18ca7325b3.zig");
const Definition2413 = @import("./speech-api/interface/SpeechSynthesisUtterance-4e77f16cfd9e.zig");
const Definition2414 = @import("./speech-api/interface/SpeechSynthesisVoice-3bf5f567b427.zig");
const Definition2415 = @import("./dom/interface/StaticRange-5165a4940701.zig");
const Definition2416 = @import("./webaudio/interface/StereoPannerNode-e5c949717867.zig");
const Definition2417 = @import("./html/interface/Storage-bca3cabb8286.zig");
const Definition2418 = @import("./saa-non-cookie-storage/interface/StorageAccessHandle-d1e01d250ee8.zig");
const Definition2419 = @import("./storage-buckets/interface/StorageBucket-15aae82f015c.zig");
const Definition2420 = @import("./storage-buckets/interface/StorageBucketManager-988e713c33e6.zig");
const Definition2421 = @import("./html/interface/StorageEvent-5f1bf3b020f0.zig");
const Definition2422 = @import("./storage/interface/StorageManager-c89cbef26538.zig");
const Definition2423 = @import("./css-typed-om/interface/StylePropertyMap-94a352801b31.zig");
const Definition2424 = @import("./css-typed-om/interface/StylePropertyMapReadOnly-153c95b8867d.zig");
const Definition2425 = @import("./dom-style/interface/StyleSheet-5c2bc584541a.zig");
const Definition2426 = @import("./dom-style/interface/StyleSheetList-9d992368773b.zig");
const Definition2427 = @import("./html/interface/SubmitEvent-85903e803bb0.zig");
const Definition2428 = @import("./observable/interface/Subscriber-ffbeebf3af00.zig");
const Definition2429 = @import("./webcrypto/interface/SubtleCrypto-45b42d11bc88.zig");
const Definition2430 = @import("./writing-assistance-apis/interface/Summarizer-88225b1e4e7e.zig");
const Definition2431 = @import("./svg/interface/SVGAElement-c59e15013f79.zig");
const Definition2432 = @import("./svg/interface/SVGAngle-817e6da9b953.zig");
const Definition2433 = @import("./svg/interface/SVGAnimatedAngle-ea90dbd3e792.zig");
const Definition2434 = @import("./svg/interface/SVGAnimatedBoolean-18961a90ed7f.zig");
const Definition2435 = @import("./svg/interface/SVGAnimatedEnumeration-38d63ddd1ffe.zig");
const Definition2436 = @import("./svg/interface/SVGAnimatedInteger-029ae3e6cceb.zig");
const Definition2437 = @import("./svg/interface/SVGAnimatedLength-5f4a462d3b0d.zig");
const Definition2438 = @import("./svg/interface/SVGAnimatedLengthList-3a91c76c6d35.zig");
const Definition2439 = @import("./svg/interface/SVGAnimatedNumber-5771709f09c6.zig");
const Definition2440 = @import("./svg/interface/SVGAnimatedNumberList-fada092f0516.zig");
const Definition2441 = @import("./svg/interface/SVGAnimatedPreserveAspectRatio-712b1b422b8e.zig");
const Definition2442 = @import("./svg/interface/SVGAnimatedRect-069666d6df03.zig");
const Definition2443 = @import("./svg/interface/SVGAnimatedString-1919d3a499a7.zig");
const Definition2444 = @import("./svg/interface/SVGAnimatedTransformList-0a24888e8a33.zig");
const Definition2445 = @import("./svg-animations/interface/SVGAnimateElement-ac7283fc3c86.zig");
const Definition2446 = @import("./svg-animations/interface/SVGAnimateMotionElement-35315872651a.zig");
const Definition2447 = @import("./svg-animations/interface/SVGAnimateTransformElement-9ac2da3d0347.zig");
const Definition2448 = @import("./svg-animations/interface/SVGAnimationElement-e3514c1f5654.zig");
const Definition2449 = @import("./svg/interface/SVGCircleElement-41d96b7a0cad.zig");
const Definition2450 = @import("./css-masking/interface/SVGClipPathElement-7cb051e766a0.zig");
const Definition2451 = @import("./filter-effects/interface/SVGComponentTransferFunctionElement-d944a7be715c.zig");
const Definition2452 = @import("./svg/interface/SVGDefsElement-90ddd2294472.zig");
const Definition2453 = @import("./svg/interface/SVGDescElement-cc318f8b86a4.zig");
const Definition2454 = @import("./svg/interface/SVGElement-ba5a77f00a85.zig");
const Definition2455 = @import("./svg/interface/SVGEllipseElement-abadc5b10368.zig");
const Definition2456 = @import("./filter-effects/interface/SVGFEBlendElement-223c83198aef.zig");
const Definition2457 = @import("./filter-effects/interface/SVGFEColorMatrixElement-d49c9783a03d.zig");
const Definition2458 = @import("./filter-effects/interface/SVGFEComponentTransferElement-09c08bb7146c.zig");
const Definition2459 = @import("./filter-effects/interface/SVGFECompositeElement-44f8bf5bc3dd.zig");
const Definition2460 = @import("./filter-effects/interface/SVGFEConvolveMatrixElement-5936a297e7e4.zig");
const Definition2461 = @import("./filter-effects/interface/SVGFEDiffuseLightingElement-b50711124977.zig");
const Definition2462 = @import("./filter-effects/interface/SVGFEDisplacementMapElement-e7f102e34848.zig");
const Definition2463 = @import("./filter-effects/interface/SVGFEDistantLightElement-7d69099c8b99.zig");
const Definition2464 = @import("./filter-effects/interface/SVGFEDropShadowElement-dc7dfd7e3c40.zig");
const Definition2465 = @import("./filter-effects/interface/SVGFEFloodElement-0f88df4b9fe4.zig");
const Definition2466 = @import("./filter-effects/interface/SVGFEFuncAElement-4cf35acc086b.zig");
const Definition2467 = @import("./filter-effects/interface/SVGFEFuncBElement-18fdfecafd50.zig");
const Definition2468 = @import("./filter-effects/interface/SVGFEFuncGElement-4cbead06e37a.zig");
const Definition2469 = @import("./filter-effects/interface/SVGFEFuncRElement-f15e78f96af3.zig");
const Definition2470 = @import("./filter-effects/interface/SVGFEGaussianBlurElement-3ed257563150.zig");
const Definition2471 = @import("./filter-effects/interface/SVGFEImageElement-3d86048dddb5.zig");
const Definition2472 = @import("./filter-effects/interface/SVGFEMergeElement-cf0502d6aeed.zig");
const Definition2473 = @import("./filter-effects/interface/SVGFEMergeNodeElement-492279acc39e.zig");
const Definition2474 = @import("./filter-effects/interface/SVGFEMorphologyElement-49d513be05f8.zig");
const Definition2475 = @import("./filter-effects/interface/SVGFEOffsetElement-70dbb62ec803.zig");
const Definition2476 = @import("./filter-effects/interface/SVGFEPointLightElement-f26e6f44ef4d.zig");
const Definition2477 = @import("./filter-effects/interface/SVGFESpecularLightingElement-0b8c445081ab.zig");
const Definition2478 = @import("./filter-effects/interface/SVGFESpotLightElement-4089cde4a7cc.zig");
const Definition2479 = @import("./filter-effects/interface/SVGFETileElement-0c57275cb608.zig");
const Definition2480 = @import("./filter-effects/interface/SVGFETurbulenceElement-f4619b216d82.zig");
const Definition2481 = @import("./filter-effects/interface/SVGFilterElement-029880095181.zig");
const Definition2482 = @import("./svg/interface/SVGForeignObjectElement-a803673ddb63.zig");
const Definition2483 = @import("./svg/interface/SVGGElement-312f6a5dbd71.zig");
const Definition2484 = @import("./svg/interface/SVGGeometryElement-50e1351ed1d7.zig");
const Definition2485 = @import("./svg/interface/SVGGradientElement-208da6652a79.zig");
const Definition2486 = @import("./svg/interface/SVGGraphicsElement-eb485dcd190a.zig");
const Definition2487 = @import("./svg/interface/SVGImageElement-499d24a555ca.zig");
const Definition2488 = @import("./svg/interface/SVGLength-1ff8f82e313a.zig");
const Definition2489 = @import("./svg/interface/SVGLengthList-5932025bc397.zig");
const Definition2490 = @import("./svg/interface/SVGLinearGradientElement-33091ab33fd8.zig");
const Definition2491 = @import("./svg/interface/SVGLineElement-592d47404c65.zig");
const Definition2492 = @import("./svg/interface/SVGMarkerElement-d9e2bbf33819.zig");
const Definition2493 = @import("./css-masking/interface/SVGMaskElement-3bb9ec85cfba.zig");
const Definition2494 = @import("./svg/interface/SVGMetadataElement-91cdd737a19c.zig");
const Definition2495 = @import("./svg-animations/interface/SVGMPathElement-7baf0f39bec9.zig");
const Definition2496 = @import("./svg/interface/SVGNumber-116779e51871.zig");
const Definition2497 = @import("./svg/interface/SVGNumberList-9d50a2b66d24.zig");
const Definition2498 = @import("./svg/interface/SVGPathElement-c4dd1aba9c65.zig");
const Definition2499 = @import("./svg-paths/interface/SVGPathSegment-2d8243c42259.zig");
const Definition2500 = @import("./svg/interface/SVGPatternElement-d81e0d0fcdc2.zig");
const Definition2501 = @import("./svg/interface/SVGPointList-62ebc65185c4.zig");
const Definition2502 = @import("./svg/interface/SVGPolygonElement-abe849c204e4.zig");
const Definition2503 = @import("./svg/interface/SVGPolylineElement-14503a5e1831.zig");
const Definition2504 = @import("./svg/interface/SVGPreserveAspectRatio-2e26d47572cb.zig");
const Definition2505 = @import("./svg/interface/SVGRadialGradientElement-e2a97584be9e.zig");
const Definition2506 = @import("./svg/interface/SVGRectElement-364f7698b275.zig");
const Definition2507 = @import("./svg/interface/SVGScriptElement-37af1baf04bd.zig");
const Definition2508 = @import("./svg-animations/interface/SVGSetElement-a88202f3b923.zig");
const Definition2509 = @import("./svg/interface/SVGStopElement-43fe10f34f2f.zig");
const Definition2510 = @import("./svg/interface/SVGStringList-d5dede827e08.zig");
const Definition2511 = @import("./svg/interface/SVGStyleElement-a30f0dd7aad8.zig");
const Definition2512 = @import("./svg/interface/SVGSVGElement-a17f5e66e10b.zig");
const Definition2513 = @import("./svg/interface/SVGSwitchElement-b9196634c954.zig");
const Definition2514 = @import("./svg/interface/SVGSymbolElement-8cd19839337a.zig");
const Definition2515 = @import("./svg/interface/SVGTextContentElement-745ae1a837aa.zig");
const Definition2516 = @import("./svg/interface/SVGTextElement-a866b5ba8c7e.zig");
const Definition2517 = @import("./svg/interface/SVGTextPathElement-b7d1d7d1f538.zig");
const Definition2518 = @import("./svg/interface/SVGTextPositioningElement-c251b2bef4d5.zig");
const Definition2519 = @import("./svg/interface/SVGTitleElement-2fb69e4cff8c.zig");
const Definition2520 = @import("./svg/interface/SVGTransform-e9e546b68a00.zig");
const Definition2521 = @import("./svg/interface/SVGTransformList-e81ab52bcdd0.zig");
const Definition2522 = @import("./svg/interface/SVGTSpanElement-a782dbcdb0f3.zig");
const Definition2523 = @import("./svg/interface/SVGUnitTypes-0a87fd989074.zig");
const Definition2524 = @import("./svg/interface/SVGUseElement-a819a9098c79.zig");
const Definition2525 = @import("./svg/interface/SVGViewElement-cca1816e143e.zig");
const Definition2526 = @import("./background-sync/interface/SyncEvent-dc6595bb6eec.zig");
const Definition2527 = @import("./background-sync/interface/SyncManager-dc37e7cecb25.zig");
const Definition2528 = @import("./wasm-js-api/interface/Table-03bd4fbe3e08.zig");
const Definition2529 = @import("./wasm-js-api/interface/Tag-003b3757df9f.zig");
const Definition2530 = @import("./longtasks/interface/TaskAttributionTiming-274030235eda.zig");
const Definition2531 = @import("./scheduling-apis/interface/TaskController-abdb00974d6b.zig");
const Definition2532 = @import("./scheduling-apis/interface/TaskPriorityChangeEvent-57bd2356c0d5.zig");
const Definition2533 = @import("./scheduling-apis/interface/TaskSignal-56d3823f5749.zig");
const Definition2534 = @import("./direct-sockets/interface/TCPServerSocket-eb68923b2ab5.zig");
const Definition2535 = @import("./direct-sockets/interface/TCPSocket-efec633659f7.zig");
const Definition2536 = @import("./dom/interface/Text-25ff25b82273.zig");
const Definition2537 = @import("./encoding/interface/TextDecoder-7f08b7a0db31.zig");
const Definition2538 = @import("./encoding/interface/TextDecoderStream-3b3f3b45e4f7.zig");
const Definition2539 = @import("./text-detection-api/interface/TextDetector-2e4de3cab16b.zig");
const Definition2540 = @import("./encoding/interface/TextEncoder-9f57c4acbbf0.zig");
const Definition2541 = @import("./encoding/interface/TextEncoderStream-c35530451094.zig");
const Definition2542 = @import("./uievents/interface/TextEvent-0b40379aaffb.zig");
const Definition2543 = @import("./edit-context/interface/TextFormat-e588290aa377.zig");
const Definition2544 = @import("./edit-context/interface/TextFormatUpdateEvent-1aa15fe72e46.zig");
const Definition2545 = @import("./html/interface/TextMetrics-93e2c2ac9702.zig");
const Definition2546 = @import("./html/interface/TextTrack-5799a89a57d7.zig");
const Definition2547 = @import("./html/interface/TextTrackCue-047a41e5529d.zig");
const Definition2548 = @import("./html/interface/TextTrackCueList-ec942ee1fc5c.zig");
const Definition2549 = @import("./html/interface/TextTrackList-8fd738d2c03e.zig");
const Definition2550 = @import("./edit-context/interface/TextUpdateEvent-d5c416d7aa82.zig");
const Definition2551 = @import("./svg-animations/interface/TimeEvent-460c12898eff.zig");
const Definition2552 = @import("./html/interface/TimeRanges-365d93b069a3.zig");
const Definition2553 = @import("./html/interface/ToggleEvent-b33ae171f50c.zig");
const Definition2554 = @import("./webmcp/interface/Tool-7e7cf608cf88.zig");
const Definition2555 = @import("./webmcp/interface/ToolActivatedEvent-88b322cf7851.zig");
const Definition2556 = @import("./webmcp/interface/ToolCancelEvent-3c55d96175cb.zig");
const Definition2557 = @import("./touch-events/interface/Touch-2d8e00dea6bb.zig");
const Definition2558 = @import("./touch-events/interface/TouchEvent-bafc40245791.zig");
const Definition2559 = @import("./touch-events/interface/TouchList-2efcc2096d23.zig");
const Definition2560 = @import("./html/interface/TrackEvent-22a176771aba.zig");
const Definition2561 = @import("./streams/interface/TransformStream-59e3072cf387.zig");
const Definition2562 = @import("./streams/interface/TransformStreamDefaultController-fd0f2d807633.zig");
const Definition2563 = @import("./css-transitions/interface/TransitionEvent-658ea6abe1fb.zig");
const Definition2564 = @import("./translation-api/interface/Translator-b83cf10a9c39.zig");
const Definition2565 = @import("./dom/interface/TreeWalker-8b1002939246.zig");
const Definition2566 = @import("./trusted-types/interface/TrustedHTML-8e2a629f8262.zig");
const Definition2567 = @import("./trusted-types/interface/TrustedHTMLParserOptions-777bcaf2ab14.zig");
const Definition2568 = @import("./trusted-types/interface/TrustedScript-3a6ccc42fbc7.zig");
const Definition2569 = @import("./trusted-types/interface/TrustedScriptURL-74fb2bf4cb45.zig");
const Definition2570 = @import("./trusted-types/interface/TrustedTypePolicy-5bca49f097b1.zig");
const Definition2571 = @import("./trusted-types/interface/TrustedTypePolicyFactory-8e6e5d41ebb4.zig");
const Definition2572 = @import("./direct-sockets/interface/UDPSocket-0745590d717a.zig");
const Definition2573 = @import("./uievents/interface/UIEvent-8ee49daf261d.zig");
const Definition2574 = @import("./magnetometer/interface/UncalibratedMagnetometer-4115f4574434.zig");
const Definition2575 = @import("./url/interface/URL-e7c9a323f56d.zig");
const Definition2576 = @import("./urlpattern/interface/URLPattern-f32574bd55d2.zig");
const Definition2577 = @import("./url/interface/URLSearchParams-e17bcf6e0d3a.zig");
const Definition2578 = @import("./usb/interface/USB-a9f857ca5670.zig");
const Definition2579 = @import("./usb/interface/USBAlternateInterface-360c18de562f.zig");
const Definition2580 = @import("./usb/interface/USBConfiguration-d98bf6baf289.zig");
const Definition2581 = @import("./usb/interface/USBConnectionEvent-c7bcd0a88068.zig");
const Definition2582 = @import("./usb/interface/USBDevice-59abfb80cd88.zig");
const Definition2583 = @import("./usb/interface/USBEndpoint-0c3220d82e11.zig");
const Definition2584 = @import("./usb/interface/USBInterface-d530be1cb3c2.zig");
const Definition2585 = @import("./usb/interface/USBInTransferResult-ef71f73c4c2d.zig");
const Definition2586 = @import("./usb/interface/USBIsochronousInTransferPacket-305df8d24d45.zig");
const Definition2587 = @import("./usb/interface/USBIsochronousInTransferResult-650d46dfc89b.zig");
const Definition2588 = @import("./usb/interface/USBIsochronousOutTransferPacket-baf189d80d6b.zig");
const Definition2589 = @import("./usb/interface/USBIsochronousOutTransferResult-37cb1283e021.zig");
const Definition2590 = @import("./usb/interface/USBOutTransferResult-05368566bc15.zig");
const Definition2591 = @import("./usb/interface/USBPermissionResult-dfa0425f316d.zig");
const Definition2592 = @import("./html/interface/UserActivation-5230f1d04cac.zig");
const Definition2593 = @import("./html/interface/ValidityState-e0efb8f1e230.zig");
const Definition2594 = @import("./bluetooth/interface/ValueEvent-9612fdbf0c36.zig");
const Definition2595 = @import("./webcodecs/interface/VideoColorSpace-b6b3fe90198c.zig");
const Definition2596 = @import("./webcodecs/interface/VideoDecoder-02e6d2882be8.zig");
const Definition2597 = @import("./webcodecs/interface/VideoEncoder-acce89c316b9.zig");
const Definition2598 = @import("./webcodecs/interface/VideoFrame-00121f4cd2ec.zig");
const Definition2599 = @import("./media-playback-quality/interface/VideoPlaybackQuality-59d61b498a2f.zig");
const Definition2600 = @import("./html/interface/VideoTrack-0934a6e283b1.zig");
const Definition2601 = @import("./mediacapture-transform/interface/VideoTrackGenerator-397fac0563da.zig");
const Definition2602 = @import("./html/interface/VideoTrackList-ba79423fa4bb.zig");
const Definition2603 = @import("./dom-style/interface/ViewCSS-fa938f666dc6.zig");
const Definition2604 = @import("./css-viewport/interface/Viewport-59610990aa28.zig");
const Definition2605 = @import("./scroll-animations/interface/ViewTimeline-a18e66f5d6ce.zig");
const Definition2606 = @import("./css-view-transitions/interface/ViewTransition-eee86a530817.zig");
const Definition2607 = @import("./css-view-transitions/interface/ViewTransitionTypeSet-66a03949ddcb.zig");
const Definition2608 = @import("./virtual-keyboard/interface/VirtualKeyboard-2611c2d14e60.zig");
const Definition2609 = @import("./html/interface/VisibilityStateEntry-f283dace0a7d.zig");
const Definition2610 = @import("./cssom-view/interface/VisualViewport-65e5b285d54b.zig");
const Definition2611 = @import("./webvtt/interface/VTTCue-8675313fcc66.zig");
const Definition2612 = @import("./webvtt/interface/VTTRegion-7611d88668bc.zig");
const Definition2613 = @import("./screen-wake-lock/interface/WakeLock-09ea819ff4fd.zig");
const Definition2614 = @import("./screen-wake-lock/interface/WakeLockSentinel-629a4bbbc5b7.zig");
const Definition2615 = @import("./webaudio/interface/WaveShaperNode-2df8f38bff60.zig");
const Definition2616 = @import("./webgl_blend_equation_advanced_coherent/interface/WEBGL_blend_equation_advanced_coherent-41a50266b0a4.zig");
const Definition2617 = @import("./webgl_blend_func_extended/interface/WEBGL_blend_func_extended-3e4e4a4a4307.zig");
const Definition2618 = @import("./webgl_clip_cull_distance/interface/WEBGL_clip_cull_distance-375d8041cad9.zig");
const Definition2619 = @import("./webgl_color_buffer_float/interface/WEBGL_color_buffer_float-0df370918980.zig");
const Definition2620 = @import("./webgl_compressed_texture_astc/interface/WEBGL_compressed_texture_astc-ed39580cb7ec.zig");
const Definition2621 = @import("./webgl_compressed_texture_etc/interface/WEBGL_compressed_texture_etc-4c669c329288.zig");
const Definition2622 = @import("./webgl_compressed_texture_etc1/interface/WEBGL_compressed_texture_etc1-6287789c142a.zig");
const Definition2623 = @import("./webgl_compressed_texture_pvrtc/interface/WEBGL_compressed_texture_pvrtc-7be1d0beec46.zig");
const Definition2624 = @import("./webgl_compressed_texture_s3tc/interface/WEBGL_compressed_texture_s3tc-cbfcb5ddea5c.zig");
const Definition2625 = @import("./webgl_compressed_texture_s3tc_srgb/interface/WEBGL_compressed_texture_s3tc_srgb-cf2a29340b31.zig");
const Definition2626 = @import("./webgl_debug_renderer_info/interface/WEBGL_debug_renderer_info-715180229250.zig");
const Definition2627 = @import("./webgl_debug_shaders/interface/WEBGL_debug_shaders-1d23614b471c.zig");
const Definition2628 = @import("./webgl_depth_texture/interface/WEBGL_depth_texture-ad0632d017c1.zig");
const Definition2629 = @import("./webgl_draw_buffers/interface/WEBGL_draw_buffers-d1a6718d7291.zig");
const Definition2630 = @import("./webgl_draw_instanced_base_vertex_base_instance/interface/WEBGL_draw_instanced_base_vertex_base_instance-2a04a21094aa.zig");
const Definition2631 = @import("./webgl_lose_context/interface/WEBGL_lose_context-9dd9013a1ba4.zig");
const Definition2632 = @import("./webgl_multi_draw/interface/WEBGL_multi_draw-f9c7d11ccff3.zig");
const Definition2633 = @import("./webgl_multi_draw_instanced_base_vertex_base_instance/interface/WEBGL_multi_draw_instanced_base_vertex_base_instance-0468c01b0383.zig");
const Definition2634 = @import("./webgl_polygon_mode/interface/WEBGL_polygon_mode-1f157d8eec7b.zig");
const Definition2635 = @import("./webgl_provoking_vertex/interface/WEBGL_provoking_vertex-132d54bf8016.zig");
const Definition2636 = @import("./webgl_render_shared_exponent/interface/WEBGL_render_shared_exponent-25563c338f01.zig");
const Definition2637 = @import("./webgl_shader_pixel_local_storage/interface/WEBGL_shader_pixel_local_storage-8bbf8230e61d.zig");
const Definition2638 = @import("./webgl_stencil_texturing/interface/WEBGL_stencil_texturing-8e2198d64e60.zig");
const Definition2639 = @import("./webgl2/interface/WebGL2RenderingContext-7af1fb2c80a3.zig");
const Definition2640 = @import("./webgl1/interface/WebGLActiveInfo-d86003f40d42.zig");
const Definition2641 = @import("./webgl1/interface/WebGLBuffer-f147bcb89bc0.zig");
const Definition2642 = @import("./webgl1/interface/WebGLContextEvent-66e73712aefc.zig");
const Definition2643 = @import("./webgl1/interface/WebGLFramebuffer-0b53957279a3.zig");
const Definition2644 = @import("./webgl1/interface/WebGLObject-be490ff23dfb.zig");
const Definition2645 = @import("./webgl1/interface/WebGLProgram-feef2da7e07c.zig");
const Definition2646 = @import("./webgl2/interface/WebGLQuery-a5b30d79cd27.zig");
const Definition2647 = @import("./webgl1/interface/WebGLRenderbuffer-f5ae2b132cf6.zig");
const Definition2648 = @import("./webgl1/interface/WebGLRenderingContext-051b913e9a35.zig");
const Definition2649 = @import("./webgl2/interface/WebGLSampler-400085c65221.zig");
const Definition2650 = @import("./webgl1/interface/WebGLShader-618f4509e016.zig");
const Definition2651 = @import("./webgl1/interface/WebGLShaderPrecisionFormat-8ce81a86ed11.zig");
const Definition2652 = @import("./webgl2/interface/WebGLSync-d888c0de0e2b.zig");
const Definition2653 = @import("./webgl1/interface/WebGLTexture-40e689bfe3da.zig");
const Definition2654 = @import("./ext_disjoint_timer_query/interface/WebGLTimerQueryEXT-c9c3c3e8cff6.zig");
const Definition2655 = @import("./webgl2/interface/WebGLTransformFeedback-d4e8c97b47e1.zig");
const Definition2656 = @import("./webgl1/interface/WebGLUniformLocation-f25b1333b0da.zig");
const Definition2657 = @import("./webgl2/interface/WebGLVertexArrayObject-e419b56f07c8.zig");
const Definition2658 = @import("./oes_vertex_array_object/interface/WebGLVertexArrayObjectOES-9cd8a0835389.zig");
const Definition2659 = @import("./websockets/interface/WebSocket-82eb92bba638.zig");
const Definition2660 = @import("./webtransport/interface/WebTransport-66f94fe6fedd.zig");
const Definition2661 = @import("./webtransport/interface/WebTransportBidirectionalStream-dd9e7b9ce489.zig");
const Definition2662 = @import("./webtransport/interface/WebTransportDatagramDuplexStream-42c0d1b91dad.zig");
const Definition2663 = @import("./webtransport/interface/WebTransportDatagramsWritable-9e71fae8a1a8.zig");
const Definition2664 = @import("./webtransport/interface/WebTransportError-77e5d566c8ee.zig");
const Definition2665 = @import("./webtransport/interface/WebTransportReceiveStream-3788c3ccd8f8.zig");
const Definition2666 = @import("./webtransport/interface/WebTransportSendGroup-2e2687c2441b.zig");
const Definition2667 = @import("./webtransport/interface/WebTransportSendStream-de23f21510d0.zig");
const Definition2668 = @import("./webtransport/interface/WebTransportWriter-7f879d435276.zig");
const Definition2669 = @import("./webgpu/interface/WGSLLanguageFeatures-9ca4a257bf8f.zig");
const Definition2670 = @import("./pointerevents/interface/WheelEvent-39209f06ff3b.zig");
const Definition2671 = @import("./html/interface/Window-6cea81c3c47a.zig");
const Definition2672 = @import("./service-workers/interface/WindowClient-44e5efad3be1.zig");
const Definition2673 = @import("./window-controls-overlay/interface/WindowControlsOverlay-f54acd66fcfe.zig");
const Definition2674 = @import("./window-controls-overlay/interface/WindowControlsOverlayGeometryChangeEvent-9343ccba8b4f.zig");
const Definition2675 = @import("./html/interface/Worker-05f39c64e33b.zig");
const Definition2676 = @import("./html/interface/WorkerGlobalScope-573bdd665578.zig");
const Definition2677 = @import("./html/interface/WorkerLocation-0d35771c1d47.zig");
const Definition2678 = @import("./html/interface/WorkerNavigator-ec544757a769.zig");
const Definition2679 = @import("./html/interface/Worklet-bdfdd6c7762b.zig");
const Definition2680 = @import("./css-animation-worklet/interface/WorkletAnimation-93b3ee83fb95.zig");
const Definition2681 = @import("./css-animation-worklet/interface/WorkletAnimationEffect-a5cb8a06c1c2.zig");
const Definition2682 = @import("./html/interface/WorkletGlobalScope-c1214dda6f42.zig");
const Definition2683 = @import("./css-animation-worklet/interface/WorkletGroupEffect-a0e99923a39d.zig");
const Definition2684 = @import("./hr-time/interface/WorkletPerformance-d33eb350bcf2.zig");
const Definition2685 = @import("./streams/interface/WritableStream-69c01f6bcd24.zig");
const Definition2686 = @import("./streams/interface/WritableStreamDefaultController-7afcd7457c08.zig");
const Definition2687 = @import("./streams/interface/WritableStreamDefaultWriter-18122ed547c3.zig");
const Definition2688 = @import("./writing-assistance-apis/interface/Writer-85bfe54d5278.zig");
const Definition2689 = @import("./dom/interface/XMLDocument-16985eae04ec.zig");
const Definition2690 = @import("./xhr/interface/XMLHttpRequest-3d4189a74a8e.zig");
const Definition2691 = @import("./xhr/interface/XMLHttpRequestEventTarget-615952b80aa4.zig");
const Definition2692 = @import("./xhr/interface/XMLHttpRequestUpload-1745bc7836d9.zig");
const Definition2693 = @import("./html/interface/XMLSerializer-76cd72206aa2.zig");
const Definition2694 = @import("./dom/interface/XPathEvaluator-ba7005a2390d.zig");
const Definition2695 = @import("./dom/interface/XPathExpression-7b5784d070d3.zig");
const Definition2696 = @import("./dom/interface/XPathResult-45c94cefc371.zig");
const Definition2697 = @import("./anchors/interface/XRAnchor-5fe1e52015b6.zig");
const Definition2698 = @import("./anchors/interface/XRAnchorSet-9e88a93bec2f.zig");
const Definition2699 = @import("./body-tracking/interface/XRBody-1f7c520fe2e6.zig");
const Definition2700 = @import("./body-tracking/interface/XRBodySpace-37c82185245a.zig");
const Definition2701 = @import("./webxr/interface/XRBoundedReferenceSpace-cdc6bf8a6ef0.zig");
const Definition2702 = @import("./raw-camera-access/interface/XRCamera-311c93c74fb4.zig");
const Definition2703 = @import("./webxrlayers/interface/XRCompositionLayer-b9dd8f632d8a.zig");
const Definition2704 = @import("./webxr-depth-sensing/interface/XRCPUDepthInformation-a2ef43a39e0a.zig");
const Definition2705 = @import("./webxrlayers/interface/XRCubeLayer-99182d3f4c3e.zig");
const Definition2706 = @import("./webxrlayers/interface/XRCylinderLayer-5a2e814063a1.zig");
const Definition2707 = @import("./webxr-depth-sensing/interface/XRDepthInformation-896b33ab72b8.zig");
const Definition2708 = @import("./webxrlayers/interface/XREquirectLayer-a4462ca26921.zig");
const Definition2709 = @import("./webxrlayers/interface/XRFisheyeLayer-9ed74b8235f6.zig");
const Definition2710 = @import("./webxr/interface/XRFrame-ddb91335bec6.zig");
const Definition2711 = @import("./webxr-webgpu-binding/interface/XRGPUBinding-829753ad459e.zig");
const Definition2712 = @import("./webxr-depth-sensing/interface/XRGPUDepthInformation-687a5ff57e1d.zig");
const Definition2713 = @import("./webxr-webgpu-binding/interface/XRGPUSubImage-82985bd34c97.zig");
const Definition2714 = @import("./webxr-hand-input/interface/XRHand-79d4adee2d4c.zig");
const Definition2715 = @import("./webxr-hit-test/interface/XRHitTestResult-4829d701845f.zig");
const Definition2716 = @import("./webxr-hit-test/interface/XRHitTestSource-0634e1041c9e.zig");
const Definition2717 = @import("./webxr/interface/XRInputSource-c06722d2823b.zig");
const Definition2718 = @import("./webxr/interface/XRInputSourceArray-53cada26b5e4.zig");
const Definition2719 = @import("./webxr/interface/XRInputSourceEvent-8608c52af1c9.zig");
const Definition2720 = @import("./webxr/interface/XRInputSourcesChangeEvent-2c597f7951ef.zig");
const Definition2721 = @import("./webxr-hand-input/interface/XRJointPose-07d801d24a75.zig");
const Definition2722 = @import("./webxr-hand-input/interface/XRJointSpace-c8f64c5e370b.zig");
const Definition2723 = @import("./webxr/interface/XRLayer-e4d0d63d94ff.zig");
const Definition2724 = @import("./webxrlayers/interface/XRLayerEvent-2da168631019.zig");
const Definition2725 = @import("./webxr-lighting-estimation/interface/XRLightEstimate-e31d6b59b05d.zig");
const Definition2726 = @import("./webxr-lighting-estimation/interface/XRLightProbe-9c996fb00a3a.zig");
const Definition2727 = @import("./webxrlayers/interface/XRMediaBinding-d163d1d28739.zig");
const Definition2728 = @import("./real-world-meshing/interface/XRMesh-a4d0fe4c5a32.zig");
const Definition2729 = @import("./real-world-meshing/interface/XRMeshSet-8df5e684ccf9.zig");
const Definition2730 = @import("./webxr/interface/XRPermissionStatus-69579fac8204.zig");
const Definition2731 = @import("./webxr-plane-detection/interface/XRPlane-4648e8492d4a.zig");
const Definition2732 = @import("./webxr-plane-detection/interface/XRPlaneSet-bcf79b2c4dfe.zig");
const Definition2733 = @import("./webxr/interface/XRPose-b9e25003306b.zig");
const Definition2734 = @import("./webxrlayers/interface/XRProjectionLayer-a76091800dc5.zig");
const Definition2735 = @import("./webxrlayers/interface/XRQuadLayer-3379410bebac.zig");
const Definition2736 = @import("./webxr-hit-test/interface/XRRay-31dac48ce93f.zig");
const Definition2737 = @import("./webxr/interface/XRReferenceSpace-4dd0de635f3b.zig");
const Definition2738 = @import("./webxr/interface/XRReferenceSpaceEvent-60c17fdd8fdb.zig");
const Definition2739 = @import("./webxr/interface/XRRenderState-3c68fb7130eb.zig");
const Definition2740 = @import("./webxr/interface/XRRigidTransform-78643e8768a0.zig");
const Definition2741 = @import("./webxr/interface/XRSession-63ebc4635efe.zig");
const Definition2742 = @import("./webxr/interface/XRSessionEvent-9382d0a7d290.zig");
const Definition2743 = @import("./webxr/interface/XRSpace-88a215e2ed1a.zig");
const Definition2744 = @import("./webxrlayers/interface/XRSubImage-7e2ac79b2eba.zig");
const Definition2745 = @import("./webxr/interface/XRSystem-fdd1a6e649e6.zig");
const Definition2746 = @import("./webxr-hit-test/interface/XRTransientInputHitTestResult-d26f1ae8113e.zig");
const Definition2747 = @import("./webxr-hit-test/interface/XRTransientInputHitTestSource-0692d3126336.zig");
const Definition2748 = @import("./webxr/interface/XRView-6de6ed06377b.zig");
const Definition2749 = @import("./webxr/interface/XRViewerPose-c20dfd439d38.zig");
const Definition2750 = @import("./webxr/interface/XRViewport-a01d3332084f.zig");
const Definition2751 = @import("./webxr/interface/XRVisibilityMaskChangeEvent-b7a53340dc7b.zig");
const Definition2752 = @import("./webxrlayers/interface/XRWebGLBinding-205c4f4b9b42.zig");
const Definition2753 = @import("./webxr-depth-sensing/interface/XRWebGLDepthInformation-5e36618629aa.zig");
const Definition2754 = @import("./webxr/interface/XRWebGLLayer-66f1c2c226b8.zig");
const Definition2755 = @import("./webxrlayers/interface/XRWebGLSubImage-7ffb5ab09caf.zig");
const Definition2756 = @import("./dom/interface/XSLTProcessor-accd8c1e0779.zig");
const Definition2757 = @import("./console/namespace/console-8686e5c563a7.zig");
const Definition2758 = @import("./cssom/namespace/CSS-d3d654e12426.zig");
const Definition2759 = @import("./webgpu/namespace/GPUBufferUsage-bef1ce36247a.zig");
const Definition2760 = @import("./webgpu/namespace/GPUColorWrite-47ecea9c5f95.zig");
const Definition2761 = @import("./webgpu/namespace/GPUMapMode-2fe159a7c44c.zig");
const Definition2762 = @import("./webgpu/namespace/GPUShaderStage-d7e1c8faffd6.zig");
const Definition2763 = @import("./webgpu/namespace/GPUTextureUsage-ee65a0393fc5.zig");
const Definition2764 = @import("./testutils/namespace/TestUtils-e3c30e5dd639.zig");
const Definition2765 = @import("./wasm-js-api/namespace/WebAssembly-03ac99481e11.zig");
const Definition2766 = @import("./wasm-js-api/typedef/AddressValue-77f0748c8531.zig");
const Definition2767 = @import("./webcrypto/typedef/AlgorithmIdentifier-62a92c2ab850.zig");
const Definition2768 = @import("./webidl/typedef/AllowSharedBufferSource-29d83da34981.zig");
const Definition2769 = @import("./webidl/typedef/ArrayBufferView-1571534cc913.zig");
const Definition2770 = @import("./webauthn/typedef/Base64URLString-78956b08fd89.zig");
const Definition2771 = @import("./webcrypto/typedef/BigInteger-27c10a511c39.zig");
const Definition2772 = @import("./fileapi/typedef/BlobPart-467b835c06c6.zig");
const Definition2773 = @import("./bluetooth/typedef/BluetoothCharacteristicUUID-248d2df7909f.zig");
const Definition2774 = @import("./bluetooth/typedef/BluetoothDescriptorUUID-0b663b81f48e.zig");
const Definition2775 = @import("./bluetooth/typedef/BluetoothServiceUUID-64bff29b0e8e.zig");
const Definition2776 = @import("./fetch/typedef/BodyInit-cd268b78af2e.zig");
const Definition2777 = @import("./webidl/typedef/BufferSource-957802e9e7d8.zig");
const Definition2778 = @import("./html/typedef/CanvasImageSource-17bfa1ff7118.zig");
const Definition2779 = @import("./clipboard-apis/typedef/ClipboardItemData-289801b10d7d.zig");
const Definition2780 = @import("./clipboard-apis/typedef/ClipboardItems-ce275d78fac6.zig");
const Definition2781 = @import("./mediacapture-streams/typedef/ConstrainBoolean-b1d8d8d33adb.zig");
const Definition2782 = @import("./mediacapture-streams/typedef/ConstrainBooleanOrDOMString-abf56df59c82.zig");
const Definition2783 = @import("./mediacapture-streams/typedef/ConstrainDOMString-fd6e3a37cdf8.zig");
const Definition2784 = @import("./mediacapture-streams/typedef/ConstrainDouble-3448c6c69391.zig");
const Definition2785 = @import("./image-capture/typedef/ConstrainPoint2D-39eed68ea170.zig");
const Definition2786 = @import("./mediacapture-streams/typedef/ConstrainULong-97e69107bdc4.zig");
const Definition2787 = @import("./cookiestore/typedef/CookieList-f31cd0704595.zig");
const Definition2788 = @import("./webauthn/typedef/COSEAlgorithmIdentifier-49861bcb6802.zig");
const Definition2789 = @import("./webrtc-encoded-transform/typedef/CryptoKeyID-45c04f2d0dc8.zig");
const Definition2790 = @import("./css-typed-om/typedef/CSSColorAngle-af47f41bbcd3.zig");
const Definition2791 = @import("./css-typed-om/typedef/CSSColorNumber-23726034f197.zig");
const Definition2792 = @import("./css-typed-om/typedef/CSSColorPercent-de366a401559.zig");
const Definition2793 = @import("./css-typed-om/typedef/CSSColorRGBComp-accc71a2e5fa.zig");
const Definition2794 = @import("./css-typed-om/typedef/CSSKeywordish-5fe8bdd70788.zig");
const Definition2795 = @import("./css-typed-om/typedef/CSSNumberish-81cc559c2db0.zig");
const Definition2796 = @import("./css-typed-om/typedef/CSSPerspectiveValue-fbe04c3ca8ab.zig");
const Definition2797 = @import("./css-parser-api/typedef/CSSStringSource-17a562d94725.zig");
const Definition2798 = @import("./css-parser-api/typedef/CSSToken-1534a792c22c.zig");
const Definition2799 = @import("./css-typed-om/typedef/CSSUnparsedSegment-f4642934db9d.zig");
const Definition2800 = @import("./mediaqueries-5/typedef/CustomMediaQuery-631375e6f10f.zig");
const Definition2801 = @import("./digital-credentials/typedef/DigitalCredentialProtocol-7589aecf858d.zig");
const Definition2802 = @import("./hr-time/typedef/DOMHighResTimeStamp-5e80d232bb2b.zig");
const Definition2803 = @import("./dom-style/typedef/DOMImplementation-dab72ccd0dc0.zig");
const Definition2804 = @import("./dom-style/typedef/Element-45604e0b266b.zig");
const Definition2805 = @import("./hr-time/typedef/EpochTimeStamp-d27fd3d456cf.zig");
const Definition2806 = @import("./html/typedef/EventHandler-4b68ad6854c6.zig");
const Definition2807 = @import("./fs/typedef/FileSystemWriteChunkType-7e5a1fc852bb.zig");
const Definition2808 = @import("./webgl1/typedef/Float32List-40e626a980f9.zig");
const Definition2809 = @import("./xhr/typedef/FormDataEntryValue-ebda0b5ebdd8.zig");
const Definition2810 = @import("./cssom-view/typedef/GeometryNode-61928d64478b.zig");
const Definition2811 = @import("./webgl1/typedef/GLbitfield-7ff99a85cb24.zig");
const Definition2812 = @import("./webgl1/typedef/GLboolean-e68c269c858e.zig");
const Definition2813 = @import("./webgl1/typedef/GLbyte-2d092827323c.zig");
const Definition2814 = @import("./webgl1/typedef/GLclampf-a499442c503c.zig");
const Definition2815 = @import("./webgl1/typedef/GLenum-034defed6268.zig");
const Definition2816 = @import("./webgl1/typedef/GLfloat-5a358cbacc12.zig");
const Definition2817 = @import("./webgl1/typedef/GLint-c17e31f29dd7.zig");
const Definition2818 = @import("./webgl2/typedef/GLint64-77f782d038de.zig");
const Definition2819 = @import("./webgl1/typedef/GLintptr-b836c877dff8.zig");
const Definition2820 = @import("./webgl1/typedef/GLshort-32d4353e1f68.zig");
const Definition2821 = @import("./webgl1/typedef/GLsizei-02c2697c2cf1.zig");
const Definition2822 = @import("./webgl1/typedef/GLsizeiptr-a081f48ac8b2.zig");
const Definition2823 = @import("./webgl1/typedef/GLubyte-e5915e4b19ae.zig");
const Definition2824 = @import("./webgl1/typedef/GLuint-5580844fccb4.zig");
const Definition2825 = @import("./webgl2/typedef/GLuint64-ffb08631836b.zig");
const Definition2826 = @import("./ext_disjoint_timer_query/typedef/GLuint64EXT-66e811f5315f.zig");
const Definition2827 = @import("./webgl1/typedef/GLushort-4a3c99657908.zig");
const Definition2828 = @import("./webgpu/typedef/GPUBindingResource-67a717dfdffc.zig");
const Definition2829 = @import("./webgpu/typedef/GPUBufferDynamicOffset-75e74babfc8f.zig");
const Definition2830 = @import("./webgpu/typedef/GPUBufferUsageFlags-f161066c4d0b.zig");
const Definition2831 = @import("./webgpu/typedef/GPUColor-1c80a0347771.zig");
const Definition2832 = @import("./webgpu/typedef/GPUColorWriteFlags-35843a84deb1.zig");
const Definition2833 = @import("./webgpu/typedef/GPUCopyExternalImageSource-c0e3b76d1a22.zig");
const Definition2834 = @import("./webgpu/typedef/GPUDepthBias-4bb8a13f6a5d.zig");
const Definition2835 = @import("./webgpu/typedef/GPUExtent3D-3cc731d8974b.zig");
const Definition2836 = @import("./webgpu/typedef/GPUFlagsConstant-c35a81db78ca.zig");
const Definition2837 = @import("./webgpu/typedef/GPUIndex32-059d0f77aea3.zig");
const Definition2838 = @import("./webgpu/typedef/GPUIntegerCoordinate-195dec83dede.zig");
const Definition2839 = @import("./webgpu/typedef/GPUIntegerCoordinateOut-d1c4f0971377.zig");
const Definition2840 = @import("./webgpu/typedef/GPUMapModeFlags-9845b0b236bf.zig");
const Definition2841 = @import("./webgpu/typedef/GPUOrigin2D-81c12f2ee23e.zig");
const Definition2842 = @import("./webgpu/typedef/GPUOrigin3D-fb922afeb143.zig");
const Definition2843 = @import("./webgpu/typedef/GPUPipelineConstantValue-eeeeebeef442.zig");
const Definition2844 = @import("./webgpu/typedef/GPUSampleMask-82ea1c2e51b4.zig");
const Definition2845 = @import("./webgpu/typedef/GPUShaderStageFlags-8e7b4734c89f.zig");
const Definition2846 = @import("./webgpu/typedef/GPUSignedOffset32-daca842dc44f.zig");
const Definition2847 = @import("./webgpu/typedef/GPUSize32-77d65fddb087.zig");
const Definition2848 = @import("./webgpu/typedef/GPUSize32Out-b3750d7b6d61.zig");
const Definition2849 = @import("./webgpu/typedef/GPUSize64-f94472954965.zig");
const Definition2850 = @import("./webgpu/typedef/GPUSize64Out-5e40cab35856.zig");
const Definition2851 = @import("./webgpu/typedef/GPUStencilValue-b5918c996077.zig");
const Definition2852 = @import("./webgpu/typedef/GPUTextureUsageFlags-3a4264c0db3f.zig");
const Definition2853 = @import("./webcrypto/typedef/HashAlgorithmIdentifier-fad82a3db5bf.zig");
const Definition2854 = @import("./fetch/typedef/HeadersInit-e9f17fe66c80.zig");
const Definition2855 = @import("./html/typedef/HTMLOrSVGImageElement-02442856c4f4.zig");
const Definition2856 = @import("./html/typedef/HTMLOrSVGScriptElement-ac0bec6f5f14.zig");
const Definition2857 = @import("./html/typedef/ImageBitmapSource-a17332baaa31.zig");
const Definition2858 = @import("./webcodecs/typedef/ImageBufferSource-7278c2707922.zig");
const Definition2859 = @import("./html/typedef/ImageDataArray-1c9c166660e4.zig");
const Definition2860 = @import("./webgl1/typedef/Int32List-b2986ab37c01.zig");
const Definition2861 = @import("./json-ld-api/typedef/JsonLdContext-33d577d61886.zig");
const Definition2862 = @import("./json-ld-api/typedef/JsonLdInput-2a502090d8da.zig");
const Definition2863 = @import("./json-ld-api/typedef/JsonLdRecord-8a5f314eb294.zig");
const Definition2864 = @import("./prompt-api/typedef/LanguageModelMessageValue-2c05ec005cdb.zig");
const Definition2865 = @import("./prompt-api/typedef/LanguageModelPrompt-aec1d596001e.zig");
const Definition2866 = @import("./prompt-api/typedef/LanguageModelPromptResult-a8c0f4efb216.zig");
const Definition2867 = @import("./prompt-api/typedef/LanguageModelToolResponse-5c9a55105c9e.zig");
const Definition2868 = @import("./webvtt/typedef/LineAndPositionSetting-d47a216f6ec9.zig");
const Definition2869 = @import("./html/typedef/MediaProvider-3ce20047d8f8.zig");
const Definition2870 = @import("./mediacapture-transform/typedef/MediaStreamTrackOrHandle-e623fc6dc932.zig");
const Definition2871 = @import("./netinfo/typedef/Megabit-9e872334b89c.zig");
const Definition2872 = @import("./html/typedef/MessageEventSource-bcd6689c249b.zig");
const Definition2873 = @import("./netinfo/typedef/Millisecond-4967b0c12a94.zig");
const Definition2874 = @import("./webnn/typedef/MLDataTypeList-605fac34441b.zig");
const Definition2875 = @import("./webnn/typedef/MLNamedOperands-415cee6fc9af.zig");
const Definition2876 = @import("./webnn/typedef/MLNamedTensors-a8d10746cbf8.zig");
const Definition2877 = @import("./webnn/typedef/MLNumber-7950827032ac.zig");
const Definition2878 = @import("./webcrypto/typedef/NamedCurve-17f59613db6a.zig");
const Definition2879 = @import("./web-nfc/typedef/NDEFMessageSource-7191fca56f14.zig");
const Definition2880 = @import("./dom-style/typedef/Node-2a5666d79fbd.zig");
const Definition2881 = @import("./observable/typedef/ObservableInspectorUnion-444338f439e5.zig");
const Definition2882 = @import("./observable/typedef/ObserverUnion-4ac026a67a8b.zig");
const Definition2883 = @import("./html/typedef/OffscreenRenderingContext-86a6132478e7.zig");
const Definition2884 = @import("./html/typedef/OnBeforeUnloadEventHandler-55c973a8b113.zig");
const Definition2885 = @import("./html/typedef/OnErrorEventHandler-9520d9a80283.zig");
const Definition2886 = @import("./credential-management/typedef/PasswordCredentialInit-a0d532cb586c.zig");
const Definition2887 = @import("./performance-timeline/typedef/PerformanceEntryList-ff6569d02cdf.zig");
const Definition2888 = @import("./js-self-profiling/typedef/ProfilerResource-617d72a00201.zig");
const Definition2889 = @import("./webauthn/typedef/PublicKeyCredentialClientCapabilities-a27463a8ba05.zig");
const Definition2890 = @import("./webauthn/typedef/PublicKeyCredentialJSON-7f5e3d00faa8.zig");
const Definition2891 = @import("./push-api/typedef/PushMessageDataInit-a6b491e5b39e.zig");
const Definition2892 = @import("./streams/typedef/ReadableStreamController-052f77f40772.zig");
const Definition2893 = @import("./streams/typedef/ReadableStreamReader-476fcdf7d259.zig");
const Definition2894 = @import("./html/typedef/RenderingContext-40409240c31d.zig");
const Definition2895 = @import("./fenced-frame/typedef/ReportEventType-05f1ecbb9450.zig");
const Definition2896 = @import("./reporting/typedef/ReportList-1735690021b5.zig");
const Definition2897 = @import("./fetch/typedef/RequestInfo-a8b949307f35.zig");
const Definition2898 = @import("./orientation-sensor/typedef/RotationMatrixType-525e4df2943a.zig");
const Definition2899 = @import("./service-workers/typedef/RouterSource-aad8dbcb2b42.zig");
const Definition2900 = @import("./webrtc-encoded-transform/typedef/RTCRtpReceiverTransform-afe0949fa1af.zig");
const Definition2901 = @import("./webrtc-encoded-transform/typedef/RTCRtpSenderTransform-cc07c1bc3e0e.zig");
const Definition2902 = @import("./html/typedef/SanitizerAttribute-8544e2b03def.zig");
const Definition2903 = @import("./html/typedef/SanitizerElement-bfe49852166a.zig");
const Definition2904 = @import("./html/typedef/SanitizerElementWithAttributes-29904eeea3dc.zig");
const Definition2905 = @import("./html/typedef/SanitizerPI-6b4f7a5a5e5e.zig");
const Definition2906 = @import("./secure-payment-confirmation/typedef/SecurePaymentConfirmationCapabilities-920991d65f7c.zig");
const Definition2907 = @import("./webrtc-encoded-transform/typedef/SmallCryptoKeyID-7bab24552383.zig");
const Definition2908 = @import("./file-system-access/typedef/StartInDirectory-94f3540f0c53.zig");
const Definition2909 = @import("./webgl1/typedef/TexImageSource-05b91825102d.zig");
const Definition2910 = @import("./html/typedef/TimerHandler-a7c1d82e7af2.zig");
const Definition2911 = @import("./trusted-types/typedef/TrustedType-d7e5f8d2ebc7.zig");
const Definition2912 = @import("./webgl2/typedef/Uint32List-b2a8c51387f7.zig");
const Definition2913 = @import("./urlpattern/typedef/URLPatternCompatible-8f532b6b056e.zig");
const Definition2914 = @import("./urlpattern/typedef/URLPatternInput-bbb2e73d2da8.zig");
const Definition2915 = @import("./fenced-frame/typedef/UrnOrConfig-571248ab0b4e.zig");
const Definition2916 = @import("./bluetooth/typedef/UUID-a9b965612add.zig");
const Definition2917 = @import("./vibration/typedef/VibratePattern-26616cbe706f.zig");
const Definition2918 = @import("./webrtc-encoded-transform/typedef/WorkerOrWorkerAndParameters-4a6da5733a70.zig");
const Definition2919 = @import("./fetch/typedef/XMLHttpRequestBodyInit-179614ade7cd.zig");
const Definition2920 = @import("./webxr/typedef/XRWebGLRenderingContext-99983cb5b50d.zig");

pub const declarations = [_]structural.Definition{
    Definition0.definition,
    Definition1.definition,
    Definition2.definition,
    Definition3.definition,
    Definition4.definition,
    Definition5.definition,
    Definition6.definition,
    Definition7.definition,
    Definition8.definition,
    Definition9.definition,
    Definition10.definition,
    Definition11.definition,
    Definition12.definition,
    Definition13.definition,
    Definition14.definition,
    Definition15.definition,
    Definition16.definition,
    Definition17.definition,
    Definition18.definition,
    Definition19.definition,
    Definition20.definition,
    Definition21.definition,
    Definition22.definition,
    Definition23.definition,
    Definition24.definition,
    Definition25.definition,
    Definition26.definition,
    Definition27.definition,
    Definition28.definition,
    Definition29.definition,
    Definition30.definition,
    Definition31.definition,
    Definition32.definition,
    Definition33.definition,
    Definition34.definition,
    Definition35.definition,
    Definition36.definition,
    Definition37.definition,
    Definition38.definition,
    Definition39.definition,
    Definition40.definition,
    Definition41.definition,
    Definition42.definition,
    Definition43.definition,
    Definition44.definition,
    Definition45.definition,
    Definition46.definition,
    Definition47.definition,
    Definition48.definition,
    Definition49.definition,
    Definition50.definition,
    Definition51.definition,
    Definition52.definition,
    Definition53.definition,
    Definition54.definition,
    Definition55.definition,
    Definition56.definition,
    Definition57.definition,
    Definition58.definition,
    Definition59.definition,
    Definition60.definition,
    Definition61.definition,
    Definition62.definition,
    Definition63.definition,
    Definition64.definition,
    Definition65.definition,
    Definition66.definition,
    Definition67.definition,
    Definition68.definition,
    Definition69.definition,
    Definition70.definition,
    Definition71.definition,
    Definition72.definition,
    Definition73.definition,
    Definition74.definition,
    Definition75.definition,
    Definition76.definition,
    Definition77.definition,
    Definition78.definition,
    Definition79.definition,
    Definition80.definition,
    Definition81.definition,
    Definition82.definition,
    Definition83.definition,
    Definition84.definition,
    Definition85.definition,
    Definition86.definition,
    Definition87.definition,
    Definition88.definition,
    Definition89.definition,
    Definition90.definition,
    Definition91.definition,
    Definition92.definition,
    Definition93.definition,
    Definition94.definition,
    Definition95.definition,
    Definition96.definition,
    Definition97.definition,
    Definition98.definition,
    Definition99.definition,
    Definition100.definition,
    Definition101.definition,
    Definition102.definition,
    Definition103.definition,
    Definition104.definition,
    Definition105.definition,
    Definition106.definition,
    Definition107.definition,
    Definition108.definition,
    Definition109.definition,
    Definition110.definition,
    Definition111.definition,
    Definition112.definition,
    Definition113.definition,
    Definition114.definition,
    Definition115.definition,
    Definition116.definition,
    Definition117.definition,
    Definition118.definition,
    Definition119.definition,
    Definition120.definition,
    Definition121.definition,
    Definition122.definition,
    Definition123.definition,
    Definition124.definition,
    Definition125.definition,
    Definition126.definition,
    Definition127.definition,
    Definition128.definition,
    Definition129.definition,
    Definition130.definition,
    Definition131.definition,
    Definition132.definition,
    Definition133.definition,
    Definition134.definition,
    Definition135.definition,
    Definition136.definition,
    Definition137.definition,
    Definition138.definition,
    Definition139.definition,
    Definition140.definition,
    Definition141.definition,
    Definition142.definition,
    Definition143.definition,
    Definition144.definition,
    Definition145.definition,
    Definition146.definition,
    Definition147.definition,
    Definition148.definition,
    Definition149.definition,
    Definition150.definition,
    Definition151.definition,
    Definition152.definition,
    Definition153.definition,
    Definition154.definition,
    Definition155.definition,
    Definition156.definition,
    Definition157.definition,
    Definition158.definition,
    Definition159.definition,
    Definition160.definition,
    Definition161.definition,
    Definition162.definition,
    Definition163.definition,
    Definition164.definition,
    Definition165.definition,
    Definition166.definition,
    Definition167.definition,
    Definition168.definition,
    Definition169.definition,
    Definition170.definition,
    Definition171.definition,
    Definition172.definition,
    Definition173.definition,
    Definition174.definition,
    Definition175.definition,
    Definition176.definition,
    Definition177.definition,
    Definition178.definition,
    Definition179.definition,
    Definition180.definition,
    Definition181.definition,
    Definition182.definition,
    Definition183.definition,
    Definition184.definition,
    Definition185.definition,
    Definition186.definition,
    Definition187.definition,
    Definition188.definition,
    Definition189.definition,
    Definition190.definition,
    Definition191.definition,
    Definition192.definition,
    Definition193.definition,
    Definition194.definition,
    Definition195.definition,
    Definition196.definition,
    Definition197.definition,
    Definition198.definition,
    Definition199.definition,
    Definition200.definition,
    Definition201.definition,
    Definition202.definition,
    Definition203.definition,
    Definition204.definition,
    Definition205.definition,
    Definition206.definition,
    Definition207.definition,
    Definition208.definition,
    Definition209.definition,
    Definition210.definition,
    Definition211.definition,
    Definition212.definition,
    Definition213.definition,
    Definition214.definition,
    Definition215.definition,
    Definition216.definition,
    Definition217.definition,
    Definition218.definition,
    Definition219.definition,
    Definition220.definition,
    Definition221.definition,
    Definition222.definition,
    Definition223.definition,
    Definition224.definition,
    Definition225.definition,
    Definition226.definition,
    Definition227.definition,
    Definition228.definition,
    Definition229.definition,
    Definition230.definition,
    Definition231.definition,
    Definition232.definition,
    Definition233.definition,
    Definition234.definition,
    Definition235.definition,
    Definition236.definition,
    Definition237.definition,
    Definition238.definition,
    Definition239.definition,
    Definition240.definition,
    Definition241.definition,
    Definition242.definition,
    Definition243.definition,
    Definition244.definition,
    Definition245.definition,
    Definition246.definition,
    Definition247.definition,
    Definition248.definition,
    Definition249.definition,
    Definition250.definition,
    Definition251.definition,
    Definition252.definition,
    Definition253.definition,
    Definition254.definition,
    Definition255.definition,
    Definition256.definition,
    Definition257.definition,
    Definition258.definition,
    Definition259.definition,
    Definition260.definition,
    Definition261.definition,
    Definition262.definition,
    Definition263.definition,
    Definition264.definition,
    Definition265.definition,
    Definition266.definition,
    Definition267.definition,
    Definition268.definition,
    Definition269.definition,
    Definition270.definition,
    Definition271.definition,
    Definition272.definition,
    Definition273.definition,
    Definition274.definition,
    Definition275.definition,
    Definition276.definition,
    Definition277.definition,
    Definition278.definition,
    Definition279.definition,
    Definition280.definition,
    Definition281.definition,
    Definition282.definition,
    Definition283.definition,
    Definition284.definition,
    Definition285.definition,
    Definition286.definition,
    Definition287.definition,
    Definition288.definition,
    Definition289.definition,
    Definition290.definition,
    Definition291.definition,
    Definition292.definition,
    Definition293.definition,
    Definition294.definition,
    Definition295.definition,
    Definition296.definition,
    Definition297.definition,
    Definition298.definition,
    Definition299.definition,
    Definition300.definition,
    Definition301.definition,
    Definition302.definition,
    Definition303.definition,
    Definition304.definition,
    Definition305.definition,
    Definition306.definition,
    Definition307.definition,
    Definition308.definition,
    Definition309.definition,
    Definition310.definition,
    Definition311.definition,
    Definition312.definition,
    Definition313.definition,
    Definition314.definition,
    Definition315.definition,
    Definition316.definition,
    Definition317.definition,
    Definition318.definition,
    Definition319.definition,
    Definition320.definition,
    Definition321.definition,
    Definition322.definition,
    Definition323.definition,
    Definition324.definition,
    Definition325.definition,
    Definition326.definition,
    Definition327.definition,
    Definition328.definition,
    Definition329.definition,
    Definition330.definition,
    Definition331.definition,
    Definition332.definition,
    Definition333.definition,
    Definition334.definition,
    Definition335.definition,
    Definition336.definition,
    Definition337.definition,
    Definition338.definition,
    Definition339.definition,
    Definition340.definition,
    Definition341.definition,
    Definition342.definition,
    Definition343.definition,
    Definition344.definition,
    Definition345.definition,
    Definition346.definition,
    Definition347.definition,
    Definition348.definition,
    Definition349.definition,
    Definition350.definition,
    Definition351.definition,
    Definition352.definition,
    Definition353.definition,
    Definition354.definition,
    Definition355.definition,
    Definition356.definition,
    Definition357.definition,
    Definition358.definition,
    Definition359.definition,
    Definition360.definition,
    Definition361.definition,
    Definition362.definition,
    Definition363.definition,
    Definition364.definition,
    Definition365.definition,
    Definition366.definition,
    Definition367.definition,
    Definition368.definition,
    Definition369.definition,
    Definition370.definition,
    Definition371.definition,
    Definition372.definition,
    Definition373.definition,
    Definition374.definition,
    Definition375.definition,
    Definition376.definition,
    Definition377.definition,
    Definition378.definition,
    Definition379.definition,
    Definition380.definition,
    Definition381.definition,
    Definition382.definition,
    Definition383.definition,
    Definition384.definition,
    Definition385.definition,
    Definition386.definition,
    Definition387.definition,
    Definition388.definition,
    Definition389.definition,
    Definition390.definition,
    Definition391.definition,
    Definition392.definition,
    Definition393.definition,
    Definition394.definition,
    Definition395.definition,
    Definition396.definition,
    Definition397.definition,
    Definition398.definition,
    Definition399.definition,
    Definition400.definition,
    Definition401.definition,
    Definition402.definition,
    Definition403.definition,
    Definition404.definition,
    Definition405.definition,
    Definition406.definition,
    Definition407.definition,
    Definition408.definition,
    Definition409.definition,
    Definition410.definition,
    Definition411.definition,
    Definition412.definition,
    Definition413.definition,
    Definition414.definition,
    Definition415.definition,
    Definition416.definition,
    Definition417.definition,
    Definition418.definition,
    Definition419.definition,
    Definition420.definition,
    Definition421.definition,
    Definition422.definition,
    Definition423.definition,
    Definition424.definition,
    Definition425.definition,
    Definition426.definition,
    Definition427.definition,
    Definition428.definition,
    Definition429.definition,
    Definition430.definition,
    Definition431.definition,
    Definition432.definition,
    Definition433.definition,
    Definition434.definition,
    Definition435.definition,
    Definition436.definition,
    Definition437.definition,
    Definition438.definition,
    Definition439.definition,
    Definition440.definition,
    Definition441.definition,
    Definition442.definition,
    Definition443.definition,
    Definition444.definition,
    Definition445.definition,
    Definition446.definition,
    Definition447.definition,
    Definition448.definition,
    Definition449.definition,
    Definition450.definition,
    Definition451.definition,
    Definition452.definition,
    Definition453.definition,
    Definition454.definition,
    Definition455.definition,
    Definition456.definition,
    Definition457.definition,
    Definition458.definition,
    Definition459.definition,
    Definition460.definition,
    Definition461.definition,
    Definition462.definition,
    Definition463.definition,
    Definition464.definition,
    Definition465.definition,
    Definition466.definition,
    Definition467.definition,
    Definition468.definition,
    Definition469.definition,
    Definition470.definition,
    Definition471.definition,
    Definition472.definition,
    Definition473.definition,
    Definition474.definition,
    Definition475.definition,
    Definition476.definition,
    Definition477.definition,
    Definition478.definition,
    Definition479.definition,
    Definition480.definition,
    Definition481.definition,
    Definition482.definition,
    Definition483.definition,
    Definition484.definition,
    Definition485.definition,
    Definition486.definition,
    Definition487.definition,
    Definition488.definition,
    Definition489.definition,
    Definition490.definition,
    Definition491.definition,
    Definition492.definition,
    Definition493.definition,
    Definition494.definition,
    Definition495.definition,
    Definition496.definition,
    Definition497.definition,
    Definition498.definition,
    Definition499.definition,
    Definition500.definition,
    Definition501.definition,
    Definition502.definition,
    Definition503.definition,
    Definition504.definition,
    Definition505.definition,
    Definition506.definition,
    Definition507.definition,
    Definition508.definition,
    Definition509.definition,
    Definition510.definition,
    Definition511.definition,
    Definition512.definition,
    Definition513.definition,
    Definition514.definition,
    Definition515.definition,
    Definition516.definition,
    Definition517.definition,
    Definition518.definition,
    Definition519.definition,
    Definition520.definition,
    Definition521.definition,
    Definition522.definition,
    Definition523.definition,
    Definition524.definition,
    Definition525.definition,
    Definition526.definition,
    Definition527.definition,
    Definition528.definition,
    Definition529.definition,
    Definition530.definition,
    Definition531.definition,
    Definition532.definition,
    Definition533.definition,
    Definition534.definition,
    Definition535.definition,
    Definition536.definition,
    Definition537.definition,
    Definition538.definition,
    Definition539.definition,
    Definition540.definition,
    Definition541.definition,
    Definition542.definition,
    Definition543.definition,
    Definition544.definition,
    Definition545.definition,
    Definition546.definition,
    Definition547.definition,
    Definition548.definition,
    Definition549.definition,
    Definition550.definition,
    Definition551.definition,
    Definition552.definition,
    Definition553.definition,
    Definition554.definition,
    Definition555.definition,
    Definition556.definition,
    Definition557.definition,
    Definition558.definition,
    Definition559.definition,
    Definition560.definition,
    Definition561.definition,
    Definition562.definition,
    Definition563.definition,
    Definition564.definition,
    Definition565.definition,
    Definition566.definition,
    Definition567.definition,
    Definition568.definition,
    Definition569.definition,
    Definition570.definition,
    Definition571.definition,
    Definition572.definition,
    Definition573.definition,
    Definition574.definition,
    Definition575.definition,
    Definition576.definition,
    Definition577.definition,
    Definition578.definition,
    Definition579.definition,
    Definition580.definition,
    Definition581.definition,
    Definition582.definition,
    Definition583.definition,
    Definition584.definition,
    Definition585.definition,
    Definition586.definition,
    Definition587.definition,
    Definition588.definition,
    Definition589.definition,
    Definition590.definition,
    Definition591.definition,
    Definition592.definition,
    Definition593.definition,
    Definition594.definition,
    Definition595.definition,
    Definition596.definition,
    Definition597.definition,
    Definition598.definition,
    Definition599.definition,
    Definition600.definition,
    Definition601.definition,
    Definition602.definition,
    Definition603.definition,
    Definition604.definition,
    Definition605.definition,
    Definition606.definition,
    Definition607.definition,
    Definition608.definition,
    Definition609.definition,
    Definition610.definition,
    Definition611.definition,
    Definition612.definition,
    Definition613.definition,
    Definition614.definition,
    Definition615.definition,
    Definition616.definition,
    Definition617.definition,
    Definition618.definition,
    Definition619.definition,
    Definition620.definition,
    Definition621.definition,
    Definition622.definition,
    Definition623.definition,
    Definition624.definition,
    Definition625.definition,
    Definition626.definition,
    Definition627.definition,
    Definition628.definition,
    Definition629.definition,
    Definition630.definition,
    Definition631.definition,
    Definition632.definition,
    Definition633.definition,
    Definition634.definition,
    Definition635.definition,
    Definition636.definition,
    Definition637.definition,
    Definition638.definition,
    Definition639.definition,
    Definition640.definition,
    Definition641.definition,
    Definition642.definition,
    Definition643.definition,
    Definition644.definition,
    Definition645.definition,
    Definition646.definition,
    Definition647.definition,
    Definition648.definition,
    Definition649.definition,
    Definition650.definition,
    Definition651.definition,
    Definition652.definition,
    Definition653.definition,
    Definition654.definition,
    Definition655.definition,
    Definition656.definition,
    Definition657.definition,
    Definition658.definition,
    Definition659.definition,
    Definition660.definition,
    Definition661.definition,
    Definition662.definition,
    Definition663.definition,
    Definition664.definition,
    Definition665.definition,
    Definition666.definition,
    Definition667.definition,
    Definition668.definition,
    Definition669.definition,
    Definition670.definition,
    Definition671.definition,
    Definition672.definition,
    Definition673.definition,
    Definition674.definition,
    Definition675.definition,
    Definition676.definition,
    Definition677.definition,
    Definition678.definition,
    Definition679.definition,
    Definition680.definition,
    Definition681.definition,
    Definition682.definition,
    Definition683.definition,
    Definition684.definition,
    Definition685.definition,
    Definition686.definition,
    Definition687.definition,
    Definition688.definition,
    Definition689.definition,
    Definition690.definition,
    Definition691.definition,
    Definition692.definition,
    Definition693.definition,
    Definition694.definition,
    Definition695.definition,
    Definition696.definition,
    Definition697.definition,
    Definition698.definition,
    Definition699.definition,
    Definition700.definition,
    Definition701.definition,
    Definition702.definition,
    Definition703.definition,
    Definition704.definition,
    Definition705.definition,
    Definition706.definition,
    Definition707.definition,
    Definition708.definition,
    Definition709.definition,
    Definition710.definition,
    Definition711.definition,
    Definition712.definition,
    Definition713.definition,
    Definition714.definition,
    Definition715.definition,
    Definition716.definition,
    Definition717.definition,
    Definition718.definition,
    Definition719.definition,
    Definition720.definition,
    Definition721.definition,
    Definition722.definition,
    Definition723.definition,
    Definition724.definition,
    Definition725.definition,
    Definition726.definition,
    Definition727.definition,
    Definition728.definition,
    Definition729.definition,
    Definition730.definition,
    Definition731.definition,
    Definition732.definition,
    Definition733.definition,
    Definition734.definition,
    Definition735.definition,
    Definition736.definition,
    Definition737.definition,
    Definition738.definition,
    Definition739.definition,
    Definition740.definition,
    Definition741.definition,
    Definition742.definition,
    Definition743.definition,
    Definition744.definition,
    Definition745.definition,
    Definition746.definition,
    Definition747.definition,
    Definition748.definition,
    Definition749.definition,
    Definition750.definition,
    Definition751.definition,
    Definition752.definition,
    Definition753.definition,
    Definition754.definition,
    Definition755.definition,
    Definition756.definition,
    Definition757.definition,
    Definition758.definition,
    Definition759.definition,
    Definition760.definition,
    Definition761.definition,
    Definition762.definition,
    Definition763.definition,
    Definition764.definition,
    Definition765.definition,
    Definition766.definition,
    Definition767.definition,
    Definition768.definition,
    Definition769.definition,
    Definition770.definition,
    Definition771.definition,
    Definition772.definition,
    Definition773.definition,
    Definition774.definition,
    Definition775.definition,
    Definition776.definition,
    Definition777.definition,
    Definition778.definition,
    Definition779.definition,
    Definition780.definition,
    Definition781.definition,
    Definition782.definition,
    Definition783.definition,
    Definition784.definition,
    Definition785.definition,
    Definition786.definition,
    Definition787.definition,
    Definition788.definition,
    Definition789.definition,
    Definition790.definition,
    Definition791.definition,
    Definition792.definition,
    Definition793.definition,
    Definition794.definition,
    Definition795.definition,
    Definition796.definition,
    Definition797.definition,
    Definition798.definition,
    Definition799.definition,
    Definition800.definition,
    Definition801.definition,
    Definition802.definition,
    Definition803.definition,
    Definition804.definition,
    Definition805.definition,
    Definition806.definition,
    Definition807.definition,
    Definition808.definition,
    Definition809.definition,
    Definition810.definition,
    Definition811.definition,
    Definition812.definition,
    Definition813.definition,
    Definition814.definition,
    Definition815.definition,
    Definition816.definition,
    Definition817.definition,
    Definition818.definition,
    Definition819.definition,
    Definition820.definition,
    Definition821.definition,
    Definition822.definition,
    Definition823.definition,
    Definition824.definition,
    Definition825.definition,
    Definition826.definition,
    Definition827.definition,
    Definition828.definition,
    Definition829.definition,
    Definition830.definition,
    Definition831.definition,
    Definition832.definition,
    Definition833.definition,
    Definition834.definition,
    Definition835.definition,
    Definition836.definition,
    Definition837.definition,
    Definition838.definition,
    Definition839.definition,
    Definition840.definition,
    Definition841.definition,
    Definition842.definition,
    Definition843.definition,
    Definition844.definition,
    Definition845.definition,
    Definition846.definition,
    Definition847.definition,
    Definition848.definition,
    Definition849.definition,
    Definition850.definition,
    Definition851.definition,
    Definition852.definition,
    Definition853.definition,
    Definition854.definition,
    Definition855.definition,
    Definition856.definition,
    Definition857.definition,
    Definition858.definition,
    Definition859.definition,
    Definition860.definition,
    Definition861.definition,
    Definition862.definition,
    Definition863.definition,
    Definition864.definition,
    Definition865.definition,
    Definition866.definition,
    Definition867.definition,
    Definition868.definition,
    Definition869.definition,
    Definition870.definition,
    Definition871.definition,
    Definition872.definition,
    Definition873.definition,
    Definition874.definition,
    Definition875.definition,
    Definition876.definition,
    Definition877.definition,
    Definition878.definition,
    Definition879.definition,
    Definition880.definition,
    Definition881.definition,
    Definition882.definition,
    Definition883.definition,
    Definition884.definition,
    Definition885.definition,
    Definition886.definition,
    Definition887.definition,
    Definition888.definition,
    Definition889.definition,
    Definition890.definition,
    Definition891.definition,
    Definition892.definition,
    Definition893.definition,
    Definition894.definition,
    Definition895.definition,
    Definition896.definition,
    Definition897.definition,
    Definition898.definition,
    Definition899.definition,
    Definition900.definition,
    Definition901.definition,
    Definition902.definition,
    Definition903.definition,
    Definition904.definition,
    Definition905.definition,
    Definition906.definition,
    Definition907.definition,
    Definition908.definition,
    Definition909.definition,
    Definition910.definition,
    Definition911.definition,
    Definition912.definition,
    Definition913.definition,
    Definition914.definition,
    Definition915.definition,
    Definition916.definition,
    Definition917.definition,
    Definition918.definition,
    Definition919.definition,
    Definition920.definition,
    Definition921.definition,
    Definition922.definition,
    Definition923.definition,
    Definition924.definition,
    Definition925.definition,
    Definition926.definition,
    Definition927.definition,
    Definition928.definition,
    Definition929.definition,
    Definition930.definition,
    Definition931.definition,
    Definition932.definition,
    Definition933.definition,
    Definition934.definition,
    Definition935.definition,
    Definition936.definition,
    Definition937.definition,
    Definition938.definition,
    Definition939.definition,
    Definition940.definition,
    Definition941.definition,
    Definition942.definition,
    Definition943.definition,
    Definition944.definition,
    Definition945.definition,
    Definition946.definition,
    Definition947.definition,
    Definition948.definition,
    Definition949.definition,
    Definition950.definition,
    Definition951.definition,
    Definition952.definition,
    Definition953.definition,
    Definition954.definition,
    Definition955.definition,
    Definition956.definition,
    Definition957.definition,
    Definition958.definition,
    Definition959.definition,
    Definition960.definition,
    Definition961.definition,
    Definition962.definition,
    Definition963.definition,
    Definition964.definition,
    Definition965.definition,
    Definition966.definition,
    Definition967.definition,
    Definition968.definition,
    Definition969.definition,
    Definition970.definition,
    Definition971.definition,
    Definition972.definition,
    Definition973.definition,
    Definition974.definition,
    Definition975.definition,
    Definition976.definition,
    Definition977.definition,
    Definition978.definition,
    Definition979.definition,
    Definition980.definition,
    Definition981.definition,
    Definition982.definition,
    Definition983.definition,
    Definition984.definition,
    Definition985.definition,
    Definition986.definition,
    Definition987.definition,
    Definition988.definition,
    Definition989.definition,
    Definition990.definition,
    Definition991.definition,
    Definition992.definition,
    Definition993.definition,
    Definition994.definition,
    Definition995.definition,
    Definition996.definition,
    Definition997.definition,
    Definition998.definition,
    Definition999.definition,
    Definition1000.definition,
    Definition1001.definition,
    Definition1002.definition,
    Definition1003.definition,
    Definition1004.definition,
    Definition1005.definition,
    Definition1006.definition,
    Definition1007.definition,
    Definition1008.definition,
    Definition1009.definition,
    Definition1010.definition,
    Definition1011.definition,
    Definition1012.definition,
    Definition1013.definition,
    Definition1014.definition,
    Definition1015.definition,
    Definition1016.definition,
    Definition1017.definition,
    Definition1018.definition,
    Definition1019.definition,
    Definition1020.definition,
    Definition1021.definition,
    Definition1022.definition,
    Definition1023.definition,
    Definition1024.definition,
    Definition1025.definition,
    Definition1026.definition,
    Definition1027.definition,
    Definition1028.definition,
    Definition1029.definition,
    Definition1030.definition,
    Definition1031.definition,
    Definition1032.definition,
    Definition1033.definition,
    Definition1034.definition,
    Definition1035.definition,
    Definition1036.definition,
    Definition1037.definition,
    Definition1038.definition,
    Definition1039.definition,
    Definition1040.definition,
    Definition1041.definition,
    Definition1042.definition,
    Definition1043.definition,
    Definition1044.definition,
    Definition1045.definition,
    Definition1046.definition,
    Definition1047.definition,
    Definition1048.definition,
    Definition1049.definition,
    Definition1050.definition,
    Definition1051.definition,
    Definition1052.definition,
    Definition1053.definition,
    Definition1054.definition,
    Definition1055.definition,
    Definition1056.definition,
    Definition1057.definition,
    Definition1058.definition,
    Definition1059.definition,
    Definition1060.definition,
    Definition1061.definition,
    Definition1062.definition,
    Definition1063.definition,
    Definition1064.definition,
    Definition1065.definition,
    Definition1066.definition,
    Definition1067.definition,
    Definition1068.definition,
    Definition1069.definition,
    Definition1070.definition,
    Definition1071.definition,
    Definition1072.definition,
    Definition1073.definition,
    Definition1074.definition,
    Definition1075.definition,
    Definition1076.definition,
    Definition1077.definition,
    Definition1078.definition,
    Definition1079.definition,
    Definition1080.definition,
    Definition1081.definition,
    Definition1082.definition,
    Definition1083.definition,
    Definition1084.definition,
    Definition1085.definition,
    Definition1086.definition,
    Definition1087.definition,
    Definition1088.definition,
    Definition1089.definition,
    Definition1090.definition,
    Definition1091.definition,
    Definition1092.definition,
    Definition1093.definition,
    Definition1094.definition,
    Definition1095.definition,
    Definition1096.definition,
    Definition1097.definition,
    Definition1098.definition,
    Definition1099.definition,
    Definition1100.definition,
    Definition1101.definition,
    Definition1102.definition,
    Definition1103.definition,
    Definition1104.definition,
    Definition1105.definition,
    Definition1106.definition,
    Definition1107.definition,
    Definition1108.definition,
    Definition1109.definition,
    Definition1110.definition,
    Definition1111.definition,
    Definition1112.definition,
    Definition1113.definition,
    Definition1114.definition,
    Definition1115.definition,
    Definition1116.definition,
    Definition1117.definition,
    Definition1118.definition,
    Definition1119.definition,
    Definition1120.definition,
    Definition1121.definition,
    Definition1122.definition,
    Definition1123.definition,
    Definition1124.definition,
    Definition1125.definition,
    Definition1126.definition,
    Definition1127.definition,
    Definition1128.definition,
    Definition1129.definition,
    Definition1130.definition,
    Definition1131.definition,
    Definition1132.definition,
    Definition1133.definition,
    Definition1134.definition,
    Definition1135.definition,
    Definition1136.definition,
    Definition1137.definition,
    Definition1138.definition,
    Definition1139.definition,
    Definition1140.definition,
    Definition1141.definition,
    Definition1142.definition,
    Definition1143.definition,
    Definition1144.definition,
    Definition1145.definition,
    Definition1146.definition,
    Definition1147.definition,
    Definition1148.definition,
    Definition1149.definition,
    Definition1150.definition,
    Definition1151.definition,
    Definition1152.definition,
    Definition1153.definition,
    Definition1154.definition,
    Definition1155.definition,
    Definition1156.definition,
    Definition1157.definition,
    Definition1158.definition,
    Definition1159.definition,
    Definition1160.definition,
    Definition1161.definition,
    Definition1162.definition,
    Definition1163.definition,
    Definition1164.definition,
    Definition1165.definition,
    Definition1166.definition,
    Definition1167.definition,
    Definition1168.definition,
    Definition1169.definition,
    Definition1170.definition,
    Definition1171.definition,
    Definition1172.definition,
    Definition1173.definition,
    Definition1174.definition,
    Definition1175.definition,
    Definition1176.definition,
    Definition1177.definition,
    Definition1178.definition,
    Definition1179.definition,
    Definition1180.definition,
    Definition1181.definition,
    Definition1182.definition,
    Definition1183.definition,
    Definition1184.definition,
    Definition1185.definition,
    Definition1186.definition,
    Definition1187.definition,
    Definition1188.definition,
    Definition1189.definition,
    Definition1190.definition,
    Definition1191.definition,
    Definition1192.definition,
    Definition1193.definition,
    Definition1194.definition,
    Definition1195.definition,
    Definition1196.definition,
    Definition1197.definition,
    Definition1198.definition,
    Definition1199.definition,
    Definition1200.definition,
    Definition1201.definition,
    Definition1202.definition,
    Definition1203.definition,
    Definition1204.definition,
    Definition1205.definition,
    Definition1206.definition,
    Definition1207.definition,
    Definition1208.definition,
    Definition1209.definition,
    Definition1210.definition,
    Definition1211.definition,
    Definition1212.definition,
    Definition1213.definition,
    Definition1214.definition,
    Definition1215.definition,
    Definition1216.definition,
    Definition1217.definition,
    Definition1218.definition,
    Definition1219.definition,
    Definition1220.definition,
    Definition1221.definition,
    Definition1222.definition,
    Definition1223.definition,
    Definition1224.definition,
    Definition1225.definition,
    Definition1226.definition,
    Definition1227.definition,
    Definition1228.definition,
    Definition1229.definition,
    Definition1230.definition,
    Definition1231.definition,
    Definition1232.definition,
    Definition1233.definition,
    Definition1234.definition,
    Definition1235.definition,
    Definition1236.definition,
    Definition1237.definition,
    Definition1238.definition,
    Definition1239.definition,
    Definition1240.definition,
    Definition1241.definition,
    Definition1242.definition,
    Definition1243.definition,
    Definition1244.definition,
    Definition1245.definition,
    Definition1246.definition,
    Definition1247.definition,
    Definition1248.definition,
    Definition1249.definition,
    Definition1250.definition,
    Definition1251.definition,
    Definition1252.definition,
    Definition1253.definition,
    Definition1254.definition,
    Definition1255.definition,
    Definition1256.definition,
    Definition1257.definition,
    Definition1258.definition,
    Definition1259.definition,
    Definition1260.definition,
    Definition1261.definition,
    Definition1262.definition,
    Definition1263.definition,
    Definition1264.definition,
    Definition1265.definition,
    Definition1266.definition,
    Definition1267.definition,
    Definition1268.definition,
    Definition1269.definition,
    Definition1270.definition,
    Definition1271.definition,
    Definition1272.definition,
    Definition1273.definition,
    Definition1274.definition,
    Definition1275.definition,
    Definition1276.definition,
    Definition1277.definition,
    Definition1278.definition,
    Definition1279.definition,
    Definition1280.definition,
    Definition1281.definition,
    Definition1282.definition,
    Definition1283.definition,
    Definition1284.definition,
    Definition1285.definition,
    Definition1286.definition,
    Definition1287.definition,
    Definition1288.definition,
    Definition1289.definition,
    Definition1290.definition,
    Definition1291.definition,
    Definition1292.definition,
    Definition1293.definition,
    Definition1294.definition,
    Definition1295.definition,
    Definition1296.definition,
    Definition1297.definition,
    Definition1298.definition,
    Definition1299.definition,
    Definition1300.definition,
    Definition1301.definition,
    Definition1302.definition,
    Definition1303.definition,
    Definition1304.definition,
    Definition1305.definition,
    Definition1306.definition,
    Definition1307.definition,
    Definition1308.definition,
    Definition1309.definition,
    Definition1310.definition,
    Definition1311.definition,
    Definition1312.definition,
    Definition1313.definition,
    Definition1314.definition,
    Definition1315.definition,
    Definition1316.definition,
    Definition1317.definition,
    Definition1318.definition,
    Definition1319.definition,
    Definition1320.definition,
    Definition1321.definition,
    Definition1322.definition,
    Definition1323.definition,
    Definition1324.definition,
    Definition1325.definition,
    Definition1326.definition,
    Definition1327.definition,
    Definition1328.definition,
    Definition1329.definition,
    Definition1330.definition,
    Definition1331.definition,
    Definition1332.definition,
    Definition1333.definition,
    Definition1334.definition,
    Definition1335.definition,
    Definition1336.definition,
    Definition1337.definition,
    Definition1338.definition,
    Definition1339.definition,
    Definition1340.definition,
    Definition1341.definition,
    Definition1342.definition,
    Definition1343.definition,
    Definition1344.definition,
    Definition1345.definition,
    Definition1346.definition,
    Definition1347.definition,
    Definition1348.definition,
    Definition1349.definition,
    Definition1350.definition,
    Definition1351.definition,
    Definition1352.definition,
    Definition1353.definition,
    Definition1354.definition,
    Definition1355.definition,
    Definition1356.definition,
    Definition1357.definition,
    Definition1358.definition,
    Definition1359.definition,
    Definition1360.definition,
    Definition1361.definition,
    Definition1362.definition,
    Definition1363.definition,
    Definition1364.definition,
    Definition1365.definition,
    Definition1366.definition,
    Definition1367.definition,
    Definition1368.definition,
    Definition1369.definition,
    Definition1370.definition,
    Definition1371.definition,
    Definition1372.definition,
    Definition1373.definition,
    Definition1374.definition,
    Definition1375.definition,
    Definition1376.definition,
    Definition1377.definition,
    Definition1378.definition,
    Definition1379.definition,
    Definition1380.definition,
    Definition1381.definition,
    Definition1382.definition,
    Definition1383.definition,
    Definition1384.definition,
    Definition1385.definition,
    Definition1386.definition,
    Definition1387.definition,
    Definition1388.definition,
    Definition1389.definition,
    Definition1390.definition,
    Definition1391.definition,
    Definition1392.definition,
    Definition1393.definition,
    Definition1394.definition,
    Definition1395.definition,
    Definition1396.definition,
    Definition1397.definition,
    Definition1398.definition,
    Definition1399.definition,
    Definition1400.definition,
    Definition1401.definition,
    Definition1402.definition,
    Definition1403.definition,
    Definition1404.definition,
    Definition1405.definition,
    Definition1406.definition,
    Definition1407.definition,
    Definition1408.definition,
    Definition1409.definition,
    Definition1410.definition,
    Definition1411.definition,
    Definition1412.definition,
    Definition1413.definition,
    Definition1414.definition,
    Definition1415.definition,
    Definition1416.definition,
    Definition1417.definition,
    Definition1418.definition,
    Definition1419.definition,
    Definition1420.definition,
    Definition1421.definition,
    Definition1422.definition,
    Definition1423.definition,
    Definition1424.definition,
    Definition1425.definition,
    Definition1426.definition,
    Definition1427.definition,
    Definition1428.definition,
    Definition1429.definition,
    Definition1430.definition,
    Definition1431.definition,
    Definition1432.definition,
    Definition1433.definition,
    Definition1434.definition,
    Definition1435.definition,
    Definition1436.definition,
    Definition1437.definition,
    Definition1438.definition,
    Definition1439.definition,
    Definition1440.definition,
    Definition1441.definition,
    Definition1442.definition,
    Definition1443.definition,
    Definition1444.definition,
    Definition1445.definition,
    Definition1446.definition,
    Definition1447.definition,
    Definition1448.definition,
    Definition1449.definition,
    Definition1450.definition,
    Definition1451.definition,
    Definition1452.definition,
    Definition1453.definition,
    Definition1454.definition,
    Definition1455.definition,
    Definition1456.definition,
    Definition1457.definition,
    Definition1458.definition,
    Definition1459.definition,
    Definition1460.definition,
    Definition1461.definition,
    Definition1462.definition,
    Definition1463.definition,
    Definition1464.definition,
    Definition1465.definition,
    Definition1466.definition,
    Definition1467.definition,
    Definition1468.definition,
    Definition1469.definition,
    Definition1470.definition,
    Definition1471.definition,
    Definition1472.definition,
    Definition1473.definition,
    Definition1474.definition,
    Definition1475.definition,
    Definition1476.definition,
    Definition1477.definition,
    Definition1478.definition,
    Definition1479.definition,
    Definition1480.definition,
    Definition1481.definition,
    Definition1482.definition,
    Definition1483.definition,
    Definition1484.definition,
    Definition1485.definition,
    Definition1486.definition,
    Definition1487.definition,
    Definition1488.definition,
    Definition1489.definition,
    Definition1490.definition,
    Definition1491.definition,
    Definition1492.definition,
    Definition1493.definition,
    Definition1494.definition,
    Definition1495.definition,
    Definition1496.definition,
    Definition1497.definition,
    Definition1498.definition,
    Definition1499.definition,
    Definition1500.definition,
    Definition1501.definition,
    Definition1502.definition,
    Definition1503.definition,
    Definition1504.definition,
    Definition1505.definition,
    Definition1506.definition,
    Definition1507.definition,
    Definition1508.definition,
    Definition1509.definition,
    Definition1510.definition,
    Definition1511.definition,
    Definition1512.definition,
    Definition1513.definition,
    Definition1514.definition,
    Definition1515.definition,
    Definition1516.definition,
    Definition1517.definition,
    Definition1518.definition,
    Definition1519.definition,
    Definition1520.definition,
    Definition1521.definition,
    Definition1522.definition,
    Definition1523.definition,
    Definition1524.definition,
    Definition1525.definition,
    Definition1526.definition,
    Definition1527.definition,
    Definition1528.definition,
    Definition1529.definition,
    Definition1530.definition,
    Definition1531.definition,
    Definition1532.definition,
    Definition1533.definition,
    Definition1534.definition,
    Definition1535.definition,
    Definition1536.definition,
    Definition1537.definition,
    Definition1538.definition,
    Definition1539.definition,
    Definition1540.definition,
    Definition1541.definition,
    Definition1542.definition,
    Definition1543.definition,
    Definition1544.definition,
    Definition1545.definition,
    Definition1546.definition,
    Definition1547.definition,
    Definition1548.definition,
    Definition1549.definition,
    Definition1550.definition,
    Definition1551.definition,
    Definition1552.definition,
    Definition1553.definition,
    Definition1554.definition,
    Definition1555.definition,
    Definition1556.definition,
    Definition1557.definition,
    Definition1558.definition,
    Definition1559.definition,
    Definition1560.definition,
    Definition1561.definition,
    Definition1562.definition,
    Definition1563.definition,
    Definition1564.definition,
    Definition1565.definition,
    Definition1566.definition,
    Definition1567.definition,
    Definition1568.definition,
    Definition1569.definition,
    Definition1570.definition,
    Definition1571.definition,
    Definition1572.definition,
    Definition1573.definition,
    Definition1574.definition,
    Definition1575.definition,
    Definition1576.definition,
    Definition1577.definition,
    Definition1578.definition,
    Definition1579.definition,
    Definition1580.definition,
    Definition1581.definition,
    Definition1582.definition,
    Definition1583.definition,
    Definition1584.definition,
    Definition1585.definition,
    Definition1586.definition,
    Definition1587.definition,
    Definition1588.definition,
    Definition1589.definition,
    Definition1590.definition,
    Definition1591.definition,
    Definition1592.definition,
    Definition1593.definition,
    Definition1594.definition,
    Definition1595.definition,
    Definition1596.definition,
    Definition1597.definition,
    Definition1598.definition,
    Definition1599.definition,
    Definition1600.definition,
    Definition1601.definition,
    Definition1602.definition,
    Definition1603.definition,
    Definition1604.definition,
    Definition1605.definition,
    Definition1606.definition,
    Definition1607.definition,
    Definition1608.definition,
    Definition1609.definition,
    Definition1610.definition,
    Definition1611.definition,
    Definition1612.definition,
    Definition1613.definition,
    Definition1614.definition,
    Definition1615.definition,
    Definition1616.definition,
    Definition1617.definition,
    Definition1618.definition,
    Definition1619.definition,
    Definition1620.definition,
    Definition1621.definition,
    Definition1622.definition,
    Definition1623.definition,
    Definition1624.definition,
    Definition1625.definition,
    Definition1626.definition,
    Definition1627.definition,
    Definition1628.definition,
    Definition1629.definition,
    Definition1630.definition,
    Definition1631.definition,
    Definition1632.definition,
    Definition1633.definition,
    Definition1634.definition,
    Definition1635.definition,
    Definition1636.definition,
    Definition1637.definition,
    Definition1638.definition,
    Definition1639.definition,
    Definition1640.definition,
    Definition1641.definition,
    Definition1642.definition,
    Definition1643.definition,
    Definition1644.definition,
    Definition1645.definition,
    Definition1646.definition,
    Definition1647.definition,
    Definition1648.definition,
    Definition1649.definition,
    Definition1650.definition,
    Definition1651.definition,
    Definition1652.definition,
    Definition1653.definition,
    Definition1654.definition,
    Definition1655.definition,
    Definition1656.definition,
    Definition1657.definition,
    Definition1658.definition,
    Definition1659.definition,
    Definition1660.definition,
    Definition1661.definition,
    Definition1662.definition,
    Definition1663.definition,
    Definition1664.definition,
    Definition1665.definition,
    Definition1666.definition,
    Definition1667.definition,
    Definition1668.definition,
    Definition1669.definition,
    Definition1670.definition,
    Definition1671.definition,
    Definition1672.definition,
    Definition1673.definition,
    Definition1674.definition,
    Definition1675.definition,
    Definition1676.definition,
    Definition1677.definition,
    Definition1678.definition,
    Definition1679.definition,
    Definition1680.definition,
    Definition1681.definition,
    Definition1682.definition,
    Definition1683.definition,
    Definition1684.definition,
    Definition1685.definition,
    Definition1686.definition,
    Definition1687.definition,
    Definition1688.definition,
    Definition1689.definition,
    Definition1690.definition,
    Definition1691.definition,
    Definition1692.definition,
    Definition1693.definition,
    Definition1694.definition,
    Definition1695.definition,
    Definition1696.definition,
    Definition1697.definition,
    Definition1698.definition,
    Definition1699.definition,
    Definition1700.definition,
    Definition1701.definition,
    Definition1702.definition,
    Definition1703.definition,
    Definition1704.definition,
    Definition1705.definition,
    Definition1706.definition,
    Definition1707.definition,
    Definition1708.definition,
    Definition1709.definition,
    Definition1710.definition,
    Definition1711.definition,
    Definition1712.definition,
    Definition1713.definition,
    Definition1714.definition,
    Definition1715.definition,
    Definition1716.definition,
    Definition1717.definition,
    Definition1718.definition,
    Definition1719.definition,
    Definition1720.definition,
    Definition1721.definition,
    Definition1722.definition,
    Definition1723.definition,
    Definition1724.definition,
    Definition1725.definition,
    Definition1726.definition,
    Definition1727.definition,
    Definition1728.definition,
    Definition1729.definition,
    Definition1730.definition,
    Definition1731.definition,
    Definition1732.definition,
    Definition1733.definition,
    Definition1734.definition,
    Definition1735.definition,
    Definition1736.definition,
    Definition1737.definition,
    Definition1738.definition,
    Definition1739.definition,
    Definition1740.definition,
    Definition1741.definition,
    Definition1742.definition,
    Definition1743.definition,
    Definition1744.definition,
    Definition1745.definition,
    Definition1746.definition,
    Definition1747.definition,
    Definition1748.definition,
    Definition1749.definition,
    Definition1750.definition,
    Definition1751.definition,
    Definition1752.definition,
    Definition1753.definition,
    Definition1754.definition,
    Definition1755.definition,
    Definition1756.definition,
    Definition1757.definition,
    Definition1758.definition,
    Definition1759.definition,
    Definition1760.definition,
    Definition1761.definition,
    Definition1762.definition,
    Definition1763.definition,
    Definition1764.definition,
    Definition1765.definition,
    Definition1766.definition,
    Definition1767.definition,
    Definition1768.definition,
    Definition1769.definition,
    Definition1770.definition,
    Definition1771.definition,
    Definition1772.definition,
    Definition1773.definition,
    Definition1774.definition,
    Definition1775.definition,
    Definition1776.definition,
    Definition1777.definition,
    Definition1778.definition,
    Definition1779.definition,
    Definition1780.definition,
    Definition1781.definition,
    Definition1782.definition,
    Definition1783.definition,
    Definition1784.definition,
    Definition1785.definition,
    Definition1786.definition,
    Definition1787.definition,
    Definition1788.definition,
    Definition1789.definition,
    Definition1790.definition,
    Definition1791.definition,
    Definition1792.definition,
    Definition1793.definition,
    Definition1794.definition,
    Definition1795.definition,
    Definition1796.definition,
    Definition1797.definition,
    Definition1798.definition,
    Definition1799.definition,
    Definition1800.definition,
    Definition1801.definition,
    Definition1802.definition,
    Definition1803.definition,
    Definition1804.definition,
    Definition1805.definition,
    Definition1806.definition,
    Definition1807.definition,
    Definition1808.definition,
    Definition1809.definition,
    Definition1810.definition,
    Definition1811.definition,
    Definition1812.definition,
    Definition1813.definition,
    Definition1814.definition,
    Definition1815.definition,
    Definition1816.definition,
    Definition1817.definition,
    Definition1818.definition,
    Definition1819.definition,
    Definition1820.definition,
    Definition1821.definition,
    Definition1822.definition,
    Definition1823.definition,
    Definition1824.definition,
    Definition1825.definition,
    Definition1826.definition,
    Definition1827.definition,
    Definition1828.definition,
    Definition1829.definition,
    Definition1830.definition,
    Definition1831.definition,
    Definition1832.definition,
    Definition1833.definition,
    Definition1834.definition,
    Definition1835.definition,
    Definition1836.definition,
    Definition1837.definition,
    Definition1838.definition,
    Definition1839.definition,
    Definition1840.definition,
    Definition1841.definition,
    Definition1842.definition,
    Definition1843.definition,
    Definition1844.definition,
    Definition1845.definition,
    Definition1846.definition,
    Definition1847.definition,
    Definition1848.definition,
    Definition1849.definition,
    Definition1850.definition,
    Definition1851.definition,
    Definition1852.definition,
    Definition1853.definition,
    Definition1854.definition,
    Definition1855.definition,
    Definition1856.definition,
    Definition1857.definition,
    Definition1858.definition,
    Definition1859.definition,
    Definition1860.definition,
    Definition1861.definition,
    Definition1862.definition,
    Definition1863.definition,
    Definition1864.definition,
    Definition1865.definition,
    Definition1866.definition,
    Definition1867.definition,
    Definition1868.definition,
    Definition1869.definition,
    Definition1870.definition,
    Definition1871.definition,
    Definition1872.definition,
    Definition1873.definition,
    Definition1874.definition,
    Definition1875.definition,
    Definition1876.definition,
    Definition1877.definition,
    Definition1878.definition,
    Definition1879.definition,
    Definition1880.definition,
    Definition1881.definition,
    Definition1882.definition,
    Definition1883.definition,
    Definition1884.definition,
    Definition1885.definition,
    Definition1886.definition,
    Definition1887.definition,
    Definition1888.definition,
    Definition1889.definition,
    Definition1890.definition,
    Definition1891.definition,
    Definition1892.definition,
    Definition1893.definition,
    Definition1894.definition,
    Definition1895.definition,
    Definition1896.definition,
    Definition1897.definition,
    Definition1898.definition,
    Definition1899.definition,
    Definition1900.definition,
    Definition1901.definition,
    Definition1902.definition,
    Definition1903.definition,
    Definition1904.definition,
    Definition1905.definition,
    Definition1906.definition,
    Definition1907.definition,
    Definition1908.definition,
    Definition1909.definition,
    Definition1910.definition,
    Definition1911.definition,
    Definition1912.definition,
    Definition1913.definition,
    Definition1914.definition,
    Definition1915.definition,
    Definition1916.definition,
    Definition1917.definition,
    Definition1918.definition,
    Definition1919.definition,
    Definition1920.definition,
    Definition1921.definition,
    Definition1922.definition,
    Definition1923.definition,
    Definition1924.definition,
    Definition1925.definition,
    Definition1926.definition,
    Definition1927.definition,
    Definition1928.definition,
    Definition1929.definition,
    Definition1930.definition,
    Definition1931.definition,
    Definition1932.definition,
    Definition1933.definition,
    Definition1934.definition,
    Definition1935.definition,
    Definition1936.definition,
    Definition1937.definition,
    Definition1938.definition,
    Definition1939.definition,
    Definition1940.definition,
    Definition1941.definition,
    Definition1942.definition,
    Definition1943.definition,
    Definition1944.definition,
    Definition1945.definition,
    Definition1946.definition,
    Definition1947.definition,
    Definition1948.definition,
    Definition1949.definition,
    Definition1950.definition,
    Definition1951.definition,
    Definition1952.definition,
    Definition1953.definition,
    Definition1954.definition,
    Definition1955.definition,
    Definition1956.definition,
    Definition1957.definition,
    Definition1958.definition,
    Definition1959.definition,
    Definition1960.definition,
    Definition1961.definition,
    Definition1962.definition,
    Definition1963.definition,
    Definition1964.definition,
    Definition1965.definition,
    Definition1966.definition,
    Definition1967.definition,
    Definition1968.definition,
    Definition1969.definition,
    Definition1970.definition,
    Definition1971.definition,
    Definition1972.definition,
    Definition1973.definition,
    Definition1974.definition,
    Definition1975.definition,
    Definition1976.definition,
    Definition1977.definition,
    Definition1978.definition,
    Definition1979.definition,
    Definition1980.definition,
    Definition1981.definition,
    Definition1982.definition,
    Definition1983.definition,
    Definition1984.definition,
    Definition1985.definition,
    Definition1986.definition,
    Definition1987.definition,
    Definition1988.definition,
    Definition1989.definition,
    Definition1990.definition,
    Definition1991.definition,
    Definition1992.definition,
    Definition1993.definition,
    Definition1994.definition,
    Definition1995.definition,
    Definition1996.definition,
    Definition1997.definition,
    Definition1998.definition,
    Definition1999.definition,
    Definition2000.definition,
    Definition2001.definition,
    Definition2002.definition,
    Definition2003.definition,
    Definition2004.definition,
    Definition2005.definition,
    Definition2006.definition,
    Definition2007.definition,
    Definition2008.definition,
    Definition2009.definition,
    Definition2010.definition,
    Definition2011.definition,
    Definition2012.definition,
    Definition2013.definition,
    Definition2014.definition,
    Definition2015.definition,
    Definition2016.definition,
    Definition2017.definition,
    Definition2018.definition,
    Definition2019.definition,
    Definition2020.definition,
    Definition2021.definition,
    Definition2022.definition,
    Definition2023.definition,
    Definition2024.definition,
    Definition2025.definition,
    Definition2026.definition,
    Definition2027.definition,
    Definition2028.definition,
    Definition2029.definition,
    Definition2030.definition,
    Definition2031.definition,
    Definition2032.definition,
    Definition2033.definition,
    Definition2034.definition,
    Definition2035.definition,
    Definition2036.definition,
    Definition2037.definition,
    Definition2038.definition,
    Definition2039.definition,
    Definition2040.definition,
    Definition2041.definition,
    Definition2042.definition,
    Definition2043.definition,
    Definition2044.definition,
    Definition2045.definition,
    Definition2046.definition,
    Definition2047.definition,
    Definition2048.definition,
    Definition2049.definition,
    Definition2050.definition,
    Definition2051.definition,
    Definition2052.definition,
    Definition2053.definition,
    Definition2054.definition,
    Definition2055.definition,
    Definition2056.definition,
    Definition2057.definition,
    Definition2058.definition,
    Definition2059.definition,
    Definition2060.definition,
    Definition2061.definition,
    Definition2062.definition,
    Definition2063.definition,
    Definition2064.definition,
    Definition2065.definition,
    Definition2066.definition,
    Definition2067.definition,
    Definition2068.definition,
    Definition2069.definition,
    Definition2070.definition,
    Definition2071.definition,
    Definition2072.definition,
    Definition2073.definition,
    Definition2074.definition,
    Definition2075.definition,
    Definition2076.definition,
    Definition2077.definition,
    Definition2078.definition,
    Definition2079.definition,
    Definition2080.definition,
    Definition2081.definition,
    Definition2082.definition,
    Definition2083.definition,
    Definition2084.definition,
    Definition2085.definition,
    Definition2086.definition,
    Definition2087.definition,
    Definition2088.definition,
    Definition2089.definition,
    Definition2090.definition,
    Definition2091.definition,
    Definition2092.definition,
    Definition2093.definition,
    Definition2094.definition,
    Definition2095.definition,
    Definition2096.definition,
    Definition2097.definition,
    Definition2098.definition,
    Definition2099.definition,
    Definition2100.definition,
    Definition2101.definition,
    Definition2102.definition,
    Definition2103.definition,
    Definition2104.definition,
    Definition2105.definition,
    Definition2106.definition,
    Definition2107.definition,
    Definition2108.definition,
    Definition2109.definition,
    Definition2110.definition,
    Definition2111.definition,
    Definition2112.definition,
    Definition2113.definition,
    Definition2114.definition,
    Definition2115.definition,
    Definition2116.definition,
    Definition2117.definition,
    Definition2118.definition,
    Definition2119.definition,
    Definition2120.definition,
    Definition2121.definition,
    Definition2122.definition,
    Definition2123.definition,
    Definition2124.definition,
    Definition2125.definition,
    Definition2126.definition,
    Definition2127.definition,
    Definition2128.definition,
    Definition2129.definition,
    Definition2130.definition,
    Definition2131.definition,
    Definition2132.definition,
    Definition2133.definition,
    Definition2134.definition,
    Definition2135.definition,
    Definition2136.definition,
    Definition2137.definition,
    Definition2138.definition,
    Definition2139.definition,
    Definition2140.definition,
    Definition2141.definition,
    Definition2142.definition,
    Definition2143.definition,
    Definition2144.definition,
    Definition2145.definition,
    Definition2146.definition,
    Definition2147.definition,
    Definition2148.definition,
    Definition2149.definition,
    Definition2150.definition,
    Definition2151.definition,
    Definition2152.definition,
    Definition2153.definition,
    Definition2154.definition,
    Definition2155.definition,
    Definition2156.definition,
    Definition2157.definition,
    Definition2158.definition,
    Definition2159.definition,
    Definition2160.definition,
    Definition2161.definition,
    Definition2162.definition,
    Definition2163.definition,
    Definition2164.definition,
    Definition2165.definition,
    Definition2166.definition,
    Definition2167.definition,
    Definition2168.definition,
    Definition2169.definition,
    Definition2170.definition,
    Definition2171.definition,
    Definition2172.definition,
    Definition2173.definition,
    Definition2174.definition,
    Definition2175.definition,
    Definition2176.definition,
    Definition2177.definition,
    Definition2178.definition,
    Definition2179.definition,
    Definition2180.definition,
    Definition2181.definition,
    Definition2182.definition,
    Definition2183.definition,
    Definition2184.definition,
    Definition2185.definition,
    Definition2186.definition,
    Definition2187.definition,
    Definition2188.definition,
    Definition2189.definition,
    Definition2190.definition,
    Definition2191.definition,
    Definition2192.definition,
    Definition2193.definition,
    Definition2194.definition,
    Definition2195.definition,
    Definition2196.definition,
    Definition2197.definition,
    Definition2198.definition,
    Definition2199.definition,
    Definition2200.definition,
    Definition2201.definition,
    Definition2202.definition,
    Definition2203.definition,
    Definition2204.definition,
    Definition2205.definition,
    Definition2206.definition,
    Definition2207.definition,
    Definition2208.definition,
    Definition2209.definition,
    Definition2210.definition,
    Definition2211.definition,
    Definition2212.definition,
    Definition2213.definition,
    Definition2214.definition,
    Definition2215.definition,
    Definition2216.definition,
    Definition2217.definition,
    Definition2218.definition,
    Definition2219.definition,
    Definition2220.definition,
    Definition2221.definition,
    Definition2222.definition,
    Definition2223.definition,
    Definition2224.definition,
    Definition2225.definition,
    Definition2226.definition,
    Definition2227.definition,
    Definition2228.definition,
    Definition2229.definition,
    Definition2230.definition,
    Definition2231.definition,
    Definition2232.definition,
    Definition2233.definition,
    Definition2234.definition,
    Definition2235.definition,
    Definition2236.definition,
    Definition2237.definition,
    Definition2238.definition,
    Definition2239.definition,
    Definition2240.definition,
    Definition2241.definition,
    Definition2242.definition,
    Definition2243.definition,
    Definition2244.definition,
    Definition2245.definition,
    Definition2246.definition,
    Definition2247.definition,
    Definition2248.definition,
    Definition2249.definition,
    Definition2250.definition,
    Definition2251.definition,
    Definition2252.definition,
    Definition2253.definition,
    Definition2254.definition,
    Definition2255.definition,
    Definition2256.definition,
    Definition2257.definition,
    Definition2258.definition,
    Definition2259.definition,
    Definition2260.definition,
    Definition2261.definition,
    Definition2262.definition,
    Definition2263.definition,
    Definition2264.definition,
    Definition2265.definition,
    Definition2266.definition,
    Definition2267.definition,
    Definition2268.definition,
    Definition2269.definition,
    Definition2270.definition,
    Definition2271.definition,
    Definition2272.definition,
    Definition2273.definition,
    Definition2274.definition,
    Definition2275.definition,
    Definition2276.definition,
    Definition2277.definition,
    Definition2278.definition,
    Definition2279.definition,
    Definition2280.definition,
    Definition2281.definition,
    Definition2282.definition,
    Definition2283.definition,
    Definition2284.definition,
    Definition2285.definition,
    Definition2286.definition,
    Definition2287.definition,
    Definition2288.definition,
    Definition2289.definition,
    Definition2290.definition,
    Definition2291.definition,
    Definition2292.definition,
    Definition2293.definition,
    Definition2294.definition,
    Definition2295.definition,
    Definition2296.definition,
    Definition2297.definition,
    Definition2298.definition,
    Definition2299.definition,
    Definition2300.definition,
    Definition2301.definition,
    Definition2302.definition,
    Definition2303.definition,
    Definition2304.definition,
    Definition2305.definition,
    Definition2306.definition,
    Definition2307.definition,
    Definition2308.definition,
    Definition2309.definition,
    Definition2310.definition,
    Definition2311.definition,
    Definition2312.definition,
    Definition2313.definition,
    Definition2314.definition,
    Definition2315.definition,
    Definition2316.definition,
    Definition2317.definition,
    Definition2318.definition,
    Definition2319.definition,
    Definition2320.definition,
    Definition2321.definition,
    Definition2322.definition,
    Definition2323.definition,
    Definition2324.definition,
    Definition2325.definition,
    Definition2326.definition,
    Definition2327.definition,
    Definition2328.definition,
    Definition2329.definition,
    Definition2330.definition,
    Definition2331.definition,
    Definition2332.definition,
    Definition2333.definition,
    Definition2334.definition,
    Definition2335.definition,
    Definition2336.definition,
    Definition2337.definition,
    Definition2338.definition,
    Definition2339.definition,
    Definition2340.definition,
    Definition2341.definition,
    Definition2342.definition,
    Definition2343.definition,
    Definition2344.definition,
    Definition2345.definition,
    Definition2346.definition,
    Definition2347.definition,
    Definition2348.definition,
    Definition2349.definition,
    Definition2350.definition,
    Definition2351.definition,
    Definition2352.definition,
    Definition2353.definition,
    Definition2354.definition,
    Definition2355.definition,
    Definition2356.definition,
    Definition2357.definition,
    Definition2358.definition,
    Definition2359.definition,
    Definition2360.definition,
    Definition2361.definition,
    Definition2362.definition,
    Definition2363.definition,
    Definition2364.definition,
    Definition2365.definition,
    Definition2366.definition,
    Definition2367.definition,
    Definition2368.definition,
    Definition2369.definition,
    Definition2370.definition,
    Definition2371.definition,
    Definition2372.definition,
    Definition2373.definition,
    Definition2374.definition,
    Definition2375.definition,
    Definition2376.definition,
    Definition2377.definition,
    Definition2378.definition,
    Definition2379.definition,
    Definition2380.definition,
    Definition2381.definition,
    Definition2382.definition,
    Definition2383.definition,
    Definition2384.definition,
    Definition2385.definition,
    Definition2386.definition,
    Definition2387.definition,
    Definition2388.definition,
    Definition2389.definition,
    Definition2390.definition,
    Definition2391.definition,
    Definition2392.definition,
    Definition2393.definition,
    Definition2394.definition,
    Definition2395.definition,
    Definition2396.definition,
    Definition2397.definition,
    Definition2398.definition,
    Definition2399.definition,
    Definition2400.definition,
    Definition2401.definition,
    Definition2402.definition,
    Definition2403.definition,
    Definition2404.definition,
    Definition2405.definition,
    Definition2406.definition,
    Definition2407.definition,
    Definition2408.definition,
    Definition2409.definition,
    Definition2410.definition,
    Definition2411.definition,
    Definition2412.definition,
    Definition2413.definition,
    Definition2414.definition,
    Definition2415.definition,
    Definition2416.definition,
    Definition2417.definition,
    Definition2418.definition,
    Definition2419.definition,
    Definition2420.definition,
    Definition2421.definition,
    Definition2422.definition,
    Definition2423.definition,
    Definition2424.definition,
    Definition2425.definition,
    Definition2426.definition,
    Definition2427.definition,
    Definition2428.definition,
    Definition2429.definition,
    Definition2430.definition,
    Definition2431.definition,
    Definition2432.definition,
    Definition2433.definition,
    Definition2434.definition,
    Definition2435.definition,
    Definition2436.definition,
    Definition2437.definition,
    Definition2438.definition,
    Definition2439.definition,
    Definition2440.definition,
    Definition2441.definition,
    Definition2442.definition,
    Definition2443.definition,
    Definition2444.definition,
    Definition2445.definition,
    Definition2446.definition,
    Definition2447.definition,
    Definition2448.definition,
    Definition2449.definition,
    Definition2450.definition,
    Definition2451.definition,
    Definition2452.definition,
    Definition2453.definition,
    Definition2454.definition,
    Definition2455.definition,
    Definition2456.definition,
    Definition2457.definition,
    Definition2458.definition,
    Definition2459.definition,
    Definition2460.definition,
    Definition2461.definition,
    Definition2462.definition,
    Definition2463.definition,
    Definition2464.definition,
    Definition2465.definition,
    Definition2466.definition,
    Definition2467.definition,
    Definition2468.definition,
    Definition2469.definition,
    Definition2470.definition,
    Definition2471.definition,
    Definition2472.definition,
    Definition2473.definition,
    Definition2474.definition,
    Definition2475.definition,
    Definition2476.definition,
    Definition2477.definition,
    Definition2478.definition,
    Definition2479.definition,
    Definition2480.definition,
    Definition2481.definition,
    Definition2482.definition,
    Definition2483.definition,
    Definition2484.definition,
    Definition2485.definition,
    Definition2486.definition,
    Definition2487.definition,
    Definition2488.definition,
    Definition2489.definition,
    Definition2490.definition,
    Definition2491.definition,
    Definition2492.definition,
    Definition2493.definition,
    Definition2494.definition,
    Definition2495.definition,
    Definition2496.definition,
    Definition2497.definition,
    Definition2498.definition,
    Definition2499.definition,
    Definition2500.definition,
    Definition2501.definition,
    Definition2502.definition,
    Definition2503.definition,
    Definition2504.definition,
    Definition2505.definition,
    Definition2506.definition,
    Definition2507.definition,
    Definition2508.definition,
    Definition2509.definition,
    Definition2510.definition,
    Definition2511.definition,
    Definition2512.definition,
    Definition2513.definition,
    Definition2514.definition,
    Definition2515.definition,
    Definition2516.definition,
    Definition2517.definition,
    Definition2518.definition,
    Definition2519.definition,
    Definition2520.definition,
    Definition2521.definition,
    Definition2522.definition,
    Definition2523.definition,
    Definition2524.definition,
    Definition2525.definition,
    Definition2526.definition,
    Definition2527.definition,
    Definition2528.definition,
    Definition2529.definition,
    Definition2530.definition,
    Definition2531.definition,
    Definition2532.definition,
    Definition2533.definition,
    Definition2534.definition,
    Definition2535.definition,
    Definition2536.definition,
    Definition2537.definition,
    Definition2538.definition,
    Definition2539.definition,
    Definition2540.definition,
    Definition2541.definition,
    Definition2542.definition,
    Definition2543.definition,
    Definition2544.definition,
    Definition2545.definition,
    Definition2546.definition,
    Definition2547.definition,
    Definition2548.definition,
    Definition2549.definition,
    Definition2550.definition,
    Definition2551.definition,
    Definition2552.definition,
    Definition2553.definition,
    Definition2554.definition,
    Definition2555.definition,
    Definition2556.definition,
    Definition2557.definition,
    Definition2558.definition,
    Definition2559.definition,
    Definition2560.definition,
    Definition2561.definition,
    Definition2562.definition,
    Definition2563.definition,
    Definition2564.definition,
    Definition2565.definition,
    Definition2566.definition,
    Definition2567.definition,
    Definition2568.definition,
    Definition2569.definition,
    Definition2570.definition,
    Definition2571.definition,
    Definition2572.definition,
    Definition2573.definition,
    Definition2574.definition,
    Definition2575.definition,
    Definition2576.definition,
    Definition2577.definition,
    Definition2578.definition,
    Definition2579.definition,
    Definition2580.definition,
    Definition2581.definition,
    Definition2582.definition,
    Definition2583.definition,
    Definition2584.definition,
    Definition2585.definition,
    Definition2586.definition,
    Definition2587.definition,
    Definition2588.definition,
    Definition2589.definition,
    Definition2590.definition,
    Definition2591.definition,
    Definition2592.definition,
    Definition2593.definition,
    Definition2594.definition,
    Definition2595.definition,
    Definition2596.definition,
    Definition2597.definition,
    Definition2598.definition,
    Definition2599.definition,
    Definition2600.definition,
    Definition2601.definition,
    Definition2602.definition,
    Definition2603.definition,
    Definition2604.definition,
    Definition2605.definition,
    Definition2606.definition,
    Definition2607.definition,
    Definition2608.definition,
    Definition2609.definition,
    Definition2610.definition,
    Definition2611.definition,
    Definition2612.definition,
    Definition2613.definition,
    Definition2614.definition,
    Definition2615.definition,
    Definition2616.definition,
    Definition2617.definition,
    Definition2618.definition,
    Definition2619.definition,
    Definition2620.definition,
    Definition2621.definition,
    Definition2622.definition,
    Definition2623.definition,
    Definition2624.definition,
    Definition2625.definition,
    Definition2626.definition,
    Definition2627.definition,
    Definition2628.definition,
    Definition2629.definition,
    Definition2630.definition,
    Definition2631.definition,
    Definition2632.definition,
    Definition2633.definition,
    Definition2634.definition,
    Definition2635.definition,
    Definition2636.definition,
    Definition2637.definition,
    Definition2638.definition,
    Definition2639.definition,
    Definition2640.definition,
    Definition2641.definition,
    Definition2642.definition,
    Definition2643.definition,
    Definition2644.definition,
    Definition2645.definition,
    Definition2646.definition,
    Definition2647.definition,
    Definition2648.definition,
    Definition2649.definition,
    Definition2650.definition,
    Definition2651.definition,
    Definition2652.definition,
    Definition2653.definition,
    Definition2654.definition,
    Definition2655.definition,
    Definition2656.definition,
    Definition2657.definition,
    Definition2658.definition,
    Definition2659.definition,
    Definition2660.definition,
    Definition2661.definition,
    Definition2662.definition,
    Definition2663.definition,
    Definition2664.definition,
    Definition2665.definition,
    Definition2666.definition,
    Definition2667.definition,
    Definition2668.definition,
    Definition2669.definition,
    Definition2670.definition,
    Definition2671.definition,
    Definition2672.definition,
    Definition2673.definition,
    Definition2674.definition,
    Definition2675.definition,
    Definition2676.definition,
    Definition2677.definition,
    Definition2678.definition,
    Definition2679.definition,
    Definition2680.definition,
    Definition2681.definition,
    Definition2682.definition,
    Definition2683.definition,
    Definition2684.definition,
    Definition2685.definition,
    Definition2686.definition,
    Definition2687.definition,
    Definition2688.definition,
    Definition2689.definition,
    Definition2690.definition,
    Definition2691.definition,
    Definition2692.definition,
    Definition2693.definition,
    Definition2694.definition,
    Definition2695.definition,
    Definition2696.definition,
    Definition2697.definition,
    Definition2698.definition,
    Definition2699.definition,
    Definition2700.definition,
    Definition2701.definition,
    Definition2702.definition,
    Definition2703.definition,
    Definition2704.definition,
    Definition2705.definition,
    Definition2706.definition,
    Definition2707.definition,
    Definition2708.definition,
    Definition2709.definition,
    Definition2710.definition,
    Definition2711.definition,
    Definition2712.definition,
    Definition2713.definition,
    Definition2714.definition,
    Definition2715.definition,
    Definition2716.definition,
    Definition2717.definition,
    Definition2718.definition,
    Definition2719.definition,
    Definition2720.definition,
    Definition2721.definition,
    Definition2722.definition,
    Definition2723.definition,
    Definition2724.definition,
    Definition2725.definition,
    Definition2726.definition,
    Definition2727.definition,
    Definition2728.definition,
    Definition2729.definition,
    Definition2730.definition,
    Definition2731.definition,
    Definition2732.definition,
    Definition2733.definition,
    Definition2734.definition,
    Definition2735.definition,
    Definition2736.definition,
    Definition2737.definition,
    Definition2738.definition,
    Definition2739.definition,
    Definition2740.definition,
    Definition2741.definition,
    Definition2742.definition,
    Definition2743.definition,
    Definition2744.definition,
    Definition2745.definition,
    Definition2746.definition,
    Definition2747.definition,
    Definition2748.definition,
    Definition2749.definition,
    Definition2750.definition,
    Definition2751.definition,
    Definition2752.definition,
    Definition2753.definition,
    Definition2754.definition,
    Definition2755.definition,
    Definition2756.definition,
    Definition2757.definition,
    Definition2758.definition,
    Definition2759.definition,
    Definition2760.definition,
    Definition2761.definition,
    Definition2762.definition,
    Definition2763.definition,
    Definition2764.definition,
    Definition2765.definition,
    Definition2766.definition,
    Definition2767.definition,
    Definition2768.definition,
    Definition2769.definition,
    Definition2770.definition,
    Definition2771.definition,
    Definition2772.definition,
    Definition2773.definition,
    Definition2774.definition,
    Definition2775.definition,
    Definition2776.definition,
    Definition2777.definition,
    Definition2778.definition,
    Definition2779.definition,
    Definition2780.definition,
    Definition2781.definition,
    Definition2782.definition,
    Definition2783.definition,
    Definition2784.definition,
    Definition2785.definition,
    Definition2786.definition,
    Definition2787.definition,
    Definition2788.definition,
    Definition2789.definition,
    Definition2790.definition,
    Definition2791.definition,
    Definition2792.definition,
    Definition2793.definition,
    Definition2794.definition,
    Definition2795.definition,
    Definition2796.definition,
    Definition2797.definition,
    Definition2798.definition,
    Definition2799.definition,
    Definition2800.definition,
    Definition2801.definition,
    Definition2802.definition,
    Definition2803.definition,
    Definition2804.definition,
    Definition2805.definition,
    Definition2806.definition,
    Definition2807.definition,
    Definition2808.definition,
    Definition2809.definition,
    Definition2810.definition,
    Definition2811.definition,
    Definition2812.definition,
    Definition2813.definition,
    Definition2814.definition,
    Definition2815.definition,
    Definition2816.definition,
    Definition2817.definition,
    Definition2818.definition,
    Definition2819.definition,
    Definition2820.definition,
    Definition2821.definition,
    Definition2822.definition,
    Definition2823.definition,
    Definition2824.definition,
    Definition2825.definition,
    Definition2826.definition,
    Definition2827.definition,
    Definition2828.definition,
    Definition2829.definition,
    Definition2830.definition,
    Definition2831.definition,
    Definition2832.definition,
    Definition2833.definition,
    Definition2834.definition,
    Definition2835.definition,
    Definition2836.definition,
    Definition2837.definition,
    Definition2838.definition,
    Definition2839.definition,
    Definition2840.definition,
    Definition2841.definition,
    Definition2842.definition,
    Definition2843.definition,
    Definition2844.definition,
    Definition2845.definition,
    Definition2846.definition,
    Definition2847.definition,
    Definition2848.definition,
    Definition2849.definition,
    Definition2850.definition,
    Definition2851.definition,
    Definition2852.definition,
    Definition2853.definition,
    Definition2854.definition,
    Definition2855.definition,
    Definition2856.definition,
    Definition2857.definition,
    Definition2858.definition,
    Definition2859.definition,
    Definition2860.definition,
    Definition2861.definition,
    Definition2862.definition,
    Definition2863.definition,
    Definition2864.definition,
    Definition2865.definition,
    Definition2866.definition,
    Definition2867.definition,
    Definition2868.definition,
    Definition2869.definition,
    Definition2870.definition,
    Definition2871.definition,
    Definition2872.definition,
    Definition2873.definition,
    Definition2874.definition,
    Definition2875.definition,
    Definition2876.definition,
    Definition2877.definition,
    Definition2878.definition,
    Definition2879.definition,
    Definition2880.definition,
    Definition2881.definition,
    Definition2882.definition,
    Definition2883.definition,
    Definition2884.definition,
    Definition2885.definition,
    Definition2886.definition,
    Definition2887.definition,
    Definition2888.definition,
    Definition2889.definition,
    Definition2890.definition,
    Definition2891.definition,
    Definition2892.definition,
    Definition2893.definition,
    Definition2894.definition,
    Definition2895.definition,
    Definition2896.definition,
    Definition2897.definition,
    Definition2898.definition,
    Definition2899.definition,
    Definition2900.definition,
    Definition2901.definition,
    Definition2902.definition,
    Definition2903.definition,
    Definition2904.definition,
    Definition2905.definition,
    Definition2906.definition,
    Definition2907.definition,
    Definition2908.definition,
    Definition2909.definition,
    Definition2910.definition,
    Definition2911.definition,
    Definition2912.definition,
    Definition2913.definition,
    Definition2914.definition,
    Definition2915.definition,
    Definition2916.definition,
    Definition2917.definition,
    Definition2918.definition,
    Definition2919.definition,
    Definition2920.definition,
};
pub const definition_count: usize = declarations.len;
