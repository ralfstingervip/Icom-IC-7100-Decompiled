; ============================================================================
; Function: sub_FFF3E411
; Address:  0xFFF3E411 - 0xFFF3E43E (size=45 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF3B091 (sub_FFF3B08F) [Code_Near_Jump]
;   <- 0xFFF3C273 (sub_FFF3C0ED) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF3E53F (sub_FFF3E53F) [Code_Near_Call]
;   -> 0xFFF3E6A9 (sub_FFF3E6A9) [Code_Near_Jump]
; ============================================================================

sub_FFF3E411:
  ; XREF IN: 0xFFF3B091(Code_Near_Jump), 0xFFF3C273(Code_Near_Call)
  FFF3E411  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E417  5B11              movu.b  r1, r1
  FFF3E419  F54518            btst    #5, 18h[r4].b
  FFF3E41C  FCDB30            sceq.l  r3
  FFF3E41F  6101              cmp     #0, r1
  FFF3E421  FCDB50            sceq.l  r5
  FFF3E424  4753              cmp     r5, r3
  FFF3E426  2017              beq.b   loc_FFF3E43D  ; XREF OUT: 0xFFF3E43D:loc_FFF3E43D
  FFF3E428  7C03              btst    #0, r3
  FFF3E42A  FCF54218          bmgeu   #5, 18h[r4].b
  FFF3E42E  391101            bsr.w   sub_FFF3E53F  ; XREF OUT: 0xFFF3E53F:sub_FFF3E53F
  FFF3E431  FB42F8090000      mov.l   #byte_9F8, r4  ; XREF OUT: 0x000009F8:byte_9F8
  FFF3E437  F14618            bset    #6, 18h[r4].b
  FFF3E43A  386F02            bra.w   sub_FFF3E6A9  ; XREF OUT: 0xFFF3E6A9:sub_FFF3E6A9
loc_FFF3E43D:
  ; XREF IN: 0xFFF3E426(Code_Near_Jump)
  FFF3E43D  02                rts
