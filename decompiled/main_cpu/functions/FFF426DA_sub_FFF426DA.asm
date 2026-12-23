; ============================================================================
; Function: sub_FFF426DA
; Address:  0xFFF426DA - 0xFFF426FB (size=33 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF09FBF (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF1EFD2 (sub_FFF1EFD2) [Code_Near_Call]
;   <- 0xFFF2902D (sub_FFF28FBC) [Code_Near_Call]
;   <- 0xFFF421A2 (sub_FFF41F9C) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF42747 (sub_FFF42747) [Code_Near_Call]
; ============================================================================

sub_FFF426DA:
  ; XREF IN: 0xFFF09FBF(Code_Near_Call), 0xFFF1EFD2(Code_Near_Call), 0xFFF2902D(Code_Near_Call), 0xFFF421A2(Code_Near_Call)
  FFF426DA  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF426E0  F457              btst    #7, [r5].b
  FFF426E2  2018              beq.b   loc_FFF426FA  ; XREF OUT: 0xFFF426FA:loc_FFF426FA
  FFF426E4  F05F              bclr    #7, [r5].b
  FFF426E6  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF426EC  F85500            mov.w   #0, [r5]
  FFF426EF  395800            bsr.w   sub_FFF42747  ; XREF OUT: 0xFFF42747:sub_FFF42747
  FFF426F2  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF426F8  F056              bset    #6, [r5].b
loc_FFF426FA:
  ; XREF IN: 0xFFF426E2(Code_Near_Jump)
  FFF426FA  02                rts
