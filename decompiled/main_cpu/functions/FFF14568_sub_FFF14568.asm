; ============================================================================
; Function: sub_FFF14568
; Address:  0xFFF14568 - 0xFFF14587 (size=31 bytes, chunks=1)
; Callers (9):
;   <- 0xFFF1F70B (sub_FFF1F69A) [Code_Near_Call]
;   <- 0xFFF1F794 (sub_FFF1F761) [Code_Near_Call]
;   <- 0xFFF1F7E4 (sub_FFF1F7F5) [Code_Near_Call]
;   <- 0xFFF238E4 (sub_FFF238D4) [Code_Near_Call]
;   <- 0xFFF3B097 (sub_FFF3B095) [Code_Near_Jump]
;   <- 0xFFF3B09D (sub_FFF3B09B) [Code_Near_Jump]
;   <- 0xFFF3B0D3 (sub_FFF3B0A1) [Code_Near_Jump]
;   <- 0xFFF3CB06 (sub_FFF3CAEC) [Code_Near_Jump]
;   <- 0xFFF56CA1 (sub_FFF56BF2) [Code_Near_Call]
; ============================================================================

sub_FFF14568:
  ; XREF IN: 0xFFF1F70B(Code_Near_Call), 0xFFF1F794(Code_Near_Call), 0xFFF1F7E4(Code_Near_Call), 0xFFF238E4(Code_Near_Call), 0xFFF3B097(Code_Near_Jump), 0xFFF3B09D(Code_Near_Jump), 0xFFF3B0D3(Code_Near_Jump), 0xFFF3CB06(Code_Near_Jump), ... (+1)
  FFF14568  FB521BA80000      mov.l   #byte_A81B, r5  ; XREF OUT: 0x0000A81B:byte_A81B
  FFF1456E  7C01              btst    #0, r1
  FFF14570  FCF852            bmgeu   #6, [r5].b
  FFF14573  F057              bset    #7, [r5].b
  FFF14575  FB5243DA0000      mov.l   #byte_DA43, r5  ; XREF OUT: 0x0000DA43:byte_DA43
  FFF1457B  3C5500            mov.b   #0, 5[r5]
  FFF1457E  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF14584  F054              bset    #4, [r5].b
  FFF14586  02                rts
