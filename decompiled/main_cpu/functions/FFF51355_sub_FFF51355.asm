; ============================================================================
; Function: sub_FFF51355
; Address:  0xFFF51355 - 0xFFF51364 (size=49 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF38AB3 (sub_FFF38AAF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF517F9 (sub_FFF3CD62) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF51355..0xFFF51364 ---
sub_FFF51355:
  ; XREF IN: 0xFFF38AB3(Code_Near_Call)
  FFF51355  FB1AFF7F          mov.l   #7FFFh, r1
  FFF51359  FB52B0360000      mov.l   #byte_36B0, r5  ; XREF OUT: 0x000036B0:byte_36B0
  FFF5135F  D351              mov.w   r1, [r5]
  FFF51361  389804            bra.w   loc_FFF517F9  ; XREF OUT: 0xFFF517F9:loc_FFF517F9
; --- Chunk 0xFFF517F9..0xFFF5181B ---
loc_FFF517F9:
  ; XREF IN: 0xFFF3CD6A(Code_Near_Jump), 0xFFF51361(Code_Near_Jump)
  FFF517F9  DF11              mov.w   r1, r1
  FFF517FB  7601FF7F          cmp     #7FFFh, r1
  FFF517FF  2010              beq.b   loc_FFF5180F  ; XREF OUT: 0xFFF5180F:loc_FFF5180F
  FFF51801  EF15              mov.l   r1, r5
  FFF51803  6355              mul     #5, r5
  FFF51805  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF5180B  D74573            mov.w   r5, 0E6h[r4]
  FFF5180E  02                rts
loc_FFF5180F:
  ; XREF IN: 0xFFF517FF(Code_Near_Jump)
  FFF5180F  FB42C40C0000      mov.l   #byte_CC4, r4  ; XREF OUT: 0x00000CC4:byte_CC4
  FFF51815  F94973FF7F        mov.w   #7FFFh, 0E6h[r4]
  FFF5181A  02                rts
