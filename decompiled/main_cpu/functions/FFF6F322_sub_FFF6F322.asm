; ============================================================================
; Function: sub_FFF6F322
; Address:  0xFFF6F322 - 0xFFF6F33D (size=27 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF6F2C0 (sub_FFF6F2B1) [Code_Near_Call]
;   <- 0xFFF6F2E7 (sub_FFF6F2CF) [Code_Near_Call]
; ============================================================================

sub_FFF6F322:
  ; XREF IN: 0xFFF6F2C0(Code_Near_Call), 0xFFF6F2E7(Code_Near_Call)
  FFF6F322  FB42C1D50000      mov.l   #byte_D5C1, r4  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF6F328  B145              movu.b  4[r4], r5
  FFF6F32A  FB32A0270000      mov.l   #byte_27A0, r3  ; XREF OUT: 0x000027A0:byte_27A0
  FFF6F330  64F5              and     #0Fh, r5
  FFF6F332  81BD              mov.b   r5, 7[r3]
  FFF6F334  F54705            btst    #7, 5[r4].b
  FFF6F337  15                beq.s   loc_FFF6F33C  ; XREF OUT: 0xFFF6F33C:loc_FFF6F33C
  FFF6F338  7875              bset    #7, r5
  FFF6F33A  81BD              mov.b   r5, 7[r3]
loc_FFF6F33C:
  ; XREF IN: 0xFFF6F337(Code_Near_Jump)
  FFF6F33C  02                rts
