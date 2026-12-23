; ============================================================================
; Function: sub_FFF199C4
; Address:  0xFFF199C4 - 0xFFF199F0 (size=44 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF19901 (sub_FFF198C6) [Code_Near_Call]
;   <- 0xFFF19966 (sub_FFF19934) [Code_Near_Call]
;   <- 0xFFF1CE04 (sub_FFF1CD23) [Code_Near_Call]
; ============================================================================

sub_FFF199C4:
  ; XREF IN: 0xFFF19901(Code_Near_Call), 0xFFF19966(Code_Near_Call), 0xFFF1CE04(Code_Near_Call)
  FFF199C4  7FB8              clrpsw  i
loc_FFF199C6:
  ; XREF IN: 0xFFF199CB(Code_Near_Jump)
  FFF199C6  FD6A05            mvfc    psw, r5
  FFF199C9  7D05              btst    #10h, r5
  FFF199CB  21FB              bne.b   loc_FFF199C6  ; XREF OUT: 0xFFF199C6:loc_FFF199C6
  FFF199CD  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF199D2  FA44141140        mov.b   #40h, 1114h[r4] ; '@'
  FFF199D7  F14868            bclr    #0, 68h[r4].b
  FFF199DA  F2480D02          bclr    #0, 20Dh[r4].b
  FFF199DE  7FA8              setpsw  i
  FFF199E0  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF199E5  F15860            bclr    #0, 60h[r5].b
  FFF199E8  FB5E008108        mov.l   #byte_88100, r5  ; XREF OUT: 0x00088100:byte_88100
  FFF199ED  F058              bclr    #0, [r5].b
  FFF199EF  02                rts
