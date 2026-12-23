; ============================================================================
; Function: sub_FFF3919A
; Address:  0xFFF3919A - 0xFFF391C0 (size=38 bytes, chunks=1)
; Callees (4):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF659E5 (sub_FFF659E5) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF3919A:
  ; XREF IN: 0xFFF391C4(Data_Offset)
  FFF3919A  3944E2            bsr.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF3919D  0548C802          bsr.a   sub_FFF659E5  ; XREF OUT: 0xFFF659E5:sub_FFF659E5
  FFF391A1  6101              cmp     #0, r1
  FFF391A3  2112              bne.b   loc_FFF391B5  ; XREF OUT: 0xFFF391B5:loc_FFF391B5
  FFF391A5  6604              mov.l   #0, r4
  FFF391A7  FB228091F3FF      mov.l   #sub_FFF39180, r2  ; XREF OUT: 0xFFF39180:sub_FFF39180
  FFF391AD  6611              mov.l   #1, r1
  FFF391AF  EF43              mov.l   r4, r3
  FFF391B1  04BC7DFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF391B5:
  ; XREF IN: 0xFFF391A3(Code_Near_Jump)
  FFF391B5  6612              mov.l   #1, r2
  FFF391B7  75413E            mov.l   #3Eh, r1 ; '>'
  FFF391BA  6603              mov.l   #0, r3
  FFF391BC  04F27DFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
