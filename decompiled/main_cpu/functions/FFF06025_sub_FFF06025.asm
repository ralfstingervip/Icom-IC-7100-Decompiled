; ============================================================================
; Function: sub_FFF06025
; Address:  0xFFF06025 - 0xFFF06042 (size=29 bytes, chunks=1)
; ============================================================================

sub_FFF06025:
  FFF06025  7FB8              clrpsw  i
loc_FFF06027:
  ; XREF IN: 0xFFF0602C(Code_Near_Jump)
  FFF06027  FD6A05            mvfc    psw, r5
  FFF0602A  7D05              btst    #10h, r5
  FFF0602C  21FB              bne.b   loc_FFF06027  ; XREF OUT: 0xFFF06027:loc_FFF06027
  FFF0602E  FB5E288008        mov.l   #WDT_TCSR_WINA, r5  ; XREF OUT: 0x00088028:WDT_TCSR_WINA
  FFF06033  F859FFA5          mov.w   #-5A01h, [r5]
  FFF06037  F859FE5A          mov.w   #5AFEh, [r5]
  FFF0603B  F959015F5A        mov.w   #5A5Fh, 2[r5]
loc_FFF06040:
  ; XREF IN: 0xFFF06040(Code_Near_Jump)
  FFF06040  2E00              bra.b   loc_FFF06040  ; XREF OUT: 0xFFF06040:loc_FFF06040
