; ============================================================================
; Function: sub_FFF408B3
; Address:  0xFFF408B3 - 0xFFF408D6 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF40713 (sub_FFF4070B) [Code_Near_Call]
; ============================================================================

sub_FFF408B3:
  ; XREF IN: 0xFFF40713(Code_Near_Call)
  FFF408B3  5B22              movu.b  r2, r2
  FFF408B5  EF14              mov.l   r1, r4
  FFF408B7  6601              mov.l   #0, r1
  FFF408B9  6102              cmp     #0, r2
  FFF408BB  2118              bne.b   loc_FFF408D3  ; XREF OUT: 0xFFF408D3:loc_FFF408D3
  FFF408BD  FB32340A0000      mov.l   #byte_A34, r3  ; XREF OUT: 0x00000A34:byte_A34
  FFF408C3  593555            movu.b  55h[r3], r5
  FFF408C6  6115              cmp     #1, r5
  FFF408C8  14                beq.s   loc_FFF408CC  ; XREF OUT: 0xFFF408CC:loc_FFF408CC
  FFF408C9  6175              cmp     #7, r5
  FFF408CB  18                bne.s   loc_FFF408D3  ; XREF OUT: 0xFFF408D3:loc_FFF408D3
loc_FFF408CC:
  ; XREF IN: 0xFFF408C8(Code_Near_Jump)
  FFF408CC  5F44              movu.w  r4, r4
  FFF408CE  06C53401          cmp     2[r3].uw, r4
  FFF408D2  13                beq.s   loc_FFF408D5  ; XREF OUT: 0xFFF408D5:loc_FFF408D5
loc_FFF408D3:
  ; XREF IN: 0xFFF408BB(Code_Near_Jump), 0xFFF408CB(Code_Near_Jump)
  FFF408D3  6611              mov.l   #1, r1
loc_FFF408D5:
  ; XREF IN: 0xFFF408D2(Code_Near_Jump)
  FFF408D5  02                rts
