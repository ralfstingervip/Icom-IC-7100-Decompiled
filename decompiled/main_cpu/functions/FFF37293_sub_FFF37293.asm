; ============================================================================
; Function: sub_FFF37293
; Address:  0xFFF37293 - 0xFFF372A8 (size=21 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF37248 (sub_FFF37248) [Code_Near_Call]
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Jump]
; ============================================================================

sub_FFF37293:
  FFF37293  FB52AC070000      mov.l   #byte_7AC, r5  ; XREF OUT: 0x000007AC:byte_7AC
  FFF37299  5851              movu.b  [r5], r1
  FFF3729B  6101              cmp     #0, r1
  FFF3729D  12                beq.s   loc_FFF372A7  ; XREF OUT: 0xFFF372A7:loc_FFF372A7
  FFF3729E  39AAFF            bsr.w   sub_FFF37248  ; XREF OUT: 0xFFF37248:sub_FFF37248
  FFF372A1  6101              cmp     #0, r1
  FFF372A3  1C                bne.s   loc_FFF372A7  ; XREF OUT: 0xFFF372A7:loc_FFF372A7
  FFF372A4  383A01            bra.w   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
loc_FFF372A7:
  ; XREF IN: 0xFFF3729D(Code_Near_Jump), 0xFFF372A3(Code_Near_Jump)
  FFF372A7  02                rts
