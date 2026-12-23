; ============================================================================
; Function: sub_16FA
; Address:  0x000016FA - 0x0000171E (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0x000015E0 (sub_1452) [Code_Near_Call]
;   <- 0x000015FE (sub_1452) [Code_Near_Call]
; ============================================================================

sub_16FA:
  ; XREF IN: 0x000015E0(Code_Near_Call), 0x000015FE(Code_Near_Call)
  000016FA  01106DF2          stm.l   er2-er3, @-sp
  000016FE  0F82              mov.l   er0, er2
  00001700  400E              bra     loc_1710:8  ; XREF OUT: 0x00001710:loc_1710
loc_1702:
  ; XREF IN: 0x00001716(Code_Near_Jump)
  00001702  6C18              mov.b   @er1+, r0l
  00001704  68A8              mov.b   r0l, @er2
  00001706  0B72              inc.l   #1, er2
  00001708  1B73              dec.l   #1, er3
  0000170A  01006FF3000C      mov.l   er3, @(arg_0:16,sp)
loc_1710:
  ; XREF IN: 0x00001700(Code_Near_Jump)
  00001710  01006F73000C      mov.l   @(arg_0:16,sp), er3
  00001716  46EA              bne     loc_1702:8  ; XREF OUT: 0x00001702:loc_1702
  00001718  01106D73          ldm.l   @sp+, er2-er3
  0000171C  5470              rts
