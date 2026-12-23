; ============================================================================
; Function: sub_FFF4ACA0
; Address:  0xFFF4ACA0 - 0xFFF4AD74 (size=212 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF4AC73 (sub_FFF4AC5D) [Code_Near_Call]
;   <- 0xFFF4AC80 (sub_FFF4AC5D) [Code_Near_Call]
;   <- 0xFFF4AC8D (sub_FFF4AC5D) [Code_Near_Call]
;   <- 0xFFF4AC9A (sub_FFF4AC5D) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF7B5FB (sub_FFF7B5FB) [Code_Near_Call]
;   -> 0xFFF4AE8A (sub_FFF4AE8A) [Code_Near_Call]
;   -> 0xFFF4AEBE (sub_FFF4AEBE) [Code_Near_Call]
;   -> 0xFFF4AF12 (sub_FFF4AF12) [Code_Near_Call]
; Strings referenced (1):
;   0xFFF9CCD7: 'GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          '
; ============================================================================

sub_FFF4ACA0:
  ; XREF IN: 0xFFF4AC73(Code_Near_Call), 0xFFF4AC80(Code_Near_Call), 0xFFF4AC8D(Code_Near_Call), 0xFFF4AC9A(Code_Near_Call)
  FFF4ACA0  6E69              pushm   r6-r9
  FFF4ACA2  EF19              mov.l   r1, r9
  FFF4ACA4  EF26              mov.l   r2, r6
  FFF4ACA6  FB1291CCF9FF      mov.l   #unk_FFF9CC91, r1  ; XREF OUT: 0xFFF9CC91:unk_FFF9CC91
  FFF4ACAC  6643              mov.l   #4, r3
  FFF4ACAE  EF92              mov.l   r9, r2
  FFF4ACB0  054B0903          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4ACB4  6101              cmp     #0, r1
  FFF4ACB6  3ABB00            beq.w   loc_FFF4AD71  ; XREF OUT: 0xFFF4AD71:loc_FFF4AD71
  FFF4ACB9  5B66              movu.b  r6, r6
  FFF4ACBB  FB823EDD0000      mov.l   #byte_DD3E, r8  ; XREF OUT: 0x0000DD3E:byte_DD3E
  FFF4ACC1  FB729ADD0000      mov.l   #byte_DD9A, r7  ; XREF OUT: 0x0000DD9A:byte_DD9A
  FFF4ACC7  6106              cmp     #0, r6
  FFF4ACC9  2010              beq.b   loc_FFF4ACD9  ; XREF OUT: 0xFFF4ACD9:loc_FFF4ACD9
  FFF4ACCB  6116              cmp     #1, r6
  FFF4ACCD  201C              beq.b   loc_FFF4ACE9  ; XREF OUT: 0xFFF4ACE9:loc_FFF4ACE9
  FFF4ACCF  6126              cmp     #2, r6
  FFF4ACD1  202E              beq.b   loc_FFF4ACFF  ; XREF OUT: 0xFFF4ACFF:loc_FFF4ACFF
  FFF4ACD3  6136              cmp     #3, r6
  FFF4ACD5  2040              beq.b   loc_FFF4AD15  ; XREF OUT: 0xFFF4AD15:loc_FFF4AD15
  FFF4ACD7  2E52              bra.b   loc_FFF4AD29  ; XREF OUT: 0xFFF4AD29:loc_FFF4AD29
loc_FFF4ACD9:
  ; XREF IN: 0xFFF4ACC9(Code_Near_Jump)
  FFF4ACD9  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4ACDF  F051              bset    #1, [r5].b
  FFF4ACE1  FB729ADD0000      mov.l   #byte_DD9A, r7  ; XREF OUT: 0x0000DD9A:byte_DD9A
  FFF4ACE7  2E42              bra.b   loc_FFF4AD29  ; XREF OUT: 0xFFF4AD29:loc_FFF4AD29
loc_FFF4ACE9:
  ; XREF IN: 0xFFF4ACCD(Code_Near_Jump)
  FFF4ACE9  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4ACEF  F052              bset    #2, [r5].b
  FFF4ACF1  FB823FDD0000      mov.l   #byte_DD3F, r8  ; XREF OUT: 0x0000DD3F:byte_DD3F
  FFF4ACF7  FB7246DE0000      mov.l   #byte_DE46, r7  ; XREF OUT: 0x0000DE46:byte_DE46
  FFF4ACFD  2E2C              bra.b   loc_FFF4AD29  ; XREF OUT: 0xFFF4AD29:loc_FFF4AD29
loc_FFF4ACFF:
  ; XREF IN: 0xFFF4ACD1(Code_Near_Jump)
  FFF4ACFF  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4AD05  F053              bset    #3, [r5].b
  FFF4AD07  FB8240DD0000      mov.l   #byte_DD40, r8  ; XREF OUT: 0x0000DD40:byte_DD40
  FFF4AD0D  FB72F2DE0000      mov.l   #byte_DEF2, r7  ; XREF OUT: 0x0000DEF2:byte_DEF2
  FFF4AD13  2E16              bra.b   loc_FFF4AD29  ; XREF OUT: 0xFFF4AD29:loc_FFF4AD29
loc_FFF4AD15:
  ; XREF IN: 0xFFF4ACD5(Code_Near_Jump)
  FFF4AD15  FB52A3E10000      mov.l   #byte_E1A3, r5  ; XREF OUT: 0x0000E1A3:byte_E1A3
  FFF4AD1B  F054              bset    #4, [r5].b
  FFF4AD1D  FB8241DD0000      mov.l   #byte_DD41, r8  ; XREF OUT: 0x0000DD41:byte_DD41
  FFF4AD23  FB729EDF0000      mov.l   #byte_DF9E, r7  ; XREF OUT: 0x0000DF9E:byte_DF9E
loc_FFF4AD29:
  ; XREF IN: 0xFFF4ACD7(Code_Near_Jump), 0xFFF4ACE7(Code_Near_Jump), 0xFFF4ACFD(Code_Near_Jump), 0xFFF4AD13(Code_Near_Jump)
  FFF4AD29  FB12D7CCF9FF      mov.l   #aGllGgaRmcGsaVt, r1; "GLL,GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCD7:aGllGgaRmcGsaVt
  FFF4AD2F  6643              mov.l   #4, r3
  FFF4AD31  EF92              mov.l   r9, r2
  FFF4AD33  05C80803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4AD37  6101              cmp     #0, r1
  FFF4AD39  18                bne.s   loc_FFF4AD41  ; XREF OUT: 0xFFF4AD41:loc_FFF4AD41
  FFF4AD3A  EF71              mov.l   r7, r1
  FFF4AD3C  394E01            bsr.w   sub_FFF4AE8A  ; XREF OUT: 0xFFF4AE8A:sub_FFF4AE8A
  FFF4AD3F  2E30              bra.b   loc_FFF4AD6F  ; XREF OUT: 0xFFF4AD6F:loc_FFF4AD6F
loc_FFF4AD41:
  ; XREF IN: 0xFFF4AD39(Code_Near_Jump)
  FFF4AD41  FB12DBCCF9FF      mov.l   #(aGllGgaRmcGsaVt+4), r1; "GGA,RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDB
  FFF4AD47  6643              mov.l   #4, r3
  FFF4AD49  EF92              mov.l   r9, r2
  FFF4AD4B  05B00803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4AD4F  6101              cmp     #0, r1
  FFF4AD51  18                bne.s   loc_FFF4AD59  ; XREF OUT: 0xFFF4AD59:loc_FFF4AD59
  FFF4AD52  EF71              mov.l   r7, r1
  FFF4AD54  396A01            bsr.w   sub_FFF4AEBE  ; XREF OUT: 0xFFF4AEBE:sub_FFF4AEBE
  FFF4AD57  2E18              bra.b   loc_FFF4AD6F  ; XREF OUT: 0xFFF4AD6F:loc_FFF4AD6F
loc_FFF4AD59:
  ; XREF IN: 0xFFF4AD51(Code_Near_Jump)
  FFF4AD59  FB12DFCCF9FF      mov.l   #(aGllGgaRmcGsaVt+8), r1; "RMC,GSA,VTG,ZDA,GSV,          "  ; XREF OUT: 0xFFF9CCDF
  FFF4AD5F  6643              mov.l   #4, r3
  FFF4AD61  EF92              mov.l   r9, r2
  FFF4AD63  05980803          bsr.a   sub_FFF7B5FB  ; XREF OUT: 0xFFF7B5FB:sub_FFF7B5FB
  FFF4AD67  6101              cmp     #0, r1
  FFF4AD69  18                bne.s   loc_FFF4AD71  ; XREF OUT: 0xFFF4AD71:loc_FFF4AD71
  FFF4AD6A  EF71              mov.l   r7, r1
  FFF4AD6C  39A601            bsr.w   sub_FFF4AF12  ; XREF OUT: 0xFFF4AF12:sub_FFF4AF12
loc_FFF4AD6F:
  ; XREF IN: 0xFFF4AD3F(Code_Near_Jump), 0xFFF4AD57(Code_Near_Jump)
  FFF4AD6F  C381              mov.b   r1, [r8]
loc_FFF4AD71:
  ; XREF IN: 0xFFF4ACB6(Code_Near_Jump), 0xFFF4AD69(Code_Near_Jump)
  FFF4AD71  3F6904            rtsd    #10h, r6-r9
