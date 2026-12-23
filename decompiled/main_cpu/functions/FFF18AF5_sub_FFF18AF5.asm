; ============================================================================
; Function: sub_FFF18AF5
; Address:  0xFFF18AF5 - 0xFFF18B18 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF19936 (sub_FFF19934) [Code_Near_Call]
; ============================================================================

sub_FFF18AF5:
  ; XREF IN: 0xFFF19936(Code_Near_Call)
  FFF18AF5  FB4245AA0000      mov.l   #byte_AA45, r4  ; XREF OUT: 0x0000AA45:byte_AA45
  FFF18AFB  F445              btst    #5, [r4].b
  FFF18AFD  201A              beq.b   loc_FFF18B17  ; XREF OUT: 0xFFF18B17:loc_FFF18B17
  FFF18AFF  FB32FCD90000      mov.l   #byte_D9FC, r3  ; XREF OUT: 0x0000D9FC:byte_D9FC
  FFF18B05  B135              movu.b  4[r3], r5
  FFF18B07  6165              cmp     #6, r5
  FFF18B09  290E              blt.b   loc_FFF18B17  ; XREF OUT: 0xFFF18B17:loc_FFF18B17
  FFF18B0B  F04D              bclr    #5, [r4].b
  FFF18B0D  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF18B13  F046              bset    #6, [r4].b
  FFF18B15  F055              bset    #5, [r5].b
loc_FFF18B17:
  ; XREF IN: 0xFFF18AFD(Code_Near_Jump), 0xFFF18B09(Code_Near_Jump)
  FFF18B17  02                rts
