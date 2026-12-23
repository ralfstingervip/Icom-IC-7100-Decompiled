; ============================================================================
; Function: sub_142E
; Address:  0x0000142E - 0x00001452 (size=36 bytes, chunks=1)
; Callers (1):
;   <- 0x0000159A (sub_1452) [Code_Near_Call]
; ============================================================================

sub_142E:
  ; XREF IN: 0x0000159A(Code_Near_Call)
  0000142E  01106DF2          stm.l   er2-er3, @-sp
  00001432  0C8A              mov.b   r0l, r2l
  00001434  6818              mov.b   @er1, r0l
  00001436  01006F73000C      mov.l   @(arg_0:16,sp), er3
  0000143C  6830              mov.b   @er3, r0h
  0000143E  0808              add.b   r0h, r0l
  00001440  158A              xor.b   r0l, r2l
  00001442  689A              mov.b   r2l, @er1
  00001444  6838              mov.b   @er3, r0l
  00001446  0A08              inc.b   r0l
  00001448  68B8              mov.b   r0l, @er3
  0000144A  0CA8              mov.b   r2l, r0l
  0000144C  01106D73          ldm.l   @sp+, er2-er3
  00001450  5470              rts
