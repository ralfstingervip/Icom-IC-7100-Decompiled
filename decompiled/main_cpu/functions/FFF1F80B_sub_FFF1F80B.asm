; ============================================================================
; Function: sub_FFF1F80B
; Address:  0xFFF1F80B - 0xFFF1F829 (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3C2D6 (sub_FFF3C2D6) [Code_Near_Call]
;   -> 0xFFF3C0ED (sub_FFF3C0ED) [Code_Near_Call]
; ============================================================================

sub_FFF1F80B:
  ; XREF IN: 0xFFF7F70C(Data_Offset)
  FFF1F80B  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF1F811  B94D              movu.w  0Ah[r4], r5
  FFF1F813  755524            cmp     #24h, r5 ; '$'
  FFF1F816  2B09              ble.b   loc_FFF1F81F  ; XREF OUT: 0xFFF1F81F:loc_FFF1F81F
  FFF1F818  05BECA01          bsr.a   sub_FFF3C2D6  ; XREF OUT: 0xFFF3C2D6:sub_FFF3C2D6
  FFF1F81C  6641              mov.l   #4, r1
  FFF1F81E  02                rts
loc_FFF1F81F:
  ; XREF IN: 0xFFF1F816(Code_Near_Jump)
  FFF1F81F  754125            mov.l   #25h, r1 ; '%'
  FFF1F822  05CBC801          bsr.a   sub_FFF3C0ED  ; XREF OUT: 0xFFF3C0ED:sub_FFF3C0ED
  FFF1F826  6611              mov.l   #1, r1
  FFF1F828  02                rts
