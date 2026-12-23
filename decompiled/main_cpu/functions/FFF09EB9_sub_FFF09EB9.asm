; ============================================================================
; Function: sub_FFF09EB9
; Address:  0xFFF09EB9 - 0xFFF09ECD (size=20 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF09F83 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF09FC3 (sub_FFF09ECD) [Code_Near_Call]
;   <- 0xFFF09FE8 (sub_FFF09FD2) [Code_Near_Call]
; ============================================================================

sub_FFF09EB9:
  ; XREF IN: 0xFFF09F83(Code_Near_Call), 0xFFF09FC3(Code_Near_Call), 0xFFF09FE8(Code_Near_Call)
  FFF09EB9  FB5292DA0000      mov.l   #byte_DA92, r5  ; XREF OUT: 0x0000DA92:byte_DA92
  FFF09EBF  6611              mov.l   #1, r1
  FFF09EC1  F454              btst    #4, [r5].b
  FFF09EC3  17                beq.s   loc_FFF09ECA  ; XREF OUT: 0xFFF09ECA:loc_FFF09ECA
  FFF09EC4  F455              btst    #5, [r5].b
  FFF09EC6  1C                bne.s   loc_FFF09ECA  ; XREF OUT: 0xFFF09ECA:loc_FFF09ECA
  FFF09EC7  F456              btst    #6, [r5].b
  FFF09EC9  13                beq.s   loc_FFF09ECC  ; XREF OUT: 0xFFF09ECC:loc_FFF09ECC
loc_FFF09ECA:
  ; XREF IN: 0xFFF09EC3(Code_Near_Jump), 0xFFF09EC6(Code_Near_Jump)
  FFF09ECA  6601              mov.l   #0, r1
loc_FFF09ECC:
  ; XREF IN: 0xFFF09EC9(Code_Near_Jump)
  FFF09ECC  02                rts
