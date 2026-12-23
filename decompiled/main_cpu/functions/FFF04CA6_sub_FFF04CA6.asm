; ============================================================================
; Function: sub_FFF04CA6
; Address:  0xFFF04CA6 - 0xFFF04CD1 (size=43 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3CB15 (sub_FFF3CB15) [Code_Near_Jump]
; Callees (1):
;   -> 0xFFF04D5B (sub_FFF04D5B) [Code_Near_Jump]
; ============================================================================

sub_FFF04CA6:
  ; XREF IN: 0xFFF3CB15(Code_Near_Jump)
  FFF04CA6  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF04CAC  B5CD              movu.b  17h[r4], r5
  FFF04CAE  6115              cmp     #1, r5
  FFF04CB0  201E              beq.b   loc_FFF04CCE  ; XREF OUT: 0xFFF04CCE:loc_FFF04CCE
  FFF04CB2  FB4201D60000      mov.l   #byte_D601, r4  ; XREF OUT: 0x0000D601:byte_D601
  FFF04CB8  FB52B2C10000      mov.l   #byte_C1B2, r5  ; XREF OUT: 0x0000C1B2:byte_C1B2
  FFF04CBE  C4450D            mov.b   [r4], 0Dh[r5]
  FFF04CC1  C1540D            mov.b   0Dh[r5], [r4]
  FFF04CC4  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF04CCA  F055              bset    #5, [r5].b
  FFF04CCC  F054              bset    #4, [r5].b
loc_FFF04CCE:
  ; XREF IN: 0xFFF04CB0(Code_Near_Jump)
  FFF04CCE  388D00            bra.w   sub_FFF04D5B  ; XREF OUT: 0xFFF04D5B:sub_FFF04D5B
