; ============================================================================
; Function: sub_FFF5BCB1
; Address:  0xFFF5BCB1 - 0xFFF5BCDC (size=43 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF31366 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF547A6 (sub_FFF54755) [Code_Near_Call]
; ============================================================================

sub_FFF5BCB1:
  ; XREF IN: 0xFFF31366(Code_Near_Call), 0xFFF547A6(Code_Near_Call)
  FFF5BCB1  6080              sub     #8, sp
  FFF5BCB3  A00A              mov.l   r2, 8+var_4[sp]
  FFF5BCB5  E301              mov.l   r1, 8+var_8[sp]
  FFF5BCB7  7FB8              clrpsw  i
loc_FFF5BCB9:
  ; XREF IN: 0xFFF5BCBE(Code_Near_Jump)
  FFF5BCB9  FD6A05            mvfc    psw, r5
  FFF5BCBC  7D05              btst    #10h, r5
  FFF5BCBE  21FB              bne.b   loc_FFF5BCB9  ; XREF OUT: 0xFFF5BCB9:loc_FFF5BCB9
  FFF5BCC0  EC01              mov.l   8+var_8[sp], r1
  FFF5BCC2  FB220BFF0000      mov.l   #byte_FF0B, r2  ; XREF OUT: 0x0000FF0B:byte_FF0B
  FFF5BCC8  6693              mov.l   #9, r3
  FFF5BCCA  7F8F              smovf
  FFF5BCCC  A809              mov.l   8+var_4[sp], r1
  FFF5BCCE  66A3              mov.l   #0Ah, r3
  FFF5BCD0  FB2214FF0000      mov.l   #byte_FF14, r2  ; XREF OUT: 0x0000FF14:byte_FF14
  FFF5BCD6  7F8F              smovf
  FFF5BCD8  7FA8              setpsw  i
  FFF5BCDA  6702              rtsd    #2
