; ============================================================================
; Function: sub_FFF2BE21
; Address:  0xFFF2BE21 - 0xFFF2BE53 (size=50 bytes, chunks=1)
; Callers (39):
;   <- 0xFFF11CEB (sub_FFF11C5D) [Code_Near_Call]
;   <- 0xFFF120FE (sub_FFF1208F) [Code_Near_Call]
;   <- 0xFFF121A6 (sub_FFF12159) [Code_Near_Call]
;   <- 0xFFF1223B (sub_FFF121E0) [Code_Near_Call]
;   <- 0xFFF145D7 (sub_FFF145D5) [Code_Near_Call]
;   <- 0xFFF14985 (sub_FFF14968) [Code_Near_Call]
;   <- 0xFFF14C02 (sub_FFF14BFD) [Code_Near_Call]
;   <- 0xFFF15623 (sub_FFF15617) [Code_Near_Call]
;   <- 0xFFF15EDD (sub_FFF15E38) [Code_Near_Call]
;   <- 0xFFF16635 (sub_FFF16635) [Code_Near_Call]
;   <- 0xFFF26156 (sub_FFF26150) [Code_Near_Call]
;   <- 0xFFF2659B (sub_FFF2652E) [Code_Near_Call]
;   <- 0xFFF2894D (sub_FFF288CC) [Code_Near_Call]
;   <- 0xFFF2A678 (sub_FFF2A64F) [Code_Near_Call]
;   <- 0xFFF2B49A (sub_FFF2B47F) [Code_Near_Call]
;   <- 0xFFF2ED5C (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2ED87 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EDDB (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EE3D (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2EF99 (sub_FFF2E6C3) [Code_Near_Call]
;   <- 0xFFF2F7AB (sub_FFF2F777) [Code_Near_Call]
;   <- 0xFFF2F7EC (sub_FFF2F777) [Code_Near_Call]
;   <- 0xFFF2F854 (sub_FFF2F813) [Code_Near_Call]
;   <- 0xFFF2F8D7 (sub_FFF2F87B) [Code_Near_Call]
;   <- 0xFFF2F91E (sub_FFF2F87B) [Code_Near_Call]
;   <- 0xFFF30180 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF3018F (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF30242 (sub_FFF3006C) [Code_Near_Call]
;   <- 0xFFF303C7 (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF303DA (sub_FFF30325) [Code_Near_Call]
;   <- 0xFFF30705 (sub_FFF306E7) [Code_Near_Call]
;   <- 0xFFF312AE (sub_FFF31101) [Code_Near_Call]
;   <- 0xFFF31539 (sub_FFF312EB) [Code_Near_Call]
;   <- 0xFFF32A45 (sub_FFF329EA) [Code_Near_Call]
;   <- 0xFFF33BB9 (sub_FFF33A74) [Code_Near_Call]
;   <- 0xFFF3784F (sub_FFF37827) [Code_Near_Call]
;   <- 0xFFF37A4C (sub_FFF37A08) [Code_Near_Call]
;   <- 0xFFF37A67 (sub_FFF37A08) [Code_Near_Call]
;   <- 0xFFF4E0E5 (sub_FFF4E0DF) [Code_Near_Call]
; ============================================================================

sub_FFF2BE21:
  ; XREF IN: 0xFFF11CEB(Code_Near_Call), 0xFFF120FE(Code_Near_Call), 0xFFF121A6(Code_Near_Call), 0xFFF1223B(Code_Near_Call), 0xFFF145D7(Code_Near_Call), 0xFFF14985(Code_Near_Call), 0xFFF14C02(Code_Near_Call), 0xFFF15623(Code_Near_Call), ... (+31)
  FFF2BE21  FB42CFC00000      mov.l   #byte_C0CF, r4  ; XREF OUT: 0x0000C0CF:byte_C0CF
  FFF2BE27  B94D              movu.w  0Ah[r4], r5
  FFF2BE29  755526            cmp     #26h, r5 ; '&'
  FFF2BE2C  211B              bne.b   loc_FFF2BE47  ; XREF OUT: 0xFFF2BE47:loc_FFF2BE47
  FFF2BE2E  FB421E340000      mov.l   #byte_341E, r4  ; XREF OUT: 0x0000341E:byte_341E
  FFF2BE34  5C45              movu.w  [r4], r5
  FFF2BE36  755579            cmp     #79h, r5 ; 'y'
  FFF2BE39  15                beq.s   loc_FFF2BE3E  ; XREF OUT: 0xFFF2BE3E:loc_FFF2BE3E
  FFF2BE3A  75557A            cmp     #7Ah, r5 ; 'z'
  FFF2BE3D  1A                bne.s   loc_FFF2BE47  ; XREF OUT: 0xFFF2BE47:loc_FFF2BE47
loc_FFF2BE3E:
  ; XREF IN: 0xFFF2BE39(Code_Near_Jump)
  FFF2BE3E  FB4252B10000      mov.l   #byte_B152, r4  ; XREF OUT: 0x0000B152:byte_B152
  FFF2BE44  B04D              movu.b  1[r4], r5
  FFF2BE46  0A                bra.s   loc_FFF2BE50  ; XREF OUT: 0xFFF2BE50:loc_FFF2BE50
loc_FFF2BE47:
  ; XREF IN: 0xFFF2BE2C(Code_Near_Jump), 0xFFF2BE3D(Code_Near_Jump)
  FFF2BE47  FB42B3C20000      mov.l   #byte_C2B3, r4  ; XREF OUT: 0x0000C2B3:byte_C2B3
  FFF2BE4D  594583            movu.b  83h[r4], r5
loc_FFF2BE50:
  ; XREF IN: 0xFFF2BE46(Code_Near_Jump)
  FFF2BE50  EF51              mov.l   r5, r1
  FFF2BE52  02                rts
