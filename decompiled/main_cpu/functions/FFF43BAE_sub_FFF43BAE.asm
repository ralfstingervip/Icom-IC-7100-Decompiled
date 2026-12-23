; ============================================================================
; Function: sub_FFF43BAE
; Address:  0xFFF43BAE - 0xFFF43BC1 (size=42 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF4EB54 (sub_FFF4EB2B) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF4EE84 (sub_FFF4EE84) [Code_Near_Call]
;   -> 0xFFF4EE8D (sub_FFF4EE8D) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF43BAE..0xFFF43BC1 ---
sub_FFF43BAE:
  ; XREF IN: 0xFFF4EB54(Code_Near_Jump)
  FFF43BAE  05D6B200          bsr.a   sub_FFF4EE84  ; XREF OUT: 0xFFF4EE84:sub_FFF4EE84
  FFF43BB2  6121              cmp     #2, r1
  FFF43BB4  1E                bne.s   loc_FFF43BBA  ; XREF OUT: 0xFFF43BBA:loc_FFF43BBA
  FFF43BB5  05D8B200          bsr.a   sub_FFF4EE8D  ; XREF OUT: 0xFFF4EE8D:sub_FFF4EE8D
  FFF43BB9  0C                bra.s   loc_FFF43BBD  ; XREF OUT: 0xFFF43BBD:loc_FFF43BBD
loc_FFF43BBA:
  ; XREF IN: 0xFFF43BB4(Code_Near_Jump)
  FFF43BBA  7541FF            mov.l   #-1, r1
loc_FFF43BBD:
  ; XREF IN: 0xFFF43BB9(Code_Near_Jump)
  FFF43BBD  04C91400          bra.a   loc_FFF45086  ; XREF OUT: 0xFFF45086:loc_FFF45086
; --- Chunk 0xFFF45086..0xFFF4509D ---
loc_FFF45086:
  ; XREF IN: 0xFFF43BBD(Code_Near_Jump)
  FFF45086  FB328EDC0000      mov.l   #byte_DC8E, r3  ; XREF OUT: 0x0000DC8E:byte_DC8E
  FFF4508C  5B11              movu.b  r1, r1
  FFF4508E  4431              cmp     [r3], r1
  FFF45090  200C              beq.b   loc_FFF4509C  ; XREF OUT: 0xFFF4509C:loc_FFF4509C
  FFF45092  FB5261DC0000      mov.l   #byte_DC61, r5  ; XREF OUT: 0x0000DC61:byte_DC61
  FFF45098  F054              bset    #4, [r5].b
  FFF4509A  C331              mov.b   r1, [r3]
loc_FFF4509C:
  ; XREF IN: 0xFFF45090(Code_Near_Jump)
  FFF4509C  02                rts
