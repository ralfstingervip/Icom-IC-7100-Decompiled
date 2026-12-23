; ============================================================================
; Function: sub_FFF537AD
; Address:  0xFFF537AD - 0xFFF537EE (size=65 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF53DE9 (sub_FFF53DB9) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Jump]
; ============================================================================

sub_FFF537AD:
  ; XREF IN: 0xFFF53DE9(Code_Near_Call)
  FFF537AD  FB32618D0000      mov.l   #byte_8D61, r3  ; XREF OUT: 0x00008D61:byte_8D61
  FFF537B3  5834              movu.b  [r3], r4
  FFF537B5  5815              movu.b  [r1], r5
  FFF537B7  75545E            cmp     #5Eh, r4 ; '^'
  FFF537BA  2122              bne.b   loc_FFF537DC  ; XREF OUT: 0xFFF537DC:loc_FFF537DC
  FFF537BC  6603              mov.l   #0, r3
  FFF537BE  6135              cmp     #3, r5
  FFF537C0  2112              bne.b   loc_FFF537D2  ; XREF OUT: 0xFFF537D2:loc_FFF537D2
  FFF537C2  FB223A36F5FF      mov.l   #sub_FFF5363A, r2  ; XREF OUT: 0xFFF5363A:sub_FFF5363A
  FFF537C8  6604              mov.l   #0, r4
  FFF537CA  6691              mov.l   #9, r1
  FFF537CC  05A1D7FB          bsr.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
  FFF537D0  2E12              bra.b   loc_FFF537E2  ; XREF OUT: 0xFFF537E2:loc_FFF537E2
loc_FFF537D2:
  ; XREF IN: 0xFFF537C0(Code_Near_Jump)
  FFF537D2  6612              mov.l   #1, r2
  FFF537D4  6621              mov.l   #2, r1
  FFF537D6  05D8D7FB          bsr.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
  FFF537DA  2E0E              bra.b   loc_FFF537E8  ; XREF OUT: 0xFFF537E8:loc_FFF537E8
loc_FFF537DC:
  ; XREF IN: 0xFFF537BA(Code_Near_Jump)
  FFF537DC  6135              cmp     #3, r5
  FFF537DE  1F                bne.s   loc_FFF537E5  ; XREF OUT: 0xFFF537E5:loc_FFF537E5
  FFF537DF  F83409            mov.b   #9, [r3]
loc_FFF537E2:
  ; XREF IN: 0xFFF537D0(Code_Near_Jump)
  FFF537E2  6611              mov.l   #1, r1
  FFF537E4  0E                bra.s   loc_FFF537EA  ; XREF OUT: 0xFFF537EA:loc_FFF537EA
loc_FFF537E5:
  ; XREF IN: 0xFFF537DE(Code_Near_Jump)
  FFF537E5  F83402            mov.b   #2, [r3]
loc_FFF537E8:
  ; XREF IN: 0xFFF537DA(Code_Near_Jump)
  FFF537E8  6621              mov.l   #2, r1
loc_FFF537EA:
  ; XREF IN: 0xFFF537E4(Code_Near_Jump)
  FFF537EA  04E623FB          bra.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
