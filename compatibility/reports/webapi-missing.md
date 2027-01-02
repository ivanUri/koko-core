# Web API còn thiếu so với WebRef

Kiểm tra trên Koko đang chạy (trang Window, HTTP localhost). Tạo lại bằng `compatibility/missing-apis.mjs`.

- Đã kiểm tra: 9717 mục (interface, thuộc tính, phương thức, hằng số).
- Có: 6170. Thiếu: 1607, trong đó 385 interface thiếu hẳn.
- Thành viên của interface thiếu hẳn (không liệt kê riêng): 1940.
- Không kiểm được vì không có tên toàn cục để hỏi: 0.
- "Có" chỉ nghĩa là tên tồn tại, không nghĩa là chạy đúng.
- Danh sách gồm cả API thử nghiệm hoặc ít trình duyệt hỗ trợ; Chrome cũng không có một phần trong số này.

## Interface có nhưng thiếu thành viên

### CSSOM

- **CSS** (13): animationWorklet, elementSources, highlights, layoutWorklet, paintWorklet, parseCommaValueList, parseDeclaration, parseDeclarationList, parseRule, parseRuleList, parseStylesheet, parseValue, parseValueList
- **CSSCounterStyleRule** (10): additiveSymbols, fallback, negative, pad, prefix, range, speakAs, suffix, symbols, system
- **FontFace** (9): ascentOverride, descentOverride, features, lineGapOverride, palettes, sizeAdjust, variationSettings, variations, width
- **FontFaceSet** (5): clear, delete, onloading, onloadingdone, onloadingerror
- **ViewTransition** (3): transitionRoot, types, waitUntil
- **VisualViewport** (3): onresize, onscroll, onscrollend
- **Screen** (2): isExtended, onchange
- **AnimationEvent** (1): animation
- **CSSContainerRule** (1): conditions
- **CSSStyleRule** (1): styleMap

### DOM

- **Element** (33): afterHTML, afterHTMLUnsafe, appendHTML, appendHTMLUnsafe, beforeHTML, beforeHTMLUnsafe, convertPointFromNode, convertQuadFromNode, convertRectFromNode, focusableAreas, getBoxQuads, getRegionFlowRanges, getSpatialNavigationContainer, matchContainer, prependHTML, prependHTMLUnsafe, regionOverset, replaceWithHTML, replaceWithHTMLUnsafe, setHTML, spatialNavigationSearch, streamAfterHTML, streamAfterHTMLUnsafe, streamAppendHTML, streamAppendHTMLUnsafe, streamBeforeHTML, streamBeforeHTMLUnsafe, streamHTML, streamHTMLUnsafe, streamPrependHTML, streamPrependHTMLUnsafe, streamReplaceWithHTML, streamReplaceWithHTMLUnsafe
- **Document** (21): convertPointFromNode, convertQuadFromNode, convertRectFromNode, getBoxQuads, measureElement, measureText, namedFlows, onfencedtreeclick, oninstallresult, onoverscrollcancel, onoverscrollchanging, onoverscrollend, onoverscrollstart, onsnapchanged, onsnapchanging, ontouchcancel, ontouchend, ontouchmove, ontouchstart, parseHTML, permissionsPolicy
- **ShadowRoot** (15): appendHTML, appendHTMLUnsafe, clonable, customElementRegistry, getAnimations, pictureInPictureElement, prependHTML, prependHTMLUnsafe, setHTML, streamAppendHTML, streamAppendHTMLUnsafe, streamHTML, streamHTMLUnsafe, streamPrependHTML, streamPrependHTMLUnsafe
- **CharacterData** (12): afterHTML, afterHTMLUnsafe, beforeHTML, beforeHTMLUnsafe, replaceWithHTML, replaceWithHTMLUnsafe, streamAfterHTML, streamAfterHTMLUnsafe, streamBeforeHTML, streamBeforeHTMLUnsafe, streamReplaceWithHTML, streamReplaceWithHTMLUnsafe
- **ProcessingInstruction** (7): getAttribute, getAttributeNames, hasAttribute, hasAttributes, removeAttribute, setAttribute, toggleAttribute
- **Text** (4): convertPointFromNode, convertQuadFromNode, convertRectFromNode, getBoxQuads
- **EventTarget** (1): when

### EVENTS

- **Touch** (12): altitudeAngle, azimuthAngle, force, pageX, pageY, radiusX, radiusY, rotationAngle, screenX, screenY, target, touchType
- **PerformanceEventTiming** (9): cancelable, paintTime, presentationTime, processingEnd, processingStart, renderTime, target, targetSelector, toJSON
- **PointerEvent** (3): getCoalescedEvents, getPredictedEvents, persistentDeviceId
- **DeviceMotionEvent** (1): requestPermission
- **DeviceOrientationEvent** (1): requestPermission
- **TouchEvent** (1): getModifierState
- **WheelEvent** (1): momentum

### FETCH

- **Request** (1): targetAddressSpace

### OTHER

- **WebGL2RenderingContext** (172): beginQuery, beginTransformFeedback, bindAttribLocation, bindBufferBase, bindBufferRange, bindFramebuffer, bindRenderbuffer, bindSampler, bindTransformFeedback, bindVertexArray, blendColor, blendEquation, blendEquationSeparate, blendFunc, blendFuncSeparate, blitFramebuffer, bufferSubData, checkFramebufferStatus, clearBufferfi, clearBufferfv, clearBufferiv, clearBufferuiv, clearDepth, clearStencil, clientWaitSync, colorMask, compressedTexImage2D, compressedTexImage3D, compressedTexSubImage2D, compressedTexSubImage3D, copyBufferSubData, copyTexImage2D, copyTexSubImage2D, copyTexSubImage3D, createQuery, createSampler, createTransformFeedback, createVertexArray, cullFace, deleteBuffer, deleteFramebuffer, deleteProgram, deleteQuery, deleteRenderbuffer, deleteSampler, deleteShader, deleteSync, deleteTexture, deleteTransformFeedback, deleteVertexArray, depthFunc, depthMask, depthRange, detachShader, disable, disableVertexAttribArray, drawArraysInstanced, drawBuffers, drawElementsInstanced, drawRangeElements, drawingBufferColorSpace, drawingBufferFormat, drawingBufferStorage, enable, endQuery, endTransformFeedback, fenceSync, finish, flush, framebufferRenderbuffer, framebufferTexture2D, framebufferTextureLayer, frontFace, generateMipmap, getActiveAttrib, getActiveUniform, getActiveUniformBlockName, getActiveUniformBlockParameter, getActiveUniforms, getAttachedShaders, getBufferParameter, getBufferSubData, getFragDataLocation, getFramebufferAttachmentParameter, getIndexedParameter, getInternalformatParameter, getQuery, getQueryParameter, getRenderbufferParameter, getSamplerParameter, getShaderSource, getSyncParameter, getTexParameter, getTransformFeedbackVarying, getUniform, getUniformBlockIndex, getUniformIndices, getVertexAttrib, getVertexAttribOffset, hint, invalidateFramebuffer, invalidateSubFramebuffer, isBuffer, isEnabled, isFramebuffer, isProgram, isQuery, isRenderbuffer, isSampler, isShader, isSync, isTexture, isTransformFeedback, isVertexArray, lineWidth, makeXRCompatible, pauseTransformFeedback, pixelStorei, polygonOffset, readBuffer, renderbufferStorage, renderbufferStorageMultisample, resumeTransformFeedback, sampleCoverage, samplerParameterf, samplerParameteri, scissor, stencilFunc, stencilFuncSeparate, stencilMask, stencilMaskSeparate, stencilOp, stencilOpSeparate, texImage3D, texParameterf, texStorage2D, texStorage3D, texSubImage2D, texSubImage3D, transformFeedbackVaryings, uniform1ui, uniform1uiv, uniform2ui, uniform2uiv, uniform3ui, uniform3uiv, uniform4ui, uniform4uiv, uniformBlockBinding, uniformMatrix2x3fv, uniformMatrix2x4fv, uniformMatrix3x2fv, uniformMatrix3x4fv, uniformMatrix4x2fv, uniformMatrix4x3fv, unpackColorSpace, validateProgram, vertexAttrib1f, vertexAttrib1fv, vertexAttrib2f, vertexAttrib2fv, vertexAttrib3f, vertexAttrib3fv, vertexAttrib4f, vertexAttrib4fv, vertexAttribDivisor, vertexAttribI4i, vertexAttribI4iv, vertexAttribI4ui, vertexAttribI4uiv, vertexAttribIPointer, waitSync
- **SVGElement** (115): blur, dataset, focus, nonce, onabort, onanimationcancel, onanimationend, onanimationiteration, onanimationstart, onauxclick, onbeforeinput, onbeforematch, onbeforetoggle, onbeforexrselect, onblur, oncancel, oncanplay, oncanplaythrough, onchange, onclick, onclose, oncommand, oncontextlost, oncontextmenu, oncontextrestored, oncopy, oncuechange, oncut, ondblclick, ondrag, ondragend, ondragenter, ondragleave, ondragover, ondragstart, ondrop, ondurationchange, onemptied, onended, onerror, onfencedtreeclick, onfocus, onformdata, ongotpointercapture, oninput, oninstallresult, oninvalid, onkeydown, onkeypress, onkeyup, onload, onloadeddata, onloadedmetadata, onloadstart, onlostpointercapture, onmousedown, onmouseenter, onmouseleave, onmousemove, onmouseout, onmouseover, onmouseup, onoverscrollcancel, onoverscrollchanging, onoverscrollend, onoverscrollstart, onpaste, onpause, onplay, onplaying, onpointercancel, onpointerdown, onpointerenter, onpointerleave, onpointermove, onpointerout, onpointerover, onpointerrawupdate, onpointerup, onprogress, onratechange, onreset, onresize, onscroll, onscrollend, onsecuritypolicyviolation, onseeked, onseeking, onselect, onselectionchange, onselectstart, onslotchange, onsnapchanged, onsnapchanging, onstalled, onsubmit, onsuspend, ontimeupdate, ontoggle, ontouchcancel, ontouchend, ontouchmove, ontouchstart, ontransitioncancel, ontransitionend, ontransitionrun, ontransitionstart, onvolumechange, onwaiting, onwebkitanimationend, onwebkitanimationiteration, onwebkitanimationstart, onwebkittransitionend, onwheel, tabIndex
- **Window** (88): alwaysOnTopPopup, blur, browser, captureEvents, clientInformation, crashReport, credentialless, documentPictureInPicture, fence, fetchLater, focus, getDigitalGoodsService, getScreenDetails, launchQueue, locationbar, maximize, menubar, minimize, moveBy, moveTo, navigate, onafterprint, onappinstalled, onbeforeinstallprompt, onbeforeprint, onbeforeunload, onbeforexrselect, ondevicemotion, ondeviceorientation, ondeviceorientationabsolute, onfencedtreeclick, ongamepadconnected, ongamepaddisconnected, oninstallresult, onlanguagechange, onmessageerror, onmouseenter, onmouseleave, onoffline, ononline, onorientationchange, onoverscrollcancel, onoverscrollchanging, onoverscrollend, onoverscrollstart, onpagehide, onpagereveal, onpageswap, onportalactivate, onsnapchanged, onsnapchanging, onstorage, ontouchcancel, ontouchend, ontouchmove, ontouchstart, onunload, onwebkitanimationend, onwebkitanimationiteration, onwebkitanimationstart, onwebkittransitionend, orientation, originAgentCluster, personalbar, portalHost, print, pushManager, queryLocalFonts, releaseEvents, requestResize, resizeBy, resizeTo, restore, screenLeft, screenTop, screenX, screenY, scrollbars, setResizable, showDirectoryPicker, showOpenFilePicker, showSaveFilePicker, status, statusbar, stop, toolManager, toolbar, viewport
- **WebGLRenderingContext** (84): bindAttribLocation, bindFramebuffer, bindRenderbuffer, blendColor, blendEquation, blendEquationSeparate, blendFunc, blendFuncSeparate, bufferSubData, checkFramebufferStatus, clearDepth, clearStencil, colorMask, compressedTexImage2D, compressedTexSubImage2D, copyTexImage2D, copyTexSubImage2D, cullFace, deleteBuffer, deleteFramebuffer, deleteProgram, deleteRenderbuffer, deleteShader, deleteTexture, depthFunc, depthMask, depthRange, detachShader, disable, disableVertexAttribArray, drawingBufferColorSpace, drawingBufferFormat, drawingBufferStorage, enable, finish, flush, framebufferRenderbuffer, framebufferTexture2D, frontFace, generateMipmap, getActiveAttrib, getActiveUniform, getAttachedShaders, getBufferParameter, getFramebufferAttachmentParameter, getRenderbufferParameter, getShaderSource, getTexParameter, getUniform, getVertexAttrib, getVertexAttribOffset, hint, isBuffer, isEnabled, isFramebuffer, isProgram, isRenderbuffer, isShader, isTexture, lineWidth, makeXRCompatible, pixelStorei, polygonOffset, renderbufferStorage, sampleCoverage, scissor, stencilFunc, stencilFuncSeparate, stencilMask, stencilMaskSeparate, stencilOp, stencilOpSeparate, texParameterf, texSubImage2D, unpackColorSpace, validateProgram, vertexAttrib1f, vertexAttrib1fv, vertexAttrib2f, vertexAttrib2fv, vertexAttrib3f, vertexAttrib3fv, vertexAttrib4f, vertexAttrib4fv
- **Navigator** (28): adAuctionComponents, attribution, audioSession, cpuPerformance, createHandwritingRecognizer, crossOriginStorage, deprecatedReplaceInURN, deprecatedURNtoURL, devicePosture, epubReadingSystem, getAutoplayPolicy, getInstalledRelatedApps, globalPrivacyControl, ink, install, managed, ml, preferences, presentation, queryHandwritingRecognizer, requestMediaKeySystemAccess, storageBuckets, taintEnabled, userActivation, userAgentData, vibrate, virtualKeyboard, windowControlsOverlay
- **HTMLElement** (26): containerTiming, containerTimingIgnore, editContext, headingOffset, headingReset, htmlCustomElementRegistry, onbeforexrselect, onfencedtreeclick, oninstallresult, onmouseenter, onmouseleave, onoverscrollcancel, onoverscrollchanging, onoverscrollend, onoverscrollstart, onsnapchanged, onsnapchanging, onwebkitanimationend, onwebkitanimationiteration, onwebkitanimationstart, onwebkittransitionend, overscrollArea, overscrollContainer, scrollParent, virtualKeyboardPolicy, writingSuggestions
- **SVGSVGElement** (25): checkEnclosure, checkIntersection, getEnclosureList, getIntersectionList, onafterprint, onbeforeprint, onbeforeunload, ongamepadconnected, ongamepaddisconnected, onhashchange, onlanguagechange, onmessage, onmessageerror, onoffline, ononline, onpagehide, onpagereveal, onpageshow, onpageswap, onpopstate, onportalactivate, onrejectionhandled, onstorage, onunhandledrejection, onunload
- **GPUDevice** (22): adapterInfo, createBindGroup, createBindGroupLayout, createBuffer, createCommandEncoder, createComputePipeline, createComputePipelineAsync, createPipelineLayout, createQuerySet, createRenderBundleEncoder, createRenderPipeline, createRenderPipelineAsync, createSampler, createShaderModule, createTexture, features, importExternalTexture, label, limits, onuncapturederror, popErrorScope, pushErrorScope
- **HTMLBodyElement** (22): onafterprint, onbeforeprint, onbeforeunload, ongamepadconnected, ongamepaddisconnected, onhashchange, onlanguagechange, onmessage, onmessageerror, onoffline, ononline, onorientationchange, onpagehide, onpagereveal, onpageshow, onpageswap, onpopstate, onportalactivate, onrejectionhandled, onstorage, onunhandledrejection, onunload
- **HTMLFrameSetElement** (21): onafterprint, onbeforeprint, onbeforeunload, ongamepadconnected, ongamepaddisconnected, onhashchange, onlanguagechange, onmessage, onmessageerror, onoffline, ononline, onpagehide, onpagereveal, onpageshow, onpageswap, onpopstate, onportalactivate, onrejectionhandled, onstorage, onunhandledrejection, onunload
- **CanvasRenderingContext2D** (20): direction, drawFocusIfNeeded, filter, fontKerning, fontStretch, fontVariantCaps, getContextAttributes, getTransform, imageSmoothingEnabled, imageSmoothingQuality, isContextLost, isPointInPath, isPointInStroke, lang, letterSpacing, reset, shadowOffsetX, shadowOffsetY, textRendering, wordSpacing
- **OffscreenCanvasRenderingContext2D** (19): direction, filter, fontKerning, fontStretch, fontVariantCaps, getContextAttributes, getTransform, imageSmoothingEnabled, imageSmoothingQuality, isContextLost, isPointInPath, isPointInStroke, lang, letterSpacing, reset, shadowOffsetX, shadowOffsetY, textRendering, wordSpacing
- **Notification** (18): actions, badge, data, dir, icon, image, lang, maxActions, navigate, onclick, onclose, onerror, onshow, renotify, requireInteraction, silent, tag, timestamp
- **SVGAElement** (16): download, hash, host, hostname, hreflang, origin, password, pathname, ping, port, protocol, referrerPolicy, rel, search, type, username
- **HTMLMediaElement** (11): audioTracks, captureStream, fastSeek, getStartDate, loading, mediaKeys, onencrypted, onwaitingforkey, setMediaKeys, srcObject, videoTracks
- **PublicKeyCredential** (11): authenticatorAttachment, getClientCapabilities, getClientExtensionResults, parseCreationOptionsFromJSON, parseRequestOptionsFromJSON, rawId, response, signalAllAcceptedCredentials, signalCurrentUserDetails, signalUnknownCredential, toJSON
- **HTMLObjectElement** (10): checkValidity, contentDocument, contentWindow, form, getSVGDocument, reportValidity, setCustomValidity, validationMessage, validity, willValidate
- **SourceBuffer** (10): audioTracks, changeType, mode, onabort, onerror, onupdate, onupdateend, onupdatestart, textTracks, videoTracks
- **Bluetooth** (9): getDevices, onadvertisementreceived, oncharacteristicvaluechanged, ongattserverdisconnected, onserviceadded, onservicechanged, onserviceremoved, referringDevice, requestLEScan
- **HTMLFieldSetElement** (9): checkValidity, elements, form, reportValidity, setCustomValidity, type, validationMessage, validity, willValidate
- **ElementInternals** (8): ariaActiveDescendantElement, ariaControlsElements, ariaDescribedByElements, ariaDetailsElements, ariaErrorMessageElements, ariaFlowToElements, ariaLabelledByElements, ariaOwnsElements
- **AnimationEffect** (7): after, before, nextSibling, parent, previousSibling, remove, replace
- **SpeechSynthesisUtterance** (7): onboundary, onend, onerror, onmark, onpause, onresume, onstart
- **HTMLOutputElement** (6): checkValidity, reportValidity, setCustomValidity, validationMessage, validity, willValidate
- **MediaSource** (6): canConstructInDedicatedWorker, clearLiveSeekableRange, onsourceclose, onsourceended, onsourceopen, setLiveSeekableRange
- **AuthenticatorAttestationResponse** (5): attestationObject, getAuthenticatorData, getPublicKey, getPublicKeyAlgorithm, getTransports
- **Performance** (5): getContainerTiming, interactionCount, measureUserAgentSpecificMemory, onresourcetimingbufferfull, toJSON
- **DigitalCredential** (4): data, protocol, toJSON, userAgentAllowsProtocol
- **GPUQueue** (4): copyExternalImageToTexture, label, writeBuffer, writeTexture
- **HTMLVideoElement** (4): cancelVideoFrameCallback, onenterpictureinpicture, onleavepictureinpicture, requestVideoFrameCallback
- **IdentityCredential** (4): configURL, disconnect, isAutoSelected, token
- **Keyboard** (4): getLayoutMap, lock, onlayoutchange, unlock
- **Navigation** (4): onnavigate, onnavigateerror, onnavigatesuccess, reload
- **SVGTextPathElement** (4): TEXTPATH_SIDETYPE_LEFT, TEXTPATH_SIDETYPE_RIGHT, TEXTPATH_SIDETYPE_UNKNOWN, side
- **FederatedCredential** (3): iconURL, protocol, provider
- **HTMLMarqueeElement** (3): loop, start, stop
- **HTMLTemplateElement** (3): shadowRootCustomElementRegistry, shadowRootMode, shadowRootSlotAssignment
- **IntersectionObserver** (3): delay, scrollMargin, trackVisibility
- **PerformanceNavigationTiming** (3): confidence, criticalCHRestart, notRestoredReasons
- **PushSubscription** (3): getKey, options, toJSON
- **ScreenOrientation** (3): lock, onchange, unlock
- **SVGAnimationElement** (3): onbegin, onend, onrepeat
- **SVGPathElement** (3): getPathData, getPathSegmentAtLength, setPathData
- **Animation** (2): overallProgress, trigger
- **AnimationTimeline** (2): duration, play
- **Clipboard** (2): read, write
- **CustomElementRegistry** (2): getName, initialize
- **DataTransferItem** (2): getAsFileSystemHandle, webkitGetAsEntry
- **DOMMatrixReadOnly** (2): toJSON, transformPoint
- **External** (2): AddSearchProvider, IsSearchProviderInstalled
- **FileSystemHandle** (2): queryPermission, requestPermission
- **GPU** (2): getPreferredCanvasFormat, wgslLanguageFeatures
- **HTMLCanvasElement** (2): captureStream, toBlob
- **HTMLTableCellElement** (2): cellIndex, scope
- **console** (2): dir, dirxml
- **OffscreenCanvas** (2): oncontextlost, oncontextrestored
- **PasswordCredential** (2): iconURL, password
- **Permissions** (2): request, revoke
- **PushManager** (2): permissionState, supportedContentEncodings
- **StorageEvent** (2): initStorageEvent, storageArea
- **StorageManager** (2): persist, persisted
- **SVGImageElement** (2): crossOrigin, referrerPolicy
- **SVGMarkerElement** (2): SVG_MARKER_ORIENT_AUTO_START_REVERSE, orient
- **SVGScriptElement** (2): crossOrigin, referrerPolicy
- **SVGStyleElement** (2): disabled, sheet
- **VTTCue** (2): lineAlign, positionAlign
- **XMLHttpRequest** (2): overrideMimeType, setPrivateToken
- **Credential** (1): isConditionalMediationAvailable
- **HTMLAnchorElement** (1): attributionSourceId
- **HTMLAreaElement** (1): referrerPolicy
- **HTMLDialogElement** (1): closedBy
- **HTMLEmbedElement** (1): getSVGDocument
- **HTMLLabelElement** (1): form
- **HTMLLegendElement** (1): form
- **HTMLMapElement** (1): areas
- **HTMLTableColElement** (1): span
- **IDBIndex** (1): getAllRecords
- **IDBObjectStore** (1): getAllRecords
- **InputDeviceCapabilities** (1): pointerMovementScrolls
- **KeyframeEffect** (1): iterationComposite
- **MediaMetadata** (1): chapterInfo
- **MediaSession** (1): setScreenshareActive
- **NavigationHistoryEntry** (1): ondispose
- **OTPCredential** (1): code
- **PerformanceEntry** (1): navigationId
- **PerformanceNavigation** (1): toJSON
- **PictureInPictureWindow** (1): onresize
- **Scheduler** (1): yield
- **SVGFEImageElement** (1): crossOrigin
- **TextTrack** (1): sourceBuffer
- **TrustedHTML** (1): toJSON
- **TrustedScript** (1): toJSON
- **TrustedScriptURL** (1): toJSON
- **TrustedTypePolicy** (1): createParserOptions
- **TrustedTypePolicyFactory** (1): )

### STREAMS

- **MediaRecorder** (10): audioBitrateMode, audioBitsPerSecond, ondataavailable, onerror, onpause, onresume, onstart, onstop, stream, videoBitsPerSecond
- **MediaDevices** (7): defaultSemantics, getSupportedConstraints, getViewportMedia, oncaptureaction, selectAudioOutput, setCaptureHandleConfig, setSupportedCaptureActions
- **MediaDeviceInfo** (1): toJSON
- **TransformStreamDefaultController** (1): desiredSize
- **WritableStreamDefaultController** (1): signal

### WEB_AUDIO

- **AudioContext** (12): createMediaElementSource, createMediaStreamDestination, createMediaStreamSource, createMediaStreamTrackSource, getOutputTimestamp, onerror, onsinkchange, playbackStats, resume, setSinkId, sinkId, suspend
- **AudioListener** (8): positionX, positionY, positionZ, setOrientation, setPosition, upX, upY, upZ
- **AudioParam** (7): automationRate, cancelAndHoldAtTime, cancelScheduledValues, exponentialRampToValueAtTime, linearRampToValueAtTime, setTargetAtTime, setValueCurveAtTime
- **AudioNode** (6): channelCount, channelCountMode, channelInterpretation, context, numberOfInputs, numberOfOutputs
- **BiquadFilterNode** (3): detune, getFrequencyResponse, type
- **OfflineAudioContext** (3): close, resume, suspend
- **AnalyserNode** (2): getByteFrequencyData, getByteTimeDomainData
- **AudioDestinationNode** (1): maxChannelCount
- **DynamicsCompressorNode** (1): makeupGain
- **OscillatorNode** (1): setPeriodicWave

### WEBRTC

- **RTCIceTransport** (16): addRemoteCandidate, gather, getLocalCandidates, getLocalParameters, getRemoteCandidates, getRemoteParameters, getSelectedCandidatePair, onerror, onicecandidate, onicecandidatepairadd, onicecandidatepairnominate, onicecandidatepairremove, removeCandidatePair, selectCandidatePair, start, stop
- **RTCPeerConnection** (12): addTrack, addTransceiver, cancelDiagnosticLogging, generateCertificate, getIdentityAssertion, idpErrorInfo, idpLoginUrl, peerIdentity, removeTrack, setIdentityProvider, startDiagnosticLogging, stopDiagnosticLogging
- **RTCRtpReceiver** (11): disableHardwareDecoding, getContributingSources, getParameters, getStats, getSynchronizationSources, jitterBufferTarget, oncsrcchange, onssrcchange, track, transform, transport
- **RTCRtpSender** (10): disableHardwareEncoding, dtmf, getParameters, getStats, replaceTrack, setParameters, setStreams, track, transform, transport
- **RTCIceCandidate** (2): relayProtocol, url
- **RTCDataChannel** (1): priority
- **RTCDtlsTransport** (1): getRemoteCertificates
- **RTCPeerConnectionIceEvent** (1): url

### WORKERS

- **ServiceWorkerRegistration** (15): active, backgroundFetch, cookies, getNotifications, index, installing, navigationPreload, onupdatefound, paymentManager, periodicSync, pushManager, showNotification, sync, update, waiting
- **Cache** (4): add, addAll, delete, matchAll
- **ServiceWorker** (2): onerror, onstatechange
- **ServiceWorkerContainer** (2): onmessageerror, startMessages

## Thiếu cả interface

### CSSOM

CSSAnimation, CSSApplyBlockRule, CSSApplyStatementRule, CSSColor, CSSColorProfileRule, CSSColorValue, CSSContentsBlockRule, CSSContentsStatementRule, CSSFontFaceDescriptors, CSSFontFeatureValuesMap, CSSFontFeatureValuesRule, CSSFontPaletteValuesRule, CSSFunctionDeclarations, CSSFunctionDescriptors, CSSFunctionRule, CSSHSL, CSSHWB, CSSLCH, CSSLab, CSSMarginRule, CSSMixinRule, CSSNestedDeclarations, CSSOKLCH, CSSOKLab, CSSPageDescriptors, CSSParserAtRule, CSSParserBlock, CSSParserDeclaration, CSSParserFunction, CSSParserQualifiedRule, CSSParserRule, CSSParserValue, CSSPositionTryDescriptors, CSSPositionTryRule, CSSPropertyRule, CSSPseudoElement, CSSRGB, CSSStartingStyleRule, CSSSupportsConditionRule, CSSTransition, CSSViewTransitionRule, CaretPosition, ContainerQueryList, FontFaceFeatures, FontFacePalette, FontFacePalettes, FontFaceVariationAxis, FontFaceVariations, Highlight, HighlightRegistry, NamedFlow, NamedFlowMap, NavigationEvent, OverscrollEvent, StyleSheet, ViewTransitionTypeSet, Viewport, WorkletAnimation

### DOM

NodeRange, XSLTProcessor

### EVENTS

AutofillEvent, DeviceMotionEventAcceleration, DeviceMotionEventRotationRate

### FETCH

BackgroundFetchManager, BackgroundFetchRecord, BackgroundFetchRegistration, FetchLaterResult

### OTHER

AbsoluteOrientationSensor, Alarms, AmbientLightSensor, AnimationNodeList, AnimationTrigger, Attribution, AttributionAggregationServices, AudioData, AudioDecoder, AudioEncoder, AudioTrack, AudioTrackList, BarProp, BarcodeDetector, Baseline, BeforeInstallPromptEvent, Browser, BrowserCaptureMediaStreamTrack, BufferedChangeEvent, CSSCustomMediaRule, CanvasCaptureMediaStreamTrack, CaptureActionEvent, CaptureController, ChapterInformation, ClipboardItem, CloseWatcher, ContactAddress, ContactsManager, ContentIndex, ContentfulPaint, CookieStoreManager, CrashReportContext, CreateMonitor, CropTarget, CrossOriginStorageManager, DataCue, DelegatedInkTrailPresenter, DevicePosture, DigitalGoodsService, DocumentPictureInPicture, EditContext, EncodedAudioChunk, EncodedVideoChunk, EpubReadingSystem, Exception, EyeDropper, FaceDetector, Fence, FencedFrameConfig, FileSystem, FileSystemDirectoryEntry, FileSystemDirectoryReader, FileSystemEntry, FileSystemFileEntry, Font, FontData, FontMetrics, FragmentDirective, GPUAdapterInfo, GPUBindGroup, GPUBindGroupLayout, GPUBuffer, GPUBufferUsage, GPUCanvasContext, GPUColorWrite, GPUCommandBuffer, GPUCommandEncoder, GPUCompilationInfo, GPUCompilationMessage, GPUComputePassEncoder, GPUComputePipeline, GPUDeviceLostInfo, GPUError, GPUExternalTexture, GPUInternalError, GPUMapMode, GPUOutOfMemoryError, GPUPipelineError, GPUPipelineLayout, GPUQuerySet, GPURenderBundle, GPURenderBundleEncoder, GPURenderPassEncoder, GPURenderPipeline, GPUSampler, GPUShaderModule, GPUShaderStage, GPUSupportedFeatures, GPUSupportedLimits, GPUTexture, GPUTextureUsage, GPUTextureView, GPUValidationError, Global, GroupEffect, HTMLCameraElement, HTMLFencedFrameElement, HTMLFrameElement, HTMLGeolocationElement, HTMLInstallElement, HTMLMenuElement, HTMLMicrophoneElement, HTMLModelElement, HTMLPortalElement, HTMLSelectedContentElement, HTMLUserMediaElement, HandwritingDrawing, HandwritingRecognizer, HandwritingStroke, IDBCursorWithValue, IDBRecord, IdentityCredentialError, IdleDetector, ImageCapture, ImageDecoder, ImageTrack, ImageTrackList, Ink, InstallResultEvent, Instance, InteractionContentfulPaint, KeyboardLayoutMap, LanguageDetector, LanguageModel, LanguageModelParams, LanguageModelToolCall, LanguageModelToolError, LanguageModelToolSuccess, LargestContentfulPaint, LaunchParams, LaunchQueue, LayoutShift, LayoutShiftAttribution, ML, MLContext, MLGraph, MLGraphBuilder, MLOperand, MLTensor, ManagedMediaSource, ManagedSourceBuffer, MathMLAnchorElement, MathMLElement, MediaKeySession, MediaKeyStatusMap, MediaKeySystemAccess, MediaKeys, MediaSourceHandle, MediaStreamTrackAudioStats, MediaStreamTrackHandle, MediaStreamTrackVideoStats, Memory, Module, NavigateEvent, NavigationDestination, NavigationPrecommitController, NavigationTransition, NavigatorManagedData, NotRestoredReasonDetails, NotRestoredReasons, Observable, OnAlarmEvent, OrientationSensor, Origin, PaymentManager, PaymentMethodChangeEvent, PaymentRequest, PaymentRequestUpdateEvent, PaymentResponse, PerformanceContainerTiming, PerformanceElementTiming, PerformanceLongAnimationFrameTiming, PerformanceLongTaskTiming, PerformancePaintTiming, PerformanceScriptTiming, PerformanceServerTiming, PerformanceSoftNavigation, PerformanceTimingConfidence, PeriodicSyncManager, PointerTimeline, PortalActivateEvent, PortalHost, PreferenceManager, PreferenceObject, Presentation, PresentationAvailability, PresentationConnection, PresentationConnectionList, PresentationReceiver, PresentationRequest, PressureObserver, PressureRecord, Profiler, Proofreader, ProximitySensor, PushSubscriptionOptions, QuotaExceededError, RelativeOrientationSensor, ReportingObserver, RestrictionTarget, Rewriter, Sanitizer, ScreenDetailed, ScreenDetails, ScrollTimeline, SequenceEffect, ShadowAnimation, SourceBufferList, SpeechGrammar, SpeechGrammarList, SpeechRecognition, SpeechRecognitionAlternative, SpeechRecognitionPhrase, SpeechRecognitionResult, SpeechRecognitionResultList, SpeechSynthesisErrorEvent, StorageAccessHandle, StorageBucket, StorageBucketManager, Subscriber, Summarizer, SyncManager, Table, Tag, TaskAttributionTiming, TestUtils, TextDetector, TextFormat, TextFormatUpdateEvent, TimeEvent, TimelineTriggerRange, Tool, ToolExecutionError, ToolManager, ToolSource, Translator, TrustedHTMLParserOptions, UserActivation, VideoDecoder, VideoEncoder, VideoFrame, VideoTrack, VideoTrackList, ViewTimeline, VirtualKeyboard, VisibilityStateEntry, WGSLLanguageFeatures, WakeLockSentinel, WebGLActiveInfo, WebGLObject, WebGLQuery, WebGLSampler, WebGLShaderPrecisionFormat, WebGLSync, WebGLTransformFeedback, WebGLVertexArrayObject, WebTransport, WebTransportBidirectionalStream, WebTransportDatagramDuplexStream, WebTransportDatagramsWritable, WebTransportError, WebTransportReceiveStream, WebTransportSendGroup, WebTransportSendStream, WebTransportWriter, WindowControlsOverlay, Worklet, Writer

### STREAMS

ByteLengthQueuingStrategy, CountQueuingStrategy, DeviceChangeEvent, InputDeviceInfo, MediaStream, MediaStreamTrack, OverconstrainedError, ReadableByteStreamController, ReadableStreamBYOBReader, ReadableStreamBYOBRequest

### WEB_AUDIO

AudioBufferSourceNode, AudioParamMap, AudioPlaybackStats, AudioScheduledSourceNode, AudioSession, AudioSinkInfo, AudioWorklet, AudioWorkletNode, BaseAudioContext, ChannelMergerNode, ChannelSplitterNode, ConstantSourceNode, ConvolverNode, DelayNode, IIRFilterNode, MediaElementAudioSourceNode, MediaStreamAudioDestinationNode, MediaStreamAudioSourceNode, MediaStreamTrackAudioSourceNode, PannerNode, PeriodicWave, ScriptProcessorNode, StereoPannerNode, WaveShaperNode

### WEBRTC

RTCCertificate, RTCDTMFSender, RTCEncodedAudioFrame, RTCEncodedVideoFrame, RTCError, RTCIceCandidatePair, RTCIceCandidatePairEvent, RTCIdentityAssertion, RTCRtpSFrameDecryptor, RTCRtpSFrameEncryptor, RTCRtpScriptTransform, RTCRtpTransceiver, SFrameDecryptorStream, SFrameEncryptorStream, SFrameTransformErrorEvent

### WORKERS

NavigationPreloadManager

## Có tên nhưng là stub theo mã nguồn

### OTHER

- **WebGL2RenderingContext** (37): activeTexture, attachShader, bindBuffer, bindTexture, bufferData, clear, clearColor, compileShader, drawArrays, drawElements, enableVertexAttribArray, linkProgram, shaderSource, texImage2D, texParameteri, uniform1f, uniform1fv, uniform1i, uniform1iv, uniform2f, uniform2fv, uniform2i, uniform2iv, uniform3f, uniform3fv, uniform3i, uniform3iv, uniform4f, uniform4fv, uniform4i, uniform4iv, uniformMatrix2fv, uniformMatrix3fv, uniformMatrix4fv, useProgram, vertexAttribPointer, viewport
- **WebGLRenderingContext** (37): activeTexture, attachShader, bindBuffer, bindTexture, bufferData, clear, clearColor, compileShader, drawArrays, drawElements, enableVertexAttribArray, linkProgram, shaderSource, texImage2D, texParameteri, uniform1f, uniform1fv, uniform1i, uniform1iv, uniform2f, uniform2fv, uniform2i, uniform2iv, uniform3f, uniform3fv, uniform3i, uniform3iv, uniform4f, uniform4fv, uniform4i, uniform4iv, uniformMatrix2fv, uniformMatrix3fv, uniformMatrix4fv, useProgram, vertexAttribPointer, viewport
- **OffscreenCanvasRenderingContext2D** (29): arc, arcTo, beginPath, bezierCurveTo, clearRect, clip, closePath, drawImage, ellipse, fill, fillRect, fillText, lineTo, moveTo, putImageData, quadraticCurveTo, rect, resetTransform, restore, rotate, roundRect, save, scale, setTransform, stroke, strokeRect, strokeText, transform, translate
- **CanvasRenderingContext2D** (20): arcTo, bezierCurveTo, clip, closePath, ellipse, lineTo, moveTo, quadraticCurveTo, rect, resetTransform, restore, rotate, roundRect, save, scale, setTransform, stroke, strokeRect, transform, translate
