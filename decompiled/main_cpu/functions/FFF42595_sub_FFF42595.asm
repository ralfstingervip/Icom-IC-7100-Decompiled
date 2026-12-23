; ============================================================================
; Function: sub_FFF42595
; Address:  0xFFF42595 - 0xFFF425BE (size=41 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1B932 (sub_FFF1B771) [Code_Near_Call]
; ============================================================================

sub_FFF42595:
  ; XREF IN: 0xFFF1B932(Code_Near_Call)
  FFF42595  FB4294DA0000      mov.l   #byte_DA94, r4  ; XREF OUT: 0x0000DA94:byte_DA94
  FFF4259B  FB3293DA0000      mov.l   #byte_DA93, r3  ; XREF OUT: 0x0000DA93:byte_DA93
  FFF425A1  FB5240D90000      mov.l   #byte_D940, r5  ; XREF OUT: 0x0000D940:byte_D940
  FFF425A7  F04E              bclr    #6, [r4].b
  FFF425A9  F03F              bclr    #7, [r3].b
  FFF425AB  F55221            btst    #2, 21h[r5].b
  FFF425AE  210F              bne.b   loc_FFF425BD  ; XREF OUT: 0xFFF425BD:loc_FFF425BD
  FFF425B0  F046              bset    #6, [r4].b
  FFF425B2  FB5E05C008        mov.l   #byte_8C005, r5  ; XREF OUT: 0x0008C005:byte_8C005
  FFF425B7  F55340            btst    #3, 40h[r5].b
  FFF425BA  13                beq.s   loc_FFF425BD  ; XREF OUT: 0xFFF425BD:loc_FFF425BD
  FFF425BB  F037              bset    #7, [r3].b
loc_FFF425BD:
  ; XREF IN: 0xFFF425AE(Code_Near_Jump), 0xFFF425BA(Code_Near_Jump)
  FFF425BD  02                rts
