; ============================================================================
; Function: sub_FFF39076
; Address:  0xFFF39076 - 0xFFF3909A (size=36 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF39076:
  ; XREF IN: 0xFFF3909E(Data_Offset)
  FFF39076  056FC902          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF3907A  6101              cmp     #0, r1
  FFF3907C  2113              bne.b   loc_FFF3908F  ; XREF OUT: 0xFFF3908F:loc_FFF3908F
  FFF3907E  6604              mov.l   #0, r4
  FFF39080  FB22478FF3FF      mov.l   #sub_FFF38F47, r2  ; XREF OUT: 0xFFF38F47:sub_FFF38F47
  FFF39086  754117            mov.l   #17h, r1
  FFF39089  EF43              mov.l   r4, r3
  FFF3908B  04E27EFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF3908F:
  ; XREF IN: 0xFFF3907C(Code_Near_Jump)
  FFF3908F  6612              mov.l   #1, r2
  FFF39091  75413E            mov.l   #3Eh, r1 ; '>'
  FFF39094  6603              mov.l   #0, r3
  FFF39096  04187FFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
