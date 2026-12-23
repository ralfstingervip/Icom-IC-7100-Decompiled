; ============================================================================
; Function: sub_FFF06E2F
; Address:  0xFFF06E2F - 0xFFF06E59 (size=42 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1D33D (sub_FFF1CF3E) [Code_Near_Call]
; ============================================================================

sub_FFF06E2F:
  ; XREF IN: 0xFFF1D33D(Code_Near_Call)
  FFF06E2F  7FB8              clrpsw  i
loc_FFF06E31:
  ; XREF IN: 0xFFF06E36(Code_Near_Jump)
  FFF06E31  FD6A05            mvfc    psw, r5
  FFF06E34  7D05              btst    #10h, r5
  FFF06E36  21FB              bne.b   loc_FFF06E31  ; XREF OUT: 0xFFF06E31:loc_FFF06E31
  FFF06E38  FB4E007008        mov.l   #ICU_IR_BASE, r4  ; XREF OUT: 0x00087000:ICU_IR_BASE
  FFF06E3D  FA44521200        mov.b   #0, 1252h[r4]
  FFF06E42  F24F1B02          bclr    #7, 21Bh[r4].b
  FFF06E46  F24E1B02          bclr    #6, 21Bh[r4].b
  FFF06E4A  F2481C02          bclr    #0, 21Ch[r4].b
  FFF06E4E  F24A0802          bclr    #2, 208h[r4].b
  FFF06E52  F24D0E02          bclr    #5, 20Eh[r4].b
  FFF06E56  7FA8              setpsw  i
  FFF06E58  02                rts
