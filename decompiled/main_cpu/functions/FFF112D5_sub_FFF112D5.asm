; ============================================================================
; Function: sub_FFF112D5
; Address:  0xFFF112D5 - 0xFFF112F0 (size=27 bytes, chunks=1)
; ============================================================================

sub_FFF112D5:
  ; XREF IN: 0xFFF7E4A8(Data_Offset)
  FFF112D5  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF112DB  B145              movu.b  4[r4], r5
  FFF112DD  FB32B3C20000      mov.l   #byte_C2B3, r3  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF112E3  64F5              and     #0Fh, r5
  FFF112E5  8145              mov.b   r5, 4[r4]
  FFF112E7  F6307D01          btst    #0, 17Dh[r3].b
  FFF112EB  FCE94204          bmgeu   #2, 4[r4].b
  FFF112EF  02                rts
