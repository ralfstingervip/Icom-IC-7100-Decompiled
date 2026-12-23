; ============================================================================
; Function: sub_FFF6CA56
; Address:  0xFFF6CA56 - 0xFFF6CA9C (size=70 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F97B (sub_FFF6F81B) [Code_Near_Call]
;   <- 0xFFF6FA34 (sub_FFF6F9FF) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF6C98C (sub_FFF6C98C) [Code_Near_Call]
; Strings referenced (2):
;   0xFFF9F53C: 'IC-7100 RTTY Decode 20YY/MM/DD'
;   0xFFF9F562: '------------------------------'
; ============================================================================

sub_FFF6CA56:
  ; XREF IN: 0xFFF6F97B(Code_Near_Call), 0xFFF6FA34(Code_Near_Call)
  FFF6CA56  7EA6              push.l  r6
  FFF6CA58  6080              sub     #8, sp
  FFF6CA5A  EF16              mov.l   r1, r6
  FFF6CA5C  EF01              mov.l   sp, r1
  FFF6CA5E  057CCBFC          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF6CA62  FB223CF5F9FF      mov.l   #aIc7100RttyDeco, r2; "IC-7100 RTTY Decode 20YY/MM/DD"  ; XREF OUT: 0xFFF9F53C:aIc7100RttyDeco
  FFF6CA68  75431E            mov.l   #1Eh, r3
  FFF6CA6B  EF61              mov.l   r6, r1
  FFF6CA6D  7F8F              smovf
  FFF6CA6F  EF02              mov.l   sp, r2
  FFF6CA71  716116            add     #16h, r6, r1
  FFF6CA74  3918FF            bsr.w   sub_FFF6C98C  ; XREF OUT: 0xFFF6C98C:sub_FFF6C98C
  FFF6CA77  71661E            add     #1Eh, r6, r6
  FFF6CA7A  66D5              mov.l   #0Dh, r5
  FFF6CA7C  FD2065            mov.b   r5, [r6+]
  FFF6CA7F  66A5              mov.l   #0Ah, r5
  FFF6CA81  FD2065            mov.b   r5, [r6+]
  FFF6CA84  FB2262F5F9FF      mov.l   #asc_FFF9F562, r2; "------------------------------"  ; XREF OUT: 0xFFF9F562:asc_FFF9F562
  FFF6CA8A  75431E            mov.l   #1Eh, r3
  FFF6CA8D  EF61              mov.l   r6, r1
  FFF6CA8F  7F8F              smovf
  FFF6CA91  F9690F0A0D        mov.w   #0D0Ah, 1Eh[r6]
  FFF6CA96  754140            mov.l   #40h, r1 ; '@'
  FFF6CA99  3F6603            rtsd    #0Ch, r6-r6
