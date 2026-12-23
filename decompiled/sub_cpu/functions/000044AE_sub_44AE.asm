; ============================================================================
; Function: sub_44AE
; Address:  0x000044AE - 0x000044EE (size=64 bytes, chunks=1)
; Callers (1):
;   <- 0x0000637A (App_Vec_000_Reset) [Code_Near_Call]
; Callees (1):
;   -> 0x0000617E (sub_617E) [Code_Near_Call]
; ============================================================================

sub_44AE:
  ; XREF IN: 0x0000637A(Code_Near_Call)
  000044AE  1B97              subs    #4, sp
  000044B0  7A0000FFE26A      mov.l   #unk_FFE26A, er0  ; XREF OUT: 0x00FFE26A:unk_FFE26A
  000044B6  1A91              sub.l   er1, er1
  000044B8  F91C              mov.b   #0x1C, r1l
  000044BA  010069F1          mov.l   er1, @sp
  000044BE  1899              sub.b   r1l, r1l
  000044C0  5E00617E          jsr     sub_617E:24  ; XREF OUT: 0x0000617E:sub_617E
  000044C4  7A0000FF0001      mov.l   #dword_FF0001, er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  000044CA  7D007050          bset    #5, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  000044CE  7D007260          bclr    #6, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  000044D2  7D007270          bclr    #7, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  000044D6  7FDD7260          bclr    #6, @0xFFFFFFDD:8  ; XREF OUT: 0xFFFFFFDD
  000044DA  F802              mov.b   #2, r0l
  000044DC  6AA800FF055A      mov.b   r0l, @dword_FF055A:32  ; XREF OUT: 0x00FF055A:dword_FF055A
  000044E2  F880              mov.b   #0x80, r0l
  000044E4  6AA800FF0558      mov.b   r0l, @byte_FF0558:32  ; XREF OUT: 0x00FF0558:byte_FF0558
  000044EA  0B97              adds    #4, sp
  000044EC  5470              rts
