; ============================================================================
; Function: sub_41D8
; Address:  0x000041D8 - 0x000041EA (size=18 bytes, chunks=1)
; Callers (2):
;   <- 0x00004256 (sub_4248) [Code_Near_Call]
;   <- 0x00004728 (sub_4648) [Code_Near_Call]
; ============================================================================

sub_41D8:
  ; XREF IN: 0x00004256(Code_Near_Call), 0x00004728(Code_Near_Call)
  000041D8  0C80              mov.b   r0l, r0h
  000041DA  E0F0              and.b   #0xF0, r0h
  000041DC  1100              shlr.b  r0h
  000041DE  0C09              mov.b   r0h, r1l
  000041E0  1149              shlr.b  #2, r1l
  000041E2  E80F              and.b   #0xF, r0l
  000041E4  0808              add.b   r0h, r0l
  000041E6  0898              add.b   r1l, r0l
  000041E8  5470              rts
