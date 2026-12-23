; ============================================================================
; Function: sub_FFF5A96E
; Address:  0xFFF5A96E - 0xFFF5A997 (size=41 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF4D3E1 (sub_FFF4D3DF) [Code_Near_Jump]
;   <- 0xFFF4FD5C (sub_FFF4FE07) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF5A95C (sub_FFF5A95C) [Code_Near_Call]
; ============================================================================

sub_FFF5A96E:
  ; XREF IN: 0xFFF4D3E1(Code_Near_Jump), 0xFFF4FD5C(Code_Near_Call)
  FFF5A96E  6E67              pushm   r6-r7
  FFF5A970  EF17              mov.l   r1, r7
  FFF5A972  5B26              movu.b  r2, r6
  FFF5A974  39E8FF            bsr.w   sub_FFF5A95C  ; XREF OUT: 0xFFF5A95C:sub_FFF5A95C
  FFF5A977  4716              cmp     r1, r6
  FFF5A979  281B              bge.b   loc_FFF5A994  ; XREF OUT: 0xFFF5A994:loc_FFF5A994
  FFF5A97B  FB423ED00000      mov.l   #byte_D03E, r4  ; XREF OUT: 0x0000D03E:byte_D03E
  FFF5A981  FEC645            movu.b  [r6, r4], r5
  FFF5A984  FB22A4FB0000      mov.l   #byte_FBA4, r2  ; XREF OUT: 0x0000FBA4:byte_FBA4
  FFF5A98A  6C35              shll    #3, r5
  FFF5A98C  4B52              add     r5, r2
  FFF5A98E  6683              mov.l   #8, r3
  FFF5A990  EF71              mov.l   r7, r1
  FFF5A992  7F8F              smovf
loc_FFF5A994:
  ; XREF IN: 0xFFF5A979(Code_Near_Jump)
  FFF5A994  3F6702            rtsd    #8, r6-r7
