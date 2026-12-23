; ============================================================================
; Function: sub_FFF06A88
; Address:  0xFFF06A88 - 0xFFF06AB2 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3FC97 (sub_FFF0D4AC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF06A43 (sub_FFF06A43) [Code_Near_Call]
;   -> 0xFFF29C03 (sub_FFF29C03) [Code_Near_Call]
; ============================================================================

sub_FFF06A88:
  ; XREF IN: 0xFFF3FC97(Code_Near_Call)
  FFF06A88  6E67              pushm   r6-r7
  FFF06A8A  5B26              movu.b  r2, r6
  FFF06A8C  EF17              mov.l   r1, r7
  FFF06A8E  EF61              mov.l   r6, r1
  FFF06A90  5B32              movu.b  r3, r2
  FFF06A92  39B1FF            bsr.w   sub_FFF06A43  ; XREF OUT: 0xFFF06A43:sub_FFF06A43
  FFF06A95  EF12              mov.l   r1, r2
  FFF06A97  EF71              mov.l   r7, r1
  FFF06A99  754324            mov.l   #24h, r3 ; '$'
  FFF06A9C  7F8F              smovf
  FFF06A9E  FB528480F9FF      mov.l   #unk_FFF98084, r5  ; XREF OUT: 0xFFF98084:unk_FFF98084
  FFF06AA4  FEC651            movu.b  [r6, r5], r1
  FFF06AA7  62A7              add     #0Ah, r7
  FFF06AA9  055A3102          bsr.a   sub_FFF29C03  ; XREF OUT: 0xFFF29C03:sub_FFF29C03
  FFF06AAD  E371              mov.l   r1, [r7]
  FFF06AAF  3F6702            rtsd    #8, r6-r7
