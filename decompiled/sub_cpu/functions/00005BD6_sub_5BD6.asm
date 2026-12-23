; ============================================================================
; Function: sub_5BD6
; Address:  0x00005BD6 - 0x00005BE2 (size=20 bytes, chunks=2)
; Callers (1):
;   <- 0x000042E2 (sub_4272) [Code_Near_Call]
; ============================================================================

; --- Chunk 0x00005BD6..0x00005BE2 ---
sub_5BD6:
  ; XREF IN: 0x000042E2(Code_Near_Call)
  00005BD6  1800              sub.b   r0h, r0h
  00005BD8  6AA000FFE12A      mov.b   r0h, @dword_FFE12A:32  ; XREF OUT: 0x00FFE12A:dword_FFE12A
  00005BDE  5A005B64          jmp     loc_5B64:24  ; XREF OUT: 0x00005B64:loc_5B64
; --- Chunk 0x00005B64..0x00005B6C ---
loc_5B64:
  ; XREF IN: 0x00005BDE(Code_Near_Jump)
  00005B64  F8FF              mov.b   #0xFF, r0l
  00005B66  6A88E2B2          mov.b   r0l, @0xFFFFE2B2:16  ; XREF OUT: 0xFFFFE2B2
  00005B6A  5470              rts
