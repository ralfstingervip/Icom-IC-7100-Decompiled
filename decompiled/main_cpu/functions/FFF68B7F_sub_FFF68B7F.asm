; ============================================================================
; Function: sub_FFF68B7F
; Address:  0xFFF68B7F - 0xFFF68BB4 (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF64E06 (sub_FFF64DFE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF6883E (sub_FFF6883E) [Code_Near_Call]
;   -> 0xFFF688F6 (sub_FFF688F6) [Code_Near_Jump]
; ============================================================================

sub_FFF68B7F:
  ; XREF IN: 0xFFF64E06(Code_Near_Call)
  FFF68B7F  6080              sub     #8, sp
  FFF68B81  39BDFC            bsr.w   sub_FFF6883E  ; XREF OUT: 0xFFF6883E:sub_FFF6883E
  FFF68B84  6101              cmp     #0, r1
  FFF68B86  202B              beq.b   loc_FFF68BB1  ; XREF OUT: 0xFFF68BB1:loc_FFF68BB1
  FFF68B88  F90902FFFF        mov.w   #-1, 8+var_4[sp]
  FFF68B8D  F10A05            bclr    #2, 8+var_3[sp].b
  FFF68B90  F10904            bclr    #1, 8+var_4[sp].b
  FFF68B93  F10F05            bclr    #7, 8+var_3[sp].b
  FFF68B96  FB527ADA0000      mov.l   #byte_DA7A, r5  ; XREF OUT: 0x0000DA7A:byte_DA7A
  FFF68B9C  F10E05            bclr    #6, 8+var_3[sp].b
  FFF68B9F  D050              mov.w   [r5], 8+var_8[sp]
  FFF68BA1  F10B05            bclr    #3, 8+var_3[sp].b
  FFF68BA4  5C04              movu.w  8+var_8[sp], r4
  FFF68BA6  06E10C0402        tst     8+var_4[sp].uw, r4
  FFF68BAB  16                beq.s   loc_FFF68BB1  ; XREF OUT: 0xFFF68BB1:loc_FFF68BB1
  FFF68BAC  6280              add     #8, sp
  FFF68BAE  3848FD            bra.w   sub_FFF688F6  ; XREF OUT: 0xFFF688F6:sub_FFF688F6
loc_FFF68BB1:
  ; XREF IN: 0xFFF68B86(Code_Near_Jump), 0xFFF68BAB(Code_Near_Jump)
  FFF68BB1  6280              add     #8, sp
  FFF68BB3  02                rts
