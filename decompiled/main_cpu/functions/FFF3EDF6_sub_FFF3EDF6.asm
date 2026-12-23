; ============================================================================
; Function: sub_FFF3EDF6
; Address:  0xFFF3EDF6 - 0xFFF3EEC4 (size=206 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3EEC4 (sub_FFF3EEC4) [Code_Near_Call]
; Callees (8):
;   -> 0xFFF3F4D5 (sub_FFF3F4D5) [Code_Near_Call]
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Call]
;   -> 0xFFF3ED2C (sub_FFF3ED2C) [Code_Near_Call]
;   -> 0xFFF06F11 (sub_FFF06F11) [Code_Near_Call]
;   -> 0xFFF056B3 (sub_FFF056B3) [Code_Near_Call]
;   -> 0xFFF056C2 (sub_FFF056C2) [Code_Near_Call]
;   -> 0xFFF3C5A8 (sub_FFF3C5A8) [Code_Near_Call]
;   -> 0xFFF3EA31 (sub_FFF3EA31) [Code_Near_Jump]
; ============================================================================

sub_FFF3EDF6:
  ; XREF IN: 0xFFF3EEC4(Code_Near_Call)
  FFF3EDF6  6E68              pushm   r6-r8
  FFF3EDF8  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EDFE  6607              mov.l   #0, r7
  FFF3EE00  F457              btst    #7, [r5].b
  FFF3EE02  2057              beq.b   loc_FFF3EE59  ; XREF OUT: 0xFFF3EE59:loc_FFF3EE59
  FFF3EE04  FB62C1D50000      mov.l   #byte_D5C1, r6  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3EE0A  EC61              mov.l   [r6], r1
  FFF3EE0C  6617              mov.l   #1, r7
  FFF3EE0E  39C706            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3EE11  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF3EE17  F05F              bclr    #7, [r5].b
  FFF3EE19  6111              cmp     #1, r1
  FFF3EE1B  2014              beq.b   loc_FFF3EE2F  ; XREF OUT: 0xFFF3EE2F:loc_FFF3EE2F
  FFF3EE1D  6121              cmp     #2, r1
  FFF3EE1F  2010              beq.b   loc_FFF3EE2F  ; XREF OUT: 0xFFF3EE2F:loc_FFF3EE2F
  FFF3EE21  B164              movu.b  4[r6], r4
  FFF3EE23  7624F000          and     #0F0h, r4
  FFF3EE27  6564              or      #6, r4
  FFF3EE29  64F4              and     #0Fh, r4
  FFF3EE2B  7844              bset    #4, r4
  FFF3EE2D  2E0C              bra.b   loc_FFF3EE39  ; XREF OUT: 0xFFF3EE39:loc_FFF3EE39
loc_FFF3EE2F:
  ; XREF IN: 0xFFF3EE1B(Code_Near_Jump), 0xFFF3EE1F(Code_Near_Jump)
  FFF3EE2F  B164              movu.b  4[r6], r4
  FFF3EE31  7624F000          and     #0F0h, r4
  FFF3EE35  6574              or      #7, r4
  FFF3EE37  64F4              and     #0Fh, r4
loc_FFF3EE39:
  ; XREF IN: 0xFFF3EE2D(Code_Near_Jump)
  FFF3EE39  FB82AED50000      mov.l   #byte_D5AE, r8  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EE3F  5885              movu.b  [r8], r5
  FFF3EE41  8164              mov.b   r4, 4[r6]
  FFF3EE43  6105              cmp     #0, r5
  FFF3EE45  FCD080            sceq.b  [r8]
  FFF3EE48  39E9FB            bsr.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
  FFF3EE4B  5885              movu.b  [r8], r5
  FFF3EE4D  6105              cmp     #0, r5
  FFF3EE4F  FCD080            sceq.b  [r8]
  FFF3EE52  39DAFE            bsr.w   sub_FFF3ED2C  ; XREF OUT: 0xFFF3ED2C:sub_FFF3ED2C
  FFF3EE55  05BC80FC          bsr.a   sub_FFF06F11  ; XREF OUT: 0xFFF06F11:sub_FFF06F11
loc_FFF3EE59:
  ; XREF IN: 0xFFF3EE02(Code_Near_Jump)
  FFF3EE59  FB82AED50000      mov.l   #byte_D5AE, r8  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF3EE5F  5885              movu.b  [r8], r5
  FFF3EE61  FB62BFD30000      mov.l   #byte_D3BF, r6  ; XREF OUT: 0x0000D3BF:byte_D3BF
  FFF3EE67  751524            mul     #24h, r5 ; '$'
  FFF3EE6A  4B65              add     r6, r5
  FFF3EE6C  EC51              mov.l   [r5], r1
  FFF3EE6E  054568FC          bsr.a   sub_FFF056B3  ; XREF OUT: 0xFFF056B3:sub_FFF056B3
  FFF3EE72  055068FC          bsr.a   sub_FFF056C2  ; XREF OUT: 0xFFF056C2:sub_FFF056C2
  FFF3EE76  5885              movu.b  [r8], r5
  FFF3EE78  751524            mul     #24h, r5 ; '$'
  FFF3EE7B  4B56              add     r5, r6
  FFF3EE7D  EC61              mov.l   [r6], r1
  FFF3EE7F  395606            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3EE82  FBF2C1D50000      mov.l   #byte_D5C1, r15  ; XREF OUT: 0x0000D5C1:byte_D5C1
  FFF3EE88  EF16              mov.l   r1, r6
  FFF3EE8A  ECF1              mov.l   [r15], r1
  FFF3EE8C  394906            bsr.w   sub_FFF3F4D5  ; XREF OUT: 0xFFF3F4D5:sub_FFF3F4D5
  FFF3EE8F  6107              cmp     #0, r7
  FFF3EE91  212E              bne.b   loc_FFF3EEBF  ; XREF OUT: 0xFFF3EEBF:loc_FFF3EEBF
  FFF3EE93  4716              cmp     r1, r6
  FFF3EE95  202A              beq.b   loc_FFF3EEBF  ; XREF OUT: 0xFFF3EEBF:loc_FFF3EEBF
  FFF3EE97  5883              movu.b  [r8], r3
  FFF3EE99  FB22A3BD0000      mov.l   #byte_BDA3, r2  ; XREF OUT: 0x0000BDA3:byte_BDA3
  FFF3EE9F  EF35              mov.l   r3, r5
  FFF3EEA1  6335              mul     #3, r5
  FFF3EEA3  4B15              add     r1, r5
  FFF3EEA5  FE6524            mov.l   [r5, r2], r4
  FFF3EEA8  FBF2CBD50000      mov.l   #byte_D5CB, r15  ; XREF OUT: 0x0000D5CB:byte_D5CB
  FFF3EEAE  E3F4              mov.l   r4, [r15]
  FFF3EEB0  EF34              mov.l   r3, r4
  FFF3EEB2  FB32ADD50000      mov.l   #byte_D5AD, r3  ; XREF OUT: 0x0000D5AD:byte_D5AD
  FFF3EEB8  4434              cmp     [r3], r4
  FFF3EEBA  1D                bne.s   loc_FFF3EEBF  ; XREF OUT: 0xFFF3EEBF:loc_FFF3EEBF
  FFF3EEBB  05EDD6FF          bsr.a   sub_FFF3C5A8  ; XREF OUT: 0xFFF3C5A8:sub_FFF3C5A8
loc_FFF3EEBF:
  ; XREF IN: 0xFFF3EE91(Code_Near_Jump), 0xFFF3EE95(Code_Near_Jump), 0xFFF3EEBA(Code_Near_Jump)
  FFF3EEBF  6F68              popm    r6-r8
  FFF3EEC1  3870FB            bra.w   sub_FFF3EA31  ; XREF OUT: 0xFFF3EA31:sub_FFF3EA31
