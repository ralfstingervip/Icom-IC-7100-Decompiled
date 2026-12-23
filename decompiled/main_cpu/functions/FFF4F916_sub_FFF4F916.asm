; ============================================================================
; Function: sub_FFF4F916
; Address:  0xFFF4F916 - 0xFFF4F944 (size=46 bytes, chunks=1)
; Callers (7):
;   <- 0xFFF4D5B0 (sub_FFF4D5AA) [Code_Near_Jump]
;   <- 0xFFF4F71B (sub_FFF4F617) [Code_Near_Jump]
;   <- 0xFFF50BA7 (sub_FFF50B97) [Code_Near_Jump]
;   <- 0xFFF50DFE (sub_FFF50D34) [Code_Near_Call]
;   <- 0xFFF5392B (sub_FFF537EE) [Code_Near_Call]
;   <- 0xFFF5394C (sub_FFF5394C) [Code_Near_Call]
;   <- 0xFFF5AC5E (sub_FFF5AC50) [Code_Near_Call]
; ============================================================================

sub_FFF4F916:
  ; XREF IN: 0xFFF4D5B0(Code_Near_Jump), 0xFFF4F71B(Code_Near_Jump), 0xFFF50BA7(Code_Near_Jump), 0xFFF50DFE(Code_Near_Call), 0xFFF5392B(Code_Near_Call), 0xFFF5394C(Code_Near_Call), 0xFFF5AC5E(Code_Near_Call)
  FFF4F916  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F91C  F15701            bset    #7, 1[r5].b
  FFF4F91F  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F925  FB42F8E80000      mov.l   #byte_E8F8, r4  ; XREF OUT: 0x0000E8F8:byte_E8F8
  FFF4F92B  F15701            bset    #7, 1[r5].b
  FFF4F92E  F84400            mov.b   #0, [r4]
  FFF4F931  754414            mov.l   #14h, r4
  FFF4F934  FB52743F0000      mov.l   #byte_3F74, r5  ; XREF OUT: 0x00003F74:byte_3F74
loc_FFF4F93A:
  ; XREF IN: 0xFFF4F941(Code_Near_Jump)
  FFF4F93A  F85400            mov.b   #0, [r5]
  FFF4F93D  6245              add     #4, r5
  FFF4F93F  6014              sub     #1, r4
  FFF4F941  21F9              bne.b   loc_FFF4F93A  ; XREF OUT: 0xFFF4F93A:loc_FFF4F93A
  FFF4F943  02                rts
