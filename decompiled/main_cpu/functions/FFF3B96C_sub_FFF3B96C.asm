; ============================================================================
; Function: sub_FFF3B96C
; Address:  0xFFF3B96C - 0xFFF3B995 (size=41 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF51462 (sub_FFF51462) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF509E1 (sub_FFF509E1) [Code_Near_Call]
;   -> 0xFFF3B0D7 (sub_FFF3B0D7) [Code_Near_Jump]
; ============================================================================

sub_FFF3B96C:
  ; XREF IN: 0xFFF86EB0(Data_Offset)
  FFF3B96C  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B972  5845              movu.b  [r4], r5
  FFF3B974  6105              cmp     #0, r5
  FFF3B976  211C              bne.b   loc_FFF3B992  ; XREF OUT: 0xFFF3B992:loc_FFF3B992
  FFF3B978  05EA5A01          bsr.a   sub_FFF51462  ; XREF OUT: 0xFFF51462:sub_FFF51462
  FFF3B97C  6171              cmp     #7, r1
  FFF3B97E  17                beq.s   loc_FFF3B985  ; XREF OUT: 0xFFF3B985:loc_FFF3B985
  FFF3B97F  6181              cmp     #8, r1
  FFF3B981  14                beq.s   loc_FFF3B985  ; XREF OUT: 0xFFF3B985:loc_FFF3B985
  FFF3B982  6191              cmp     #9, r1
  FFF3B984  1C                bne.s   loc_FFF3B988  ; XREF OUT: 0xFFF3B988:loc_FFF3B988
loc_FFF3B985:
  ; XREF IN: 0xFFF3B97E(Code_Near_Jump), 0xFFF3B981(Code_Near_Jump)
  FFF3B985  6621              mov.l   #2, r1
  FFF3B987  0B                bra.s   loc_FFF3B98A  ; XREF OUT: 0xFFF3B98A:loc_FFF3B98A
loc_FFF3B988:
  ; XREF IN: 0xFFF3B984(Code_Near_Jump)
  FFF3B988  6601              mov.l   #0, r1
loc_FFF3B98A:
  ; XREF IN: 0xFFF3B987(Code_Near_Jump)
  FFF3B98A  05F1FEFE          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B98E  05535001          bsr.a   sub_FFF509E1  ; XREF OUT: 0xFFF509E1:sub_FFF509E1
loc_FFF3B992:
  ; XREF IN: 0xFFF3B976(Code_Near_Jump)
  FFF3B992  3845F7            bra.w   sub_FFF3B0D7  ; XREF OUT: 0xFFF3B0D7:sub_FFF3B0D7
