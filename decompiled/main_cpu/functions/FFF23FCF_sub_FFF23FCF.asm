; ============================================================================
; Function: sub_FFF23FCF
; Address:  0xFFF23FCF - 0xFFF23FFD (size=46 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23DB9 (sub_FFF23DA8) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF1578B (sub_FFF1578B) [Code_Near_Call]
;   -> 0xFFF15713 (sub_FFF15713) [Code_Near_Call]
;   -> 0xFFF15FF2 (sub_FFF15FF2) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
; ============================================================================

sub_FFF23FCF:
  ; XREF IN: 0xFFF23DB9(Code_Near_Call)
  FFF23FCF  7EA6              push.l  r6
  FFF23FD1  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23FD7  5845              movu.b  [r4], r5
  FFF23FD9  755512            cmp     #12h, r5
  FFF23FDC  1E                bne.s   loc_FFF23FE2  ; XREF OUT: 0xFFF23FE2:loc_FFF23FE2
  FFF23FDD  05AE17FF          bsr.a   sub_FFF1578B  ; XREF OUT: 0xFFF1578B:sub_FFF1578B
  FFF23FE1  08                bra.s   loc_FFF23FE9  ; XREF OUT: 0xFFF23FE9:loc_FFF23FE9
loc_FFF23FE2:
  ; XREF IN: 0xFFF23FDC(Code_Near_Jump)
  FFF23FE2  6175              cmp     #7, r5
  FFF23FE4  18                bne.s   loc_FFF23FEC  ; XREF OUT: 0xFFF23FEC:loc_FFF23FEC
  FFF23FE5  052E17FF          bsr.a   sub_FFF15713  ; XREF OUT: 0xFFF15713:sub_FFF15713
loc_FFF23FE9:
  ; XREF IN: 0xFFF23FE1(Code_Near_Jump)
  FFF23FE9  6616              mov.l   #1, r6
  FFF23FEB  0F                bra.s   loc_FFF23FF2  ; XREF OUT: 0xFFF23FF2:loc_FFF23FF2
loc_FFF23FEC:
  ; XREF IN: 0xFFF23FE4(Code_Near_Jump)
  FFF23FEC  050620FF          bsr.a   sub_FFF15FF2  ; XREF OUT: 0xFFF15FF2:sub_FFF15FF2
  FFF23FF0  EF16              mov.l   r1, r6
loc_FFF23FF2:
  ; XREF IN: 0xFFF23FEB(Code_Near_Jump)
  FFF23FF2  6611              mov.l   #1, r1
  FFF23FF4  059305FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF23FF8  EF61              mov.l   r6, r1
  FFF23FFA  3F6601            rtsd    #4, r6-r6
