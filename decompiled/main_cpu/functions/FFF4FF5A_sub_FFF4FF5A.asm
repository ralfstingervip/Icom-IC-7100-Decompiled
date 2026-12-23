; ============================================================================
; Function: sub_FFF4FF5A
; Address:  0xFFF4FF5A - 0xFFF4FF8F (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF50091 (sub_FFF50063) [Code_Near_Call]
;   <- 0xFFF500D7 (sub_FFF50063) [Code_Near_Call]
; ============================================================================

sub_FFF4FF5A:
  ; XREF IN: 0xFFF50091(Code_Near_Call), 0xFFF500D7(Code_Near_Call)
  FFF4FF5A  5B15              movu.b  r1, r5
  FFF4FF5C  FB4221C30000      mov.l   #byte_C321, r4  ; XREF OUT: 0x0000C321:byte_C321
  FFF4FF62  6115              cmp     #1, r5
  FFF4FF64  1F                bne.s   loc_FFF4FF6B  ; XREF OUT: 0xFFF4FF6B:loc_FFF4FF6B
  FFF4FF65  FB4220C30000      mov.l   #byte_C320, r4  ; XREF OUT: 0x0000C320:byte_C320
loc_FFF4FF6B:
  ; XREF IN: 0xFFF4FF64(Code_Near_Jump)
  FFF4FF6B  5845              movu.b  [r4], r5
  FFF4FF6D  6115              cmp     #1, r5
  FFF4FF6F  200E              beq.b   loc_FFF4FF7D  ; XREF OUT: 0xFFF4FF7D:loc_FFF4FF7D
  FFF4FF71  FB4223C30000      mov.l   #byte_C323, r4  ; XREF OUT: 0x0000C323:byte_C323
  FFF4FF77  6135              cmp     #3, r5
  FFF4FF79  200D              beq.b   loc_FFF4FF86  ; XREF OUT: 0xFFF4FF86:loc_FFF4FF86
  FFF4FF7B  2E0F              bra.b   loc_FFF4FF8A  ; XREF OUT: 0xFFF4FF8A:loc_FFF4FF8A
loc_FFF4FF7D:
  ; XREF IN: 0xFFF4FF6F(Code_Near_Jump)
  FFF4FF7D  FB4223C30000      mov.l   #byte_C323, r4  ; XREF OUT: 0x0000C323:byte_C323
  FFF4FF83  B04D              movu.b  1[r4], r5
  FFF4FF85  0F                bra.s   loc_FFF4FF8C  ; XREF OUT: 0xFFF4FF8C:loc_FFF4FF8C
loc_FFF4FF86:
  ; XREF IN: 0xFFF4FF79(Code_Near_Jump)
  FFF4FF86  594528            movu.b  28h[r4], r5
  FFF4FF89  0B                bra.s   loc_FFF4FF8C  ; XREF OUT: 0xFFF4FF8C:loc_FFF4FF8C
loc_FFF4FF8A:
  ; XREF IN: 0xFFF4FF7B(Code_Near_Jump)
  FFF4FF8A  5845              movu.b  [r4], r5
loc_FFF4FF8C:
  ; XREF IN: 0xFFF4FF85(Code_Near_Jump), 0xFFF4FF89(Code_Near_Jump)
  FFF4FF8C  EF51              mov.l   r5, r1
  FFF4FF8E  02                rts
