; ============================================================================
; Function: sub_FFF79DAF
; Address:  0xFFF79DAF - 0xFFF79DEA (size=59 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF71A5E (sub_FFF71A5E) [Code_Near_Call]
;   -> 0xFFF71742 (sub_FFF71742) [Code_Near_Call]
; ============================================================================

sub_FFF79DAF:
  ; XREF IN: 0xFFF87F4C(Data_Offset)
  FFF79DAF  6E67              pushm   r6-r7
  FFF79DB1  6040              sub     #4, sp
  FFF79DB3  EF02              mov.l   sp, r2
  FFF79DB5  6601              mov.l   #0, r1
  FFF79DB7  EF47              mov.l   r4, r7
  FFF79DB9  EF36              mov.l   r3, r6
  FFF79DBB  05A37CFF          bsr.a   sub_FFF71A5E  ; XREF OUT: 0xFFF71A5E:sub_FFF71A5E
  FFF79DBF  5805              movu.b  4+var_4[sp], r5
  FFF79DC1  6115              cmp     #1, r5
  FFF79DC3  211B              bne.b   loc_FFF79DDE  ; XREF OUT: 0xFFF79DDE:loc_FFF79DDE
  FFF79DC5  6040              sub     #4, sp
  FFF79DC7  A90D              mov.l   8+arg_0[sp], r5
  FFF79DC9  F80400            mov.b   #0, 8+var_8[sp]
  FFF79DCC  6601              mov.l   #0, r1
  FFF79DCE  EF62              mov.l   r6, r2
  FFF79DD0  EF74              mov.l   r7, r4
  FFF79DD2  5F53              movu.w  r5, r3
  FFF79DD4  056E79FF          bsr.a   sub_FFF71742  ; XREF OUT: 0xFFF71742:sub_FFF71742
  FFF79DD8  6240              add     #4, sp
  FFF79DDA  6101              cmp     #0, r1
  FFF79DDC  2809              bge.b   loc_FFF79DE5  ; XREF OUT: 0xFFF79DE5:loc_FFF79DE5
loc_FFF79DDE:
  ; XREF IN: 0xFFF79DC3(Code_Near_Jump)
  FFF79DDE  FB1AFFB9          mov.l   #-4601h, r1
  FFF79DE2  3F6703            rtsd    #0Ch, r6-r7
loc_FFF79DE5:
  ; XREF IN: 0xFFF79DDC(Code_Near_Jump)
  FFF79DE5  A901              mov.l   4+arg_0[sp], r1
  FFF79DE7  3F6703            rtsd    #0Ch, r6-r7
