; ============================================================================
; Function: sub_FFF22ACD
; Address:  0xFFF22ACD - 0xFFF22AE5 (size=24 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2276C (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF22A9E (sub_FFF22A0E) [Code_Near_Call]
; ============================================================================

sub_FFF22ACD:
  ; XREF IN: 0xFFF2276C(Code_Near_Call), 0xFFF22A9E(Code_Near_Call)
  FFF22ACD  FB4215AB0000      mov.l   #byte_AB15, r4  ; XREF OUT: 0x0000AB15:byte_AB15
  FFF22AD3  5845              movu.b  [r4], r5
  FFF22AD5  FB3216AB0000      mov.l   #byte_AB16, r3  ; XREF OUT: 0x0000AB16:byte_AB16
  FFF22ADB  4035              sub     [r3], r5
  FFF22ADD  FB1203D60000      mov.l   #byte_D603, r1  ; XREF OUT: 0x0000D603:byte_D603
  FFF22AE3  4B51              add     r5, r1
