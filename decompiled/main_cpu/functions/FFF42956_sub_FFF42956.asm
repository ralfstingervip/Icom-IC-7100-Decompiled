; ============================================================================
; Function: sub_FFF42956
; Address:  0xFFF42956 - 0xFFF42998 (size=66 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF42697 (sub_FFF42697) [Code_Near_Call]
;   <- 0xFFF42787 (sub_FFF42760) [Code_Near_Call]
;   <- 0xFFF42850 (sub_FFF42830) [Code_Near_Call]
;   <- 0xFFF4293B (sub_FFF42830) [Code_Near_Call]
; ============================================================================

sub_FFF42956:
  ; XREF IN: 0xFFF42787(Code_Near_Call)
  FFF42956  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF4295C  F052              bset    #2, [r5].b
  FFF4295E  6611              mov.l   #1, r1
  FFF42960  2E18              bra.b   loc_FFF42978  ; XREF OUT: 0xFFF42978:loc_FFF42978
loc_FFF42962:
  ; XREF IN: 0xFFF4293B(Code_Near_Call)
  FFF42962  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42968  F05A              bclr    #2, [r5].b
  FFF4296A  6611              mov.l   #1, r1
  FFF4296C  2E0C              bra.b   loc_FFF42978  ; XREF OUT: 0xFFF42978:loc_FFF42978
loc_FFF4296E:
  ; XREF IN: 0xFFF42697(Code_Near_Call), 0xFFF42850(Code_Near_Call)
  FFF4296E  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF42974  F051              bset    #1, [r5].b
  FFF42976  6601              mov.l   #0, r1
loc_FFF42978:
  ; XREF IN: 0xFFF42960(Code_Near_Jump), 0xFFF4296C(Code_Near_Jump)
  FFF42978  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF4297E  7C01              btst    #0, r1
  FFF42980  FCEC52            bmgeu   #3, [r5].b
  FFF42983  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF42988  7C01              btst    #0, r1
  FFF4298A  FCF15220          bmgeu   #4, 20h[r5].b
  FFF4298E  FB522BDA0000      mov.l   #byte_DA2B, r5  ; XREF OUT: 0x0000DA2B:byte_DA2B
  FFF42994  3C5500            mov.b   #0, 5[r5]
  FFF42997  02                rts
