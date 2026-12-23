; ============================================================================
; Function: sub_FFF0A686
; Address:  0xFFF0A686 - 0xFFF0A6E2 (size=92 bytes, chunks=1)
; Callees (3):
;   -> 0xFFF0A5E1 (sub_FFF0A5E1) [Code_Near_Call]
;   -> 0xFFF3EA12 (sub_FFF3EA12) [Code_Near_Call]
;   -> 0xFFF07949 (sub_FFF07938) [Code_Near_Call]
; ============================================================================

sub_FFF0A686:
  ; XREF IN: 0xFFF7DD64(Data_Offset)
  FFF0A686  6E6A              pushm   r6-r10
  FFF0A688  FB82C3890000      mov.l   #byte_89C3, r8  ; XREF OUT: 0x000089C3:byte_89C3
  FFF0A68E  598502            movu.b  2[r8], r5
  FFF0A691  EF16              mov.l   r1, r6
  FFF0A693  6627              mov.l   #2, r7
  FFF0A695  6609              mov.l   #0, r9
  FFF0A697  EF1A              mov.l   r1, r10
  FFF0A699  6115              cmp     #1, r5
  FFF0A69B  2A42              bgt.b   loc_FFF0A6DD  ; XREF OUT: 0xFFF0A6DD:loc_FFF0A6DD
  FFF0A69D  3944FF            bsr.w   sub_FFF0A5E1  ; XREF OUT: 0xFFF0A5E1:sub_FFF0A5E1
  FFF0A6A0  6101              cmp     #0, r1
  FFF0A6A2  10                beq.s   loc_FFF0A6AA  ; XREF OUT: 0xFFF0A6AA:loc_FFF0A6AA
  FFF0A6A3  598502            movu.b  2[r8], r5
  FFF0A6A6  6115              cmp     #1, r5
  FFF0A6A8  2035              beq.b   loc_FFF0A6DD  ; XREF OUT: 0xFFF0A6DD:loc_FFF0A6DD
loc_FFF0A6AA:
  ; XREF IN: 0xFFF0A6A2(Code_Near_Jump)
  FFF0A6AA  FB42AED50000      mov.l   #byte_D5AE, r4  ; XREF OUT: 0x0000D5AE:byte_D5AE
  FFF0A6B0  C18402            mov.b   2[r8], [r4]
  FFF0A6B3  055F4303          bsr.a   sub_FFF3EA12  ; XREF OUT: 0xFFF3EA12:sub_FFF3EA12
  FFF0A6B7  5BA5              movu.b  r10, r5
  FFF0A6B9  C5880302          mov.b   3[r8], 2[r8]
  FFF0A6BD  6016              sub     #1, r6
  FFF0A6BF  6135              cmp     #3, r5
  FFF0A6C1  290F              blt.b   loc_FFF0A6D0  ; XREF OUT: 0xFFF0A6D0:loc_FFF0A6D0
  FFF0A6C3  598904            movu.b  4[r8], r9
  FFF0A6C6  6016              sub     #1, r6
  FFF0A6C8  6145              cmp     #4, r5
  FFF0A6CA  2906              blt.b   loc_FFF0A6D0  ; XREF OUT: 0xFFF0A6D0:loc_FFF0A6D0
  FFF0A6CC  C5880503          mov.b   5[r8], 3[r8]
loc_FFF0A6D0:
  ; XREF IN: 0xFFF0A6C1(Code_Near_Jump), 0xFFF0A6CA(Code_Near_Jump)
  FFF0A6D0  6624              mov.l   #2, r4
  FFF0A6D2  6602              mov.l   #0, r2
  FFF0A6D4  5B61              movu.b  r6, r1
  FFF0A6D6  EF93              mov.l   r9, r3
  FFF0A6D8  3971D2            bsr.w   loc_FFF07949  ; XREF OUT: 0xFFF07949:loc_FFF07949
  FFF0A6DB  EF17              mov.l   r1, r7
loc_FFF0A6DD:
  ; XREF IN: 0xFFF0A69B(Code_Near_Jump), 0xFFF0A6A8(Code_Near_Jump)
  FFF0A6DD  EF71              mov.l   r7, r1
  FFF0A6DF  3F6A05            rtsd    #14h, r6-r10
