; ============================================================================
; Function: sub_FFF54D93
; Address:  0xFFF54D93 - 0xFFF54DAC (size=25 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF348A4 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF54C95 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF5C1BB (sub_FFF5C180) [Code_Near_Call]
;   <- 0xFFF5C1FA (sub_FFF5C1D3) [Code_Near_Call]
; ============================================================================

sub_FFF54D93:
  ; XREF IN: 0xFFF348A4(Code_Near_Call), 0xFFF54C95(Code_Near_Call), 0xFFF5C1BB(Code_Near_Call), 0xFFF5C1FA(Code_Near_Call)
  FFF54D93  7FB8              clrpsw  i
loc_FFF54D95:
  ; XREF IN: 0xFFF54D9A(Code_Near_Jump)
  FFF54D95  FD6A05            mvfc    psw, r5
  FFF54D98  7D05              btst    #10h, r5
  FFF54D9A  21FB              bne.b   loc_FFF54D95  ; XREF OUT: 0xFFF54D95:loc_FFF54D95
  FFF54D9C  FB527C0F0000      mov.l   #byte_F7C, r5  ; XREF OUT: 0x00000F7C:byte_F7C
  FFF54DA2  F053              bset    #3, [r5].b
  FFF54DA4  F95912FFFF        mov.w   #-1, 24h[r5]
  FFF54DA9  7FA8              setpsw  i
  FFF54DAB  02                rts
