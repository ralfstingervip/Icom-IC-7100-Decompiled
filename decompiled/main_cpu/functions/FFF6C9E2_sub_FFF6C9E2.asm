; ============================================================================
; Function: sub_FFF6C9E2
; Address:  0xFFF6C9E2 - 0xFFF6CA56 (size=116 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F976 (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FA2F (sub_FFF6F9FF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF6C98C (sub_FFF6C98C) [Code_Near_Call]
; Strings referenced (4):
;   0xFFF9D050: '<html>\r\n<head>\r\n<title>\r\nIC-7100 RTTY Decode 20YY/MM/DD\r\n</title>\r\n</head>\r\n<body bgcolor = "#000000">\r\n<font color = "#FFFFFF">\r\n'
;   0xFFF9F53C: 'IC-7100 RTTY Decode 20YY/MM/DD'
;   0xFFF9F55B: '<br>\r\n'
;   0xFFF9F562: '------------------------------'
; ============================================================================

sub_FFF6C9E2:
  ; XREF IN: 0xFFF6F976(Code_Near_Call), 0xFFF6FA2F(Code_Near_Call)
  FFF6C9E2  7EA6              push.l  r6
  FFF6C9E4  6080              sub     #8, sp
  FFF6C9E6  EF16              mov.l   r1, r6
  FFF6C9E8  EF01              mov.l   sp, r1
  FFF6C9EA  05F0CBFC          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF6C9EE  FB2250D0F9FF      mov.l   #aHtmlHeadTitleI, r2; "<html>\r\n<head>\r\n<title>\r\nIC-7100 "...  ; XREF OUT: 0xFFF9D050:aHtmlHeadTitleI
  FFF6C9F4  754382            mov.l   #-7Eh, r3
  FFF6C9F7  EF61              mov.l   r6, r1
  FFF6C9F9  7F8F              smovf
  FFF6C9FB  EF02              mov.l   sp, r2
  FFF6C9FD  71612F            add     #2Fh, r6, r1 ; '/'
  FFF6CA00  72668200          add     #82h, r6, r6
  FFF6CA04  3988FF            bsr.w   sub_FFF6C98C  ; XREF OUT: 0xFFF6C98C:sub_FFF6C98C
  FFF6CA07  FB223CF5F9FF      mov.l   #aIc7100RttyDeco, r2; "IC-7100 RTTY Decode 20YY/MM/DD"  ; XREF OUT: 0xFFF9F53C:aIc7100RttyDeco
  FFF6CA0D  75431E            mov.l   #1Eh, r3
  FFF6CA10  EF61              mov.l   r6, r1
  FFF6CA12  7F8F              smovf
  FFF6CA14  EF02              mov.l   sp, r2
  FFF6CA16  716116            add     #16h, r6, r1
  FFF6CA19  71661E            add     #1Eh, r6, r6
  FFF6CA1C  3970FF            bsr.w   sub_FFF6C98C  ; XREF OUT: 0xFFF6C98C:sub_FFF6C98C
  FFF6CA1F  FB225BF5F9FF      mov.l   #aBr, r2; "<br>\r\n"  ; XREF OUT: 0xFFF9F55B:aBr
  FFF6CA25  6663              mov.l   #6, r3
  FFF6CA27  EF61              mov.l   r6, r1
  FFF6CA29  7F8F              smovf
  FFF6CA2B  6266              add     #6, r6
  FFF6CA2D  FB2262F5F9FF      mov.l   #asc_FFF9F562, r2; "------------------------------"  ; XREF OUT: 0xFFF9F562:asc_FFF9F562
  FFF6CA33  75431E            mov.l   #1Eh, r3
  FFF6CA36  EF61              mov.l   r6, r1
  FFF6CA38  7F8F              smovf
  FFF6CA3A  71611E            add     #1Eh, r6, r1
  FFF6CA3D  FB225BF5F9FF      mov.l   #aBr, r2; "<br>\r\n"  ; XREF OUT: 0xFFF9F55B:aBr
  FFF6CA43  6663              mov.l   #6, r3
  FFF6CA45  7F8F              smovf
  FFF6CA47  FB42EF1C0100      mov.l   #byte_11CEF, r4  ; XREF OUT: 0x00011CEF:byte_11CEF
  FFF6CA4D  F844FF            mov.b   #-1, [r4]
  FFF6CA50  7541CA            mov.l   #-36h, r1
  FFF6CA53  3F6603            rtsd    #0Ch, r6-r6
