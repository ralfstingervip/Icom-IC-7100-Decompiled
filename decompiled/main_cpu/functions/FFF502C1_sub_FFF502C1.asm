; ============================================================================
; Function: sub_FFF502C1
; Address:  0xFFF502C1 - 0xFFF502D9 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF502B5 (sub_FFF50296) [Code_Near_Jump]
;   <- 0xFFF50323 (sub_FFF50320) [Code_Near_Call]
; ============================================================================

sub_FFF502C1:
  ; XREF IN: 0xFFF502B5(Code_Near_Jump), 0xFFF50323(Code_Near_Call)
  FFF502C1  7FB8              clrpsw  i
loc_FFF502C3:
  ; XREF IN: 0xFFF502C8(Code_Near_Jump)
  FFF502C3  FD6A05            mvfc    psw, r5
  FFF502C6  7D05              btst    #10h, r5
  FFF502C8  21FB              bne.b   loc_FFF502C3  ; XREF OUT: 0xFFF502C3:loc_FFF502C3
  FFF502CA  6605              mov.l   #0, r5
  FFF502CC  FB428C0E0000      mov.l   #byte_E8C, r4  ; XREF OUT: 0x00000E8C:byte_E8C
  FFF502D2  A04D              mov.l   r5, 4[r4]
  FFF502D4  E345              mov.l   r5, [r4]
  FFF502D6  7FA8              setpsw  i
  FFF502D8  02                rts
