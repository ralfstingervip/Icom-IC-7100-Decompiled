; ============================================================================
; Function: sub_FFF0AC11
; Address:  0xFFF0AC11 - 0xFFF0AC37 (size=42 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF07265 (sub_FFF070F8) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF0AB97 (sub_FFF0AB97) [Code_Near_Call]
;   -> 0xFFF0A9E5 (sub_FFF0A9E5) [Code_Near_Call]
;   -> 0xFFF0ABC9 (sub_FFF0ABEF) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF0AC11..0xFFF0AC37 ---
sub_FFF0AC11:
  ; XREF IN: 0xFFF07265(Code_Near_Call)
  FFF0AC11  6602              mov.l   #0, r2
  FFF0AC13  6611              mov.l   #1, r1
  FFF0AC15  3982FF            bsr.w   sub_FFF0AB97  ; XREF OUT: 0xFFF0AB97:sub_FFF0AB97
  FFF0AC18  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF0AC1E  59456C            movu.b  6Ch[r4], r5
  FFF0AC21  6105              cmp     #0, r5
  FFF0AC23  FCDB20            sceq.l  r2
  FFF0AC26  6040              sub     #4, sp
  FFF0AC28  FB52C5D50000      mov.l   #byte_D5C5, r5  ; XREF OUT: 0x0000D5C5:byte_D5C5
  FFF0AC2E  C050              mov.b   [r5], 4+var_4[sp]
  FFF0AC30  39B5FD            bsr.w   sub_FFF0A9E5  ; XREF OUT: 0xFFF0A9E5:sub_FFF0A9E5
  FFF0AC33  6240              add     #4, sp
  FFF0AC35  2E94              bra.b   loc_FFF0ABC9  ; XREF OUT: 0xFFF0ABC9:loc_FFF0ABC9
; --- Chunk 0xFFF0ABC9..0xFFF0ABCD ---
loc_FFF0ABC9:
  ; XREF IN: 0xFFF0AC0F(Code_Near_Jump), 0xFFF0AC35(Code_Near_Jump), 0xFFF0AC47(Code_Near_Jump), 0xFFF0AC59(Code_Near_Jump), 0xFFF0AC77(Code_Near_Jump), 0xFFF0AC95(Code_Near_Jump), 0xFFF0ACB3(Code_Near_Jump), 0xFFF0ACC5(Code_Near_Jump), ... (+1)
  FFF0ABC9  F814FD            mov.b   #-3, [r1]
  FFF0ABCC  02                rts
