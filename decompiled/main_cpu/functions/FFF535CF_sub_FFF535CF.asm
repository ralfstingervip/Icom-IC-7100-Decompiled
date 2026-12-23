; ============================================================================
; Function: sub_FFF535CF
; Address:  0xFFF535CF - 0xFFF5361D (size=78 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3B5AE (sub_FFF3B566) [Code_Near_Call]
;   <- 0xFFF3B781 (sub_FFF3B75A) [Code_Near_Call]
;   <- 0xFFF3B90E (sub_FFF3B8FC) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF5AEE3 (sub_FFF5AEE3) [Code_Near_Call]
;   -> 0xFFF5AF1B (sub_FFF5AF1B) [Code_Near_Call]
;   -> 0xFFF54024 (sub_FFF54024) [Code_Near_Call]
;   -> 0xFFF53FC6 (sub_FFF53FC6) [Code_Near_Jump]
; ============================================================================

sub_FFF535CF:
  ; XREF IN: 0xFFF3B5AE(Code_Near_Call), 0xFFF3B781(Code_Near_Call), 0xFFF3B90E(Code_Near_Call)
  FFF535CF  6E68              pushm   r6-r8
  FFF535D1  FB82ECEB0000      mov.l   #byte_EBEC, r8  ; XREF OUT: 0x0000EBEC:byte_EBEC
  FFF535D7  5B16              movu.b  r1, r6
  FFF535D9  CB83F405          mov.b   r3, 5F4h[r8]
  FFF535DD  4486              cmp     [r8], r6
  FFF535DF  2904              blt.b   loc_FFF535E3  ; XREF OUT: 0xFFF535E3:loc_FFF535E3
  FFF535E1  6606              mov.l   #0, r6
loc_FFF535E3:
  ; XREF IN: 0xFFF535DF(Code_Near_Jump)
  FFF535E3  5B27              movu.b  r2, r7
  FFF535E5  6107              cmp     #0, r7
  FFF535E7  2018              beq.b   loc_FFF535FF  ; XREF OUT: 0xFFF535FF:loc_FFF535FF
loc_FFF535E9:
  ; XREF IN: 0xFFF535F9(Code_Near_Jump), 0xFFF535FD(Code_Near_Jump)
  FFF535E9  EF61              mov.l   r6, r1
  FFF535EB  05F87800          bsr.a   sub_FFF5AEE3  ; XREF OUT: 0xFFF5AEE3:sub_FFF5AEE3
  FFF535EF  6101              cmp     #0, r1
  FFF535F1  200E              beq.b   loc_FFF535FF  ; XREF OUT: 0xFFF535FF:loc_FFF535FF
  FFF535F3  6216              add     #1, r6
  FFF535F5  5B66              movu.b  r6, r6
  FFF535F7  4486              cmp     [r8], r6
  FFF535F9  29F0              blt.b   loc_FFF535E9  ; XREF OUT: 0xFFF535E9:loc_FFF535E9
  FFF535FB  6606              mov.l   #0, r6
  FFF535FD  2EEC              bra.b   loc_FFF535E9  ; XREF OUT: 0xFFF535E9:loc_FFF535E9
loc_FFF535FF:
  ; XREF IN: 0xFFF535E7(Code_Near_Jump), 0xFFF535F1(Code_Near_Jump)
  FFF535FF  CB869305          mov.b   r6, 593h[r8]
  FFF53603  CB87F505          mov.b   r7, 5F5h[r8]
  FFF53607  05147900          bsr.a   sub_FFF5AF1B  ; XREF OUT: 0xFFF5AF1B:sub_FFF5AF1B
  FFF5360B  5A829305          movu.b  593h[r8], r2
  FFF5360F  FB12C0F10000      mov.l   #byte_F1C0, r1  ; XREF OUT: 0x0000F1C0:byte_F1C0
  FFF53615  390F0A            bsr.w   sub_FFF54024  ; XREF OUT: 0xFFF54024:sub_FFF54024
  FFF53618  6F68              popm    r6-r8
  FFF5361A  38AC09            bra.w   sub_FFF53FC6  ; XREF OUT: 0xFFF53FC6:sub_FFF53FC6
