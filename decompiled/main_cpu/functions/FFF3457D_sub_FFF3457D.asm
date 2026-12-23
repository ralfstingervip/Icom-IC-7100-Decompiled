; ============================================================================
; Function: sub_FFF3457D
; Address:  0xFFF3457D - 0xFFF345A5 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3893B (sub_FFF3893B) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF3457D:
  ; XREF IN: 0xFFF3893B(Code_Near_Jump), 0xFFF7FC30(Data_Offset)
  FFF3457D  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF34583  5841              movu.b  [r4], r1
  FFF34585  6101              cmp     #0, r1
  FFF34587  201A              beq.b   loc_FFF345A1  ; XREF OUT: 0xFFF345A1:loc_FFF345A1
  FFF34589  6603              mov.l   #0, r3
  FFF3458B  61A1              cmp     #0Ah, r1
  FFF3458D  210E              bne.b   loc_FFF3459B  ; XREF OUT: 0xFFF3459B:loc_FFF3459B
  FFF3458F  FB225836F5FF      mov.l   #sub_FFF53658, r2  ; XREF OUT: 0xFFF53658:sub_FFF53658
  FFF34595  6604              mov.l   #0, r4
  FFF34597  04D6C9FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF3459B:
  ; XREF IN: 0xFFF3458D(Code_Near_Jump)
  FFF3459B  6612              mov.l   #1, r2
  FFF3459D  0411CAFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF345A1:
  ; XREF IN: 0xFFF34587(Code_Near_Jump)
  FFF345A1  F8445E            mov.b   #5Eh, [r4] ; '^'
  FFF345A4  02                rts
