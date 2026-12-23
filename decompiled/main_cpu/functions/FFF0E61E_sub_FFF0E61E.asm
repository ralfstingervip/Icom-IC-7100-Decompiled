; ============================================================================
; Function: sub_FFF0E61E
; Address:  0xFFF0E61E - 0xFFF0E62F (size=17 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2376C (sub_FFF23764) [Code_Near_Jump]
;   <- 0xFFF42390 (sub_FFF42300) [Code_Near_Call]
;   <- 0xFFF42589 (sub_FFF42566) [Code_Near_Call]
; ============================================================================

sub_FFF0E61E:
  ; XREF IN: 0xFFF2376C(Code_Near_Jump), 0xFFF42390(Code_Near_Call), 0xFFF42589(Code_Near_Call)
  FFF0E61E  5B22              movu.b  r2, r2
  FFF0E620  6102              cmp     #0, r2
  FFF0E622  12                beq.s   loc_FFF0E62C  ; XREF OUT: 0xFFF0E62C:loc_FFF0E62C
  FFF0E623  6112              cmp     #1, r2
  FFF0E625  1C                bne.s   loc_FFF0E629  ; XREF OUT: 0xFFF0E629:loc_FFF0E629
  FFF0E626  6281              add     #8, r1
  FFF0E628  02                rts
loc_FFF0E629:
  ; XREF IN: 0xFFF0E625(Code_Near_Jump)
  FFF0E629  6291              add     #9, r1
  FFF0E62B  02                rts
loc_FFF0E62C:
  ; XREF IN: 0xFFF0E622(Code_Near_Jump)
  FFF0E62C  6271              add     #7, r1
  FFF0E62E  02                rts
