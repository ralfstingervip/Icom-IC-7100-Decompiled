; ============================================================================
; Function: sub_FFF5DB7D
; Address:  0xFFF5DB7D - 0xFFF5DB98 (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF5E862 (sub_FFF5E825) [Code_Near_Call]
;   <- 0xFFF5E90B (sub_FFF5E8ED) [Code_Near_Call]
; ============================================================================

sub_FFF5DB7D:
  ; XREF IN: 0xFFF5E862(Code_Near_Call), 0xFFF5E90B(Code_Near_Call)
  FFF5DB7D  7124FF            add     #-1, r2, r4
  FFF5DB80  2E11              bra.b   loc_FFF5DB91  ; XREF OUT: 0xFFF5DB91:loc_FFF5DB91
loc_FFF5DB82:
  ; XREF IN: 0xFFF5DB95(Code_Near_Jump)
  FFF5DB82  FF2314            add     r1, r4, r3
  FFF5DB85  5835              movu.b  [r3], r5
  FFF5DB87  755520            cmp     #20h, r5 ; ' '
  FFF5DB8A  210D              bne.b   loc_FFF5DB97  ; XREF OUT: 0xFFF5DB97:loc_FFF5DB97
  FFF5DB8C  F83400            mov.b   #0, [r3]
  FFF5DB8F  6014              sub     #1, r4
loc_FFF5DB91:
  ; XREF IN: 0xFFF5DB80(Code_Near_Jump)
  FFF5DB91  5B44              movu.b  r4, r4
  FFF5DB93  6104              cmp     #0, r4
  FFF5DB95  2AED              bgt.b   loc_FFF5DB82  ; XREF OUT: 0xFFF5DB82:loc_FFF5DB82
loc_FFF5DB97:
  ; XREF IN: 0xFFF5DB8A(Code_Near_Jump)
  FFF5DB97  02                rts
