; ============================================================================
; Function: sub_FFF502D9
; Address:  0xFFF502D9 - 0xFFF50306 (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF502AC (sub_FFF50296) [Code_Near_Call]
;   <- 0xFFF50320 (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF502D9:
  ; XREF IN: 0xFFF502AC(Code_Near_Call), 0xFFF50320(Code_Near_Call)
  FFF502D9  6605              mov.l   #0, r5
  FFF502DB  FB422DE90000      mov.l   #byte_E92D, r4  ; XREF OUT: 0x0000E92D:byte_E92D
  FFF502E1  C345              mov.b   r5, [r4]
  FFF502E3  FB422EE90000      mov.l   #byte_E92E, r4  ; XREF OUT: 0x0000E92E:byte_E92E
  FFF502E9  C345              mov.b   r5, [r4]
  FFF502EB  7FB8              clrpsw  i
loc_FFF502ED:
  ; XREF IN: 0xFFF502F2(Code_Near_Jump)
  FFF502ED  FD6A05            mvfc    psw, r5
  FFF502F0  7D05              btst    #10h, r5
  FFF502F2  21FB              bne.b   loc_FFF502ED  ; XREF OUT: 0xFFF502ED:loc_FFF502ED
  FFF502F4  6605              mov.l   #0, r5
  FFF502F6  FB42B80D0000      mov.l   #byte_DB8, r4  ; XREF OUT: 0x00000DB8:byte_DB8
  FFF502FC  A04D              mov.l   r5, 4[r4]
  FFF502FE  E345              mov.l   r5, [r4]
  FFF50300  C745D0            mov.b   r5, 0D0h[r4]
  FFF50303  7FA8              setpsw  i
  FFF50305  02                rts
