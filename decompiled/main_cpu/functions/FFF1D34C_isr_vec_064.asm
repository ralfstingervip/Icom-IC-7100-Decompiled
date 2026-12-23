; ============================================================================
; Function: isr_vec_064
; Address:  0xFFF1D34C - 0xFFF1D385 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF00100 (non-func) [Code_Near_Jump]
; ============================================================================

isr_vec_064:
  ; XREF IN: 0xFFF00100(Code_Near_Jump)
  FFF1D34C  FB5E007008        mov.l   #ICU_IR_BASE, r5  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF1D351  F2580053          bclr    #0, 5300h[r5].b
  FFF1D355  F2580802          bclr    #0, 208h[r5].b
  FFF1D359  FB5E03C008        mov.l   #byte_8C003, r5  ; XREF OUT: 0x0008C003:byte_8C003
  FFF1D35E  F55440            btst    #4, 40h[r5].b
  FFF1D361  2023              beq.b   loc_FFF1D384  ; XREF OUT: 0xFFF1D384:loc_FFF1D384
  FFF1D363  FB5E50D106        mov.l   #6D150h, r5
  FFF1D368  FB4E01C008        mov.l   #byte_8C001, r4  ; XREF OUT: 0x0008C001:byte_8C001
loc_FFF1D36D:
  ; XREF IN: 0xFFF1D373(Code_Near_Jump)
  FFF1D36D  F54040            btst    #0, 40h[r4].b
  FFF1D370  1D                bne.s   loc_FFF1D375  ; XREF OUT: 0xFFF1D375:loc_FFF1D375
  FFF1D371  6015              sub     #1, r5
  FFF1D373  21FA              bne.b   loc_FFF1D36D  ; XREF OUT: 0xFFF1D36D:loc_FFF1D36D
loc_FFF1D375:
  ; XREF IN: 0xFFF1D370(Code_Near_Jump)
  FFF1D375  6105              cmp     #0, r5
  FFF1D377  FCDB54            scgtu.l r5
  FFF1D37A  EF54              mov.l   r5, r4
  FFF1D37C  FB52FAAA0000      mov.l   #byte_AAFA, r5  ; XREF OUT: 0x0000AAFA:byte_AAFA
  FFF1D382  C354              mov.b   r4, [r5]
loc_FFF1D384:
  ; XREF IN: 0xFFF1D361(Code_Near_Jump)
  FFF1D384  02                rts
