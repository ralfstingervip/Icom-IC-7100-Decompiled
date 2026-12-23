; ============================================================================
; Function: sub_FFF345BC
; Address:  0xFFF345BC - 0xFFF345E4 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38AC8 (sub_FFF38AC8) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF345BC:
  ; XREF IN: 0xFFF38AC8(Code_Near_Jump), 0xFFF7FC3C(Data_Offset)
  FFF345BC  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF345C2  5841              movu.b  [r4], r1
  FFF345C4  6101              cmp     #0, r1
  FFF345C6  201A              beq.b   loc_FFF345E0  ; XREF OUT: 0xFFF345E0:loc_FFF345E0
  FFF345C8  6603              mov.l   #0, r3
  FFF345CA  6191              cmp     #9, r1
  FFF345CC  210E              bne.b   loc_FFF345DA  ; XREF OUT: 0xFFF345DA:loc_FFF345DA
  FFF345CE  FB227E0AF5FF      mov.l   #sub_FFF50A7E, r2  ; XREF OUT: 0xFFF50A7E:sub_FFF50A7E
  FFF345D4  6604              mov.l   #0, r4
  FFF345D6  0497C9FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF345DA:
  ; XREF IN: 0xFFF345CC(Code_Near_Jump)
  FFF345DA  6612              mov.l   #1, r2
  FFF345DC  04D2C9FD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF345E0:
  ; XREF IN: 0xFFF345C6(Code_Near_Jump)
  FFF345E0  F8445E            mov.b   #5Eh, [r4] ; '^'
  FFF345E3  02                rts
