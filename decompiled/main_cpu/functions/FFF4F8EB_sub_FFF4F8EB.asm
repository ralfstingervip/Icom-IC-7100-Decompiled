; ============================================================================
; Function: sub_FFF4F8EB
; Address:  0xFFF4F8EB - 0xFFF4F916 (size=43 bytes, chunks=1)
; Callers (5):
;   <- 0xFFF4D46C (sub_FFF4D466) [Code_Near_Jump]
;   <- 0xFFF4F718 (sub_FFF4F617) [Code_Near_Call]
;   <- 0xFFF50BA3 (sub_FFF50B97) [Code_Near_Call]
;   <- 0xFFF53950 (sub_FFF5394C) [Code_Near_Call]
;   <- 0xFFF5AC70 (sub_FFF5AC50) [Code_Near_Jump]
; ============================================================================

sub_FFF4F8EB:
  ; XREF IN: 0xFFF4D46C(Code_Near_Jump), 0xFFF4F718(Code_Near_Call), 0xFFF50BA3(Code_Near_Call), 0xFFF53950(Code_Near_Call), 0xFFF5AC70(Code_Near_Jump)
  FFF4F8EB  FB52303E0000      mov.l   #byte_3E30, r5  ; XREF OUT: 0x00003E30:byte_3E30
  FFF4F8F1  F050              bset    #0, [r5].b
  FFF4F8F3  FB52383E0000      mov.l   #byte_3E38, r5  ; XREF OUT: 0x00003E38:byte_3E38
  FFF4F8F9  FB42F6E80000      mov.l   #byte_E8F6, r4  ; XREF OUT: 0x0000E8F6:byte_E8F6
  FFF4F8FF  F050              bset    #0, [r5].b
  FFF4F901  F84400            mov.b   #0, [r4]
  FFF4F904  66A4              mov.l   #0Ah, r4
  FFF4F906  FB524C3F0000      mov.l   #byte_3F4C, r5  ; XREF OUT: 0x00003F4C:byte_3F4C
loc_FFF4F90C:
  ; XREF IN: 0xFFF4F913(Code_Near_Jump)
  FFF4F90C  F85400            mov.b   #0, [r5]
  FFF4F90F  6245              add     #4, r5
  FFF4F911  6014              sub     #1, r4
  FFF4F913  21F9              bne.b   loc_FFF4F90C  ; XREF OUT: 0xFFF4F90C:loc_FFF4F90C
  FFF4F915  02                rts
