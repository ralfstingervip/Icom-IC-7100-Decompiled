; ============================================================================
; Function: sub_FFF56523
; Address:  0xFFF56523 - 0xFFF56558 (size=53 bytes, chunks=1)
; Callers (13):
;   <- 0xFFF34895 (sub_FFF34866) [Code_Near_Call]
;   <- 0xFFF5464E (sub_FFF54641) [Code_Near_Call]
;   <- 0xFFF54762 (sub_FFF54755) [Code_Near_Call]
;   <- 0xFFF549A6 (sub_FFF54998) [Code_Near_Call]
;   <- 0xFFF549DE (sub_FFF549D4) [Code_Near_Call]
;   <- 0xFFF54C09 (sub_FFF54BD1) [Code_Near_Call]
;   <- 0xFFF54D38 (sub_FFF54D2B) [Code_Near_Call]
;   <- 0xFFF5B762 (sub_FFF5B74F) [Code_Near_Call]
;   <- 0xFFF5BD5B (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5BE7D (sub_FFF5BCDC) [Code_Near_Call]
;   <- 0xFFF5C190 (sub_FFF5C180) [Code_Near_Call]
;   <- 0xFFF5C1E1 (sub_FFF5C1D3) [Code_Near_Call]
;   <- 0xFFF5C4D6 (sub_FFF5C4C1) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF35CF7 (sub_FFF35CF7) [Code_Near_Call]
;   -> 0xFFF35D14 (sub_FFF35D14) [Code_Near_Jump]
; ============================================================================

sub_FFF56523:
  ; XREF IN: 0xFFF34895(Code_Near_Call), 0xFFF5464E(Code_Near_Call), 0xFFF54762(Code_Near_Call), 0xFFF549A6(Code_Near_Call), 0xFFF549DE(Code_Near_Call), 0xFFF54C09(Code_Near_Call), 0xFFF54D38(Code_Near_Call), 0xFFF5B762(Code_Near_Call), ... (+5)
  FFF56523  6E68              pushm   r6-r8
  FFF56525  EF16              mov.l   r1, r6
  FFF56527  EF38              mov.l   r3, r8
  FFF56529  EF27              mov.l   r2, r7
  FFF5652B  05CCF7FD          bsr.a   sub_FFF35CF7  ; XREF OUT: 0xFFF35CF7:sub_FFF35CF7
  FFF5652F  6106              cmp     #0, r6
  FFF56531  11                beq.s   loc_FFF5653A  ; XREF OUT: 0xFFF5653A:loc_FFF5653A
  FFF56532  FB4289D10000      mov.l   #byte_D189, r4  ; XREF OUT: 0x0000D189:byte_D189
  FFF56538  C046              mov.b   [r4], [r6]
loc_FFF5653A:
  ; XREF IN: 0xFFF56531(Code_Near_Jump)
  FFF5653A  6107              cmp     #0, r7
  FFF5653C  12                beq.s   loc_FFF56546  ; XREF OUT: 0xFFF56546:loc_FFF56546
  FFF5653D  FB4289D10000      mov.l   #byte_D189, r4  ; XREF OUT: 0x0000D189:byte_D189
  FFF56543  C14701            mov.b   1[r4], [r7]
loc_FFF56546:
  ; XREF IN: 0xFFF5653C(Code_Near_Jump)
  FFF56546  6108              cmp     #0, r8
  FFF56548  12                beq.s   loc_FFF56552  ; XREF OUT: 0xFFF56552:loc_FFF56552
  FFF56549  FB4289D10000      mov.l   #byte_D189, r4  ; XREF OUT: 0x0000D189:byte_D189
  FFF5654F  C14802            mov.b   2[r4], [r8]
loc_FFF56552:
  ; XREF IN: 0xFFF56548(Code_Near_Jump)
  FFF56552  6F68              popm    r6-r8
  FFF56554  04C0F7FD          bra.a   sub_FFF35D14  ; XREF OUT: 0xFFF35D14:sub_FFF35D14
