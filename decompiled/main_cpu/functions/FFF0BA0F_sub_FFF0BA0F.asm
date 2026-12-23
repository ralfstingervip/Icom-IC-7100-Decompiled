; ============================================================================
; Function: sub_FFF0BA0F
; Address:  0xFFF0BA0F - 0xFFF0BA65 (size=86 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF0AA18 (sub_FFF0AA18) [Code_Near_Call]
; ============================================================================

sub_FFF0BA0F:
  ; XREF IN: 0xFFF7DD68(Data_Offset)
  FFF0BA0F  7EA6              push.l  r6
  FFF0BA11  FB52C3890000      mov.l   #byte_89C3, r5  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0BA17  FB32AED50000      mov.l   #byte_D5AE, r3  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0BA1D  C15302            mov.b   2[r5], [r3]
  FFF0BA20  EF16              mov.l   r1, r6
  FFF0BA22  05F02F03          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0BA26  FB32AED50000      mov.l   #byte_D5AE, r3  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0BA2C  5835              movu.b  [r3], r5
  FFF0BA2E  FD2065            mov.b   r5, [r6+]
  FFF0BA31  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0BA37  F457              btst    #7, [r5].b
  FFF0BA39  11                beq.s   loc_FFF0BA42  ; XREF OUT: 0xFFF0BA42:loc_FFF0BA42
  FFF0BA3A  7545FF            mov.l   #-1, r5
  FFF0BA3D  FD2065            mov.b   r5, [r6+]
  FFF0BA40  2E20              bra.b   loc_FFF0BA60  ; XREF OUT: 0xFFF0BA60:loc_FFF0BA60
loc_FFF0BA42:
  ; XREF IN: 0xFFF0BA39(Code_Near_Jump)
  FFF0BA42  6040              sub     #4, sp
  FFF0BA44  FB52C6D50000      mov.l   #byte_D5C6, r5  ; XREF OUT: 0x0000D5C6:byte_D5C6
  FFF0BA4A  710401            add     #4+var_3, sp, r4
  FFF0BA4D  D054              mov.w   [r5], [r4]
  FFF0BA4F  FB52C5D50000      mov.l   #byte_D5C5, r5  ; XREF OUT: 0x0000D5C5:byte_D5C5
  FFF0BA55  C050              mov.b   [r5], 4+var_4[sp]
  FFF0BA57  EF61              mov.l   r6, r1
  FFF0BA59  39BFEF            bsr.w   sub_FFF0AA18  ; XREF OUT: 0xFFF0AA18:sub_FFF0AA18
  FFF0BA5C  6240              add     #4, sp
  FFF0BA5E  EF16              mov.l   r1, r6
loc_FFF0BA60:
  ; XREF IN: 0xFFF0BA40(Code_Near_Jump)
  FFF0BA60  EF61              mov.l   r6, r1
  FFF0BA62  3F6601            rtsd    #4, r6-r6
