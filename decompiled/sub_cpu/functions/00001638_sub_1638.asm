; ============================================================================
; Function: sub_1638
; Address:  0x00001638 - 0x00001674 (size=60 bytes, chunks=1)
; Callers (1):
;   <- 0x0000167A (sub_1674) [Code_Near_Call]
; ============================================================================

sub_1638:
  ; XREF IN: 0x0000167A(Code_Near_Call)
  00001638  1888              sub.b   r0l, r0l
  0000163A  6AA800FF0562      mov.b   r0l, @dword_FF0562:32  ; XREF OUT: 0x00FF0562:dword_FF0562
  00001640  7FDD7050          bset    #5, @0xFFFFFFDD:8  ; XREF OUT: 0xFFFFFFDD
  00001644  6A3800FF00007210  bclr    #1, @byte_FF0000:32  ; XREF OUT: 0x00FF0000:byte_FF0000
  0000164C  7A0000FF0001      mov.l   #dword_FF0001, er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  00001652  7D007050          bset    #5, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  00001656  7D007260          bclr    #6, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  0000165A  7D007270          bclr    #7, @er0  ; XREF OUT: 0x00FF0001:dword_FF0001
  0000165E  7FDD7260          bclr    #6, @0xFFFFFFDD:8  ; XREF OUT: 0xFFFFFFDD
  00001662  F802              mov.b   #2, r0l
  00001664  6AA800FF055A      mov.b   r0l, @dword_FF055A:32  ; XREF OUT: 0x00FF055A:dword_FF055A
  0000166A  F880              mov.b   #0x80, r0l
  0000166C  6AA800FF0558      mov.b   r0l, @byte_FF0558:32  ; XREF OUT: 0x00FF0558:byte_FF0558
  00001672  5470              rts
