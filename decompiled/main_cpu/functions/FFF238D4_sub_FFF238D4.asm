; ============================================================================
; Function: sub_FFF238D4
; Address:  0xFFF238D4 - 0xFFF238F8 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23779 (sub_FFF23770) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF14568 (sub_FFF14568) [Code_Near_Call]
;   -> 0xFFF21262 (sub_FFF21262) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF238D4:
  ; XREF IN: 0xFFF23779(Code_Near_Call)
  FFF238D4  FB52A9D50000      mov.l   #byte_D5A9, r5  ; XREF OUT: 0x0000D5A9:byte_D5A9
  FFF238DA  F456              btst    #6, [r5].b
  FFF238DC  211B              bne.b   loc_FFF238F7  ; XREF OUT: 0xFFF238F7:loc_FFF238F7
  FFF238DE  F056              bset    #6, [r5].b
  FFF238E0  F05B              bclr    #3, [r5].b
  FFF238E2  6601              mov.l   #0, r1
  FFF238E4  05840CFF          bsr.a   sub_FFF14568  ; XREF OUT: 0xFFF14568:sub_FFF14568
  FFF238E8  397AD9            bsr.w   sub_FFF21262  ; XREF OUT: 0xFFF21262:sub_FFF21262
  FFF238EB  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF238F1  F054              bset    #4, [r5].b
  FFF238F3  04F2BAFE          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
loc_FFF238F7:
  ; XREF IN: 0xFFF238DC(Code_Near_Jump)
  FFF238F7  02                rts
