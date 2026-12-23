; ============================================================================
; Function: sub_FFF43DEA
; Address:  0xFFF43DEA - 0xFFF43DFA (size=25 bytes, chunks=2)
; Callers (3):
;   <- 0xFFF28DD5 (sub_FFF28C7C) [Code_Near_Call]
;   <- 0xFFF28F52 (sub_FFF28ED0) [Code_Near_Call]
;   <- 0xFFF290B7 (sub_FFF28FBC) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF45E18 (sub_FFF45E18) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

; --- Chunk 0xFFF43DEA..0xFFF43DFA ---
sub_FFF43DEA:
  ; XREF IN: 0xFFF28DD5(Code_Near_Call), 0xFFF28F52(Code_Near_Call), 0xFFF290B7(Code_Near_Call)
  FFF43DEA  052E2000          bsr.a   sub_FFF45E18  ; XREF OUT: 0xFFF45E18:sub_FFF45E18
  FFF43DEE  6101              cmp     #0, r1
  FFF43DF0  11                beq.s   loc_FFF43DF9  ; XREF OUT: 0xFFF43DF9:loc_FFF43DF9
  FFF43DF1  0517A000          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF43DF5  04312000          bra.a   loc_FFF45E26  ; XREF OUT: 0xFFF45E26:loc_FFF45E26
loc_FFF43DF9:
  ; XREF IN: 0xFFF43DF0(Code_Near_Jump)
  FFF43DF9  02                rts
; --- Chunk 0xFFF45E26..0xFFF45E2F ---
loc_FFF45E26:
  ; XREF IN: 0xFFF43DF5(Code_Near_Jump)
  FFF45E26  FB52D0DB0000      mov.l   #byte_DBD0, r5  ; XREF OUT: 0x0000DBD0:byte_DBD0
  FFF45E2C  F05A              bclr    #2, [r5].b
  FFF45E2E  02                rts
