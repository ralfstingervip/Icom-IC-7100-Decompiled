; ============================================================================
; Function: sub_FFF6BE3A
; Address:  0xFFF6BE3A - 0xFFF6BE66 (size=44 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B1DA (sub_FFF3B1BC) [Code_Near_Call]
;   <- 0xFFF6B159 (sub_FFF6B12D) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF6BE3A:
  ; XREF IN: 0xFFF3B1DA(Code_Near_Call), 0xFFF6B159(Code_Near_Jump)
  FFF6BE3A  FB32581C0100      mov.l   #byte_11C58, r3  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6BE40  5B15              movu.b  r1, r5
  FFF6BE42  F83421            mov.b   #21h, [r3] ; '!'
  FFF6BE45  6125              cmp     #2, r5
  FFF6BE47  18                bne.s   loc_FFF6BE4F  ; XREF OUT: 0xFFF6BE4F:loc_FFF6BE4F
  FFF6BE48  754138            mov.l   #38h, r1 ; '8'
  FFF6BE4B  05A202FD          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
loc_FFF6BE4F:
  ; XREF IN: 0xFFF6BE47(Code_Near_Jump)
  FFF6BE4F  FB1218210000      mov.l   #byte_2118, r1  ; XREF OUT: 0x00002118:byte_2118
  FFF6BE55  754390            mov.l   #-70h, r3
  FFF6BE58  6602              mov.l   #0, r2
  FFF6BE5A  7F88              sstr.b
  FFF6BE5C  FB42B61C0100      mov.l   #byte_11CB6, r4  ; XREF OUT: 0x00011CB6:byte_11CB6
  FFF6BE62  F84400            mov.b   #0, [r4]
  FFF6BE65  02                rts
