; ============================================================================
; Function: sub_434E
; Address:  0x0000434E - 0x0000437E (size=48 bytes, chunks=1)
; Callers (1):
;   <- 0x000042D8 (sub_4272) [Code_Near_Call]
; ============================================================================

sub_434E:
  ; XREF IN: 0x000042D8(Code_Near_Call)
  0000434E  1899              sub.b   r1l, r1l
  00004350  6A89E268          mov.b   r1l, @0xFFFFE268:16  ; XREF OUT: 0xFFFFE268
  00004354  6A89E269          mov.b   r1l, @0xFFFFE269:16  ; XREF OUT: 0xFFFFE269
  00004358  0480              orc     #0x80, ccr
  0000435A  7FDE7250          bclr    #5, @0xFFFFFFDE:8  ; XREF OUT: 0xFFFFFFDE
  0000435E  F820              mov.b   #0x20, r0l ; ' '
  00004360  388B              mov.b   r0l, @0xFFFFFF8B:8  ; XREF OUT: 0xFFFFFF8B
  00004362  6B00FF80          mov.w   @0xFFFFFF80:16, r0  ; XREF OUT: 0xFFFFFF80
  00004366  79100999          add.w   #0x999, r0
  0000436A  6B80FF82          mov.w   r0, @0xFFFFFF82:16  ; XREF OUT: 0xFFFFFF82
  0000436E  7F8A7070          bset    #7, @0xFFFFFF8A:8  ; XREF OUT: 0xFFFFFF8A
  00004372  7F8D7200          bclr    #0, @0xFFFFFF8D:8  ; XREF OUT: 0xFFFFFF8D
  00004376  7F8C7000          bset    #0, @0xFFFFFF8C:8  ; XREF OUT: 0xFFFFFF8C
  0000437A  067F              andc    #0x7F, ccr
  0000437C  5470              rts
