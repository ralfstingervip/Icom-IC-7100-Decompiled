; ============================================================================
; Function: sub_FFF2416A
; Address:  0xFFF2416A - 0xFFF2417B (size=17 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF23BC0 (sub_FFF23BB1) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF16628 (sub_FFF16628) [Code_Near_Call]
;   -> 0xFFF14587 (sub_FFF14587) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF2416A:
  ; XREF IN: 0xFFF23BC0(Code_Near_Call), 0xFFF2417B(Data_Offset)
  FFF2416A  05BE24FF          bsr.a   sub_FFF16628  ; XREF OUT: 0xFFF16628:sub_FFF16628
  FFF2416E  6611              mov.l   #1, r1
  FFF24170  051704FF          bsr.a   sub_FFF14587  ; XREF OUT: 0xFFF14587:sub_FFF14587
  FFF24174  05949C02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF24178  6601              mov.l   #0, r1
  FFF2417A  02                rts
