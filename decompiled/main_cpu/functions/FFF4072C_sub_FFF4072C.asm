; ============================================================================
; Function: sub_FFF4072C
; Address:  0xFFF4072C - 0xFFF4075B (size=47 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1883E (sub_FFF1876A) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF4092C (sub_FFF4092C) [Code_Near_Call]
;   -> 0xFFF406EF (sub_FFF406EF) [Code_Near_Call]
;   -> 0xFFF40970 (sub_FFF40970) [Code_Near_Call]
;   -> 0xFFF4068F (sub_FFF4068F) [Code_Near_Call]
; ============================================================================

sub_FFF4072C:
  ; XREF IN: 0xFFF1883E(Code_Near_Call)
  FFF4072C  6E67              pushm   r6-r7
  FFF4072E  5F17              movu.w  r1, r7
  FFF40730  5B26              movu.b  r2, r6
  FFF40732  EF34              mov.l   r3, r4
  FFF40734  754317            mov.l   #17h, r3
  FFF40737  EF71              mov.l   r7, r1
  FFF40739  EF62              mov.l   r6, r2
  FFF4073B  5B44              movu.b  r4, r4
  FFF4073D  05EF0100          bsr.a   sub_FFF4092C  ; XREF OUT: 0xFFF4092C:sub_FFF4092C
  FFF40741  6101              cmp     #0, r1
  FFF40743  2015              beq.b   loc_FFF40758  ; XREF OUT: 0xFFF40758:loc_FFF40758
  FFF40745  39AAFF            bsr.w   sub_FFF406EF  ; XREF OUT: 0xFFF406EF:sub_FFF406EF
  FFF40748  6624              mov.l   #2, r4
  FFF4074A  754317            mov.l   #17h, r3
  FFF4074D  EF71              mov.l   r7, r1
  FFF4074F  EF62              mov.l   r6, r2
  FFF40751  051F0200          bsr.a   sub_FFF40970  ; XREF OUT: 0xFFF40970:sub_FFF40970
  FFF40755  393AFF            bsr.w   sub_FFF4068F  ; XREF OUT: 0xFFF4068F:sub_FFF4068F
loc_FFF40758:
  ; XREF IN: 0xFFF40743(Code_Near_Jump)
  FFF40758  3F6702            rtsd    #8, r6-r7
