; ============================================================================
; Function: sub_FFF1C924
; Address:  0xFFF1C924 - 0xFFF1C947 (size=35 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1C74E (sub_FFF1C74E) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF368A8 (sub_FFF368A8) [Code_Near_Call]
;   -> 0xFFF3A18B (sub_FFF3A18B) [Code_Near_Call]
;   -> 0xFFF423A3 (sub_FFF423A3) [Code_Near_Call]
;   -> 0xFFF435AA (sub_FFF435AA) [Code_Near_Call]
;   -> 0xFFF435B5 (sub_FFF435B5) [Code_Near_Call]
;   -> 0xFFF4CB1B (sub_FFF4CB1B) [Code_Near_Call]
;   -> 0xFFF3E959 (sub_FFF3E959) [Code_Near_Call]
;   -> 0xFFF3E9C7 (sub_FFF3E9C7) [Code_Near_Jump]
; ============================================================================

sub_FFF1C924:
  ; XREF IN: 0xFFF1C74E(Code_Near_Call)
  FFF1C924  05849F01          bsr.a   sub_FFF368A8  ; XREF OUT: 0xFFF368A8:sub_FFF368A8
  FFF1C928  0563D801          bsr.a   sub_FFF3A18B  ; XREF OUT: 0xFFF3A18B:sub_FFF3A18B
  FFF1C92C  05775A02          bsr.a   sub_FFF423A3  ; XREF OUT: 0xFFF423A3:sub_FFF423A3
  FFF1C930  057A6C02          bsr.a   sub_FFF435AA  ; XREF OUT: 0xFFF435AA:sub_FFF435AA
  FFF1C934  6101              cmp     #0, r1
  FFF1C936  15                beq.s   loc_FFF1C93B  ; XREF OUT: 0xFFF1C93B:loc_FFF1C93B
  FFF1C937  057E6C02          bsr.a   sub_FFF435B5  ; XREF OUT: 0xFFF435B5:sub_FFF435B5
loc_FFF1C93B:
  ; XREF IN: 0xFFF1C936(Code_Near_Jump)
  FFF1C93B  05E00103          bsr.a   sub_FFF4CB1B  ; XREF OUT: 0xFFF4CB1B:sub_FFF4CB1B
  FFF1C93F  051A2002          bsr.a   sub_FFF3E959  ; XREF OUT: 0xFFF3E959:sub_FFF3E959
  FFF1C943  04842002          bra.a   sub_FFF3E9C7  ; XREF OUT: 0xFFF3E9C7:sub_FFF3E9C7
