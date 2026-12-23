; ============================================================================
; Function: sub_FFF441E1
; Address:  0xFFF441E1 - 0xFFF44211 (size=48 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF28DC5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F42 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290A7 (sub_FFF28FBC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF45DEA (sub_FFF45DEA) [Code_Near_Call]
;   -> 0xFFF45DF8 (sub_FFF45DF8) [Code_Near_Call]
;   -> 0xFFF45457 (sub_FFF45457) [Code_Near_Call]
; ============================================================================

sub_FFF441E1:
  ; XREF IN: 0xFFF28DC5(Code_Near_Call), 0xFFF28F42(Code_Near_Call), 0xFFF290A7(Code_Near_Call)
  FFF441E1  05091C00          bsr.a   sub_FFF45DEA  ; XREF OUT: 0xFFF45DEA:sub_FFF45DEA
  FFF441E5  6101              cmp     #0, r1
  FFF441E7  2029              beq.b   loc_FFF44210  ; XREF OUT: 0xFFF44210:loc_FFF44210
  FFF441E9  FB52CCE90000      mov.l   #byte_E9CC, r5  ; XREF OUT: 0x0000E9CC:byte_E9CC
  FFF441EF  5855              movu.b  [r5], r5
  FFF441F1  6105              cmp     #0, r5
  FFF441F3  211D              bne.b   loc_FFF44210  ; XREF OUT: 0xFFF44210:loc_FFF44210
  FFF441F5  05031C00          bsr.a   sub_FFF45DF8  ; XREF OUT: 0xFFF45DF8:sub_FFF45DF8
  FFF441F9  FB5283DB0000      mov.l   #byte_DB83, r5  ; XREF OUT: 0x0000DB83:byte_DB83
  FFF441FF  F054              bset    #4, [r5].b
  FFF44201  05561200          bsr.a   sub_FFF45457  ; XREF OUT: 0xFFF45457:sub_FFF45457
  FFF44205  6101              cmp     #0, r1
  FFF44207  11                beq.s   loc_FFF44210  ; XREF OUT: 0xFFF44210:loc_FFF44210
  FFF44208  FB52E3E90000      mov.l   #byte_E9E3, r5  ; XREF OUT: 0x0000E9E3:byte_E9E3
  FFF4420E  F050              bset    #0, [r5].b
loc_FFF44210:
  ; XREF IN: 0xFFF441E7(Code_Near_Jump), 0xFFF441F3(Code_Near_Jump), 0xFFF44207(Code_Near_Jump)
  FFF44210  02                rts
