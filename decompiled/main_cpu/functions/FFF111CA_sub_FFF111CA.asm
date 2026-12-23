; ============================================================================
; Function: sub_FFF111CA
; Address:  0xFFF111CA - 0xFFF111E5 (size=27 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF11039 (sub_FFF11039) [Code_Near_Call]
; ============================================================================

sub_FFF111CA:
  ; XREF IN: 0xFFF23ADE(Data_Offset)
  FFF111CA  396FFE            bsr.w   sub_FFF11039  ; XREF OUT: 0xFFF11039:sub_FFF11039
  FFF111CD  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF111D3  A9C5              mov.l   18h[r4], r5
  FFF111D5  6105              cmp     #0, r5
  FFF111D7  13                beq.s   loc_FFF111DA  ; XREF OUT: 0xFFF111DA:loc_FFF111DA
  FFF111D8  7F15              jsr     r5
loc_FFF111DA:
  ; XREF IN: 0xFFF111D7(Code_Near_Jump)
  FFF111DA  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF111E0  F054              bset    #4, [r5].b
  FFF111E2  6601              mov.l   #0, r1
  FFF111E4  02                rts
