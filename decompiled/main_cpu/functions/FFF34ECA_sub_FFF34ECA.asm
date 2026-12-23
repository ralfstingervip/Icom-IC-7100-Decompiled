; ============================================================================
; Function: sub_FFF34ECA
; Address:  0xFFF34ECA - 0xFFF34ED3 (size=48 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF28E0B (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F88 (sub_FFF28ED0) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF34D00 (sub_FFF34D00) [Code_Near_Call]
;   -> 0xFFF34DB4 (sub_FFF34DB4) [Code_Near_Call]
;   -> 0xFFF34D73 (sub_FFF34D73) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF34ECA..0xFFF34ED3 ---
sub_FFF34ECA:
  ; XREF IN: 0xFFF28E0B(Code_Near_Call), 0xFFF28F88(Code_Near_Call)
  FFF34ECA  39EAFE            bsr.w   sub_FFF34DB4  ; XREF OUT: 0xFFF34DB4:sub_FFF34DB4
  FFF34ECD  39A6FE            bsr.w   sub_FFF34D73  ; XREF OUT: 0xFFF34D73:sub_FFF34D73
  FFF34ED0  387CFE            bra.w   loc_FFF34D4C  ; XREF OUT: 0xFFF34D4C:loc_FFF34D4C
; --- Chunk 0xFFF34D4C..0xFFF34D73 ---
loc_FFF34D4C:
  ; XREF IN: 0xFFF34ED0(Code_Near_Jump)
  FFF34D4C  FB42EAD50000      mov.l   #byte_D5EA, r4  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF34D52  B245              movu.b  8[r4], r5
  FFF34D54  6601              mov.l   #0, r1
  FFF34D56  64F5              and     #0Fh, r5
  FFF34D58  6185              cmp     #8, r5
  FFF34D5A  2110              bne.b   loc_FFF34D6A  ; XREF OUT: 0xFFF34D6A:loc_FFF34D6A
  FFF34D5C  FB52B3D50000      mov.l   #byte_D5B3, r5  ; XREF OUT: 0x0000D5B3:byte_D5B3
  FFF34D62  5852              movu.b  [r5], r2
  FFF34D64  75412A            mov.l   #2Ah, r1 ; '*'
  FFF34D67  3999FF            bsr.w   sub_FFF34D00  ; XREF OUT: 0xFFF34D00:sub_FFF34D00
loc_FFF34D6A:
  ; XREF IN: 0xFFF34D5A(Code_Near_Jump)
  FFF34D6A  FB52B3D50000      mov.l   #byte_D5B3, r5  ; XREF OUT: 0x0000D5B3:byte_D5B3
  FFF34D70  C351              mov.b   r1, [r5]
  FFF34D72  02                rts
