; ============================================================================
; Function: sub_FFF331A4
; Address:  0xFFF331A4 - 0xFFF331AB (size=20 bytes, chunks=2)
; Callers (1):
;   <- 0xFFF33195 (sub_FFF33195) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF331A4..0xFFF331AB ---
sub_FFF331A4:
  ; XREF IN: 0xFFF33195(Code_Near_Jump)
  FFF331A4  5B22              movu.b  r2, r2
  FFF331A6  6102              cmp     #0, r2
  FFF331A8  2AEF              bgt.b   loc_FFF33197  ; XREF OUT: 0xFFF33197:loc_FFF33197
  FFF331AA  02                rts
; --- Chunk 0xFFF33197..0xFFF331A4 ---
loc_FFF33197:
  ; XREF IN: 0xFFF331A8(Code_Near_Jump)
  FFF33197  5815              movu.b  [r1], r5
  FFF33199  755530            cmp     #30h, r5 ; '0'
  FFF3319C  1C                bne.s   loc_FFF331A0  ; XREF OUT: 0xFFF331A0:loc_FFF331A0
  FFF3319D  F8140F            mov.b   #0Fh, [r1]
loc_FFF331A0:
  ; XREF IN: 0xFFF3319C(Code_Near_Jump)
  FFF331A0  6211              add     #1, r1
  FFF331A2  6012              sub     #1, r2
