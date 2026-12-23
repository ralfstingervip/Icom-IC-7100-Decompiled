; ============================================================================
; Function: sub_FFF708E5
; Address:  0xFFF708E5 - 0xFFF70909 (size=36 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF7095B (sub_FFF7095B) [Code_Near_Jump]
; ============================================================================

sub_FFF708E5:
  FFF708E5  FB3E000008        mov.l   #SYSTEM_BASE, r3  ; XREF OUT: 0x00080000:SYSTEM_BASE
  FFF708EA  A93D              mov.l   14h[r3], r5
  FFF708EC  EF24              mov.l   r2, r4
  FFF708EE  7B75              bclr    #17h, r5
  FFF708F0  A13D              mov.l   r5, 14h[r3]
  FFF708F2  FA34808287        mov.b   #-79h, 8280h[r3]
  FFF708F7  0A                bra.s   loc_FFF70901  ; XREF OUT: 0xFFF70901:loc_FFF70901
loc_FFF708F8:
  ; XREF IN: 0xFFF70905(Code_Near_Jump)
  FFF708F8  FD3815            movu.b  [r1+], r5
  FFF708FB  6014              sub     #1, r4
  FFF708FD  CB358182          mov.b   r5, 8281h[r3]
loc_FFF70901:
  ; XREF IN: 0xFFF708F7(Code_Near_Jump)
  FFF70901  5F44              movu.w  r4, r4
  FFF70903  6104              cmp     #0, r4
  FFF70905  21F3              bne.b   loc_FFF708F8  ; XREF OUT: 0xFFF708F8:loc_FFF708F8
  FFF70907  2E54              bra.b   sub_FFF7095B  ; XREF OUT: 0xFFF7095B:sub_FFF7095B
